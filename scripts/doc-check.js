/**
 * Doc Freshness Check — compares git diff against .doc-deps.json.
 *
 * Called by the Stop hook in settings.local.json.
 * Warns when changed source files have documentation that might be stale.
 *
 * Exit codes:
 *   0 = no stale docs or check completed (non-blocking)
 *   1 = stale docs found (warning only, does not block)
 *
 * CUSTOMIZE: Update PROJECT_ROOT to your project path,
 *            or pass it as CLAUDE_PROJECT_ROOT env var.
 */

const fs = require('fs');
const path = require('path');
const { execSync } = require('child_process');

const PROJECT_ROOT = process.env.CLAUDE_PROJECT_ROOT || process.cwd();
const DEPS_FILE = path.join(PROJECT_ROOT, 'docs', '.doc-deps.json');

function main() {
  // Load dependency map
  let deps;
  try {
    deps = JSON.parse(fs.readFileSync(DEPS_FILE, 'utf8'));
  } catch (e) {
    // No dependency map — nothing to check
    process.exit(0);
  }

  // Get changed files
  let changedFiles;
  try {
    const output = execSync('git diff --name-only HEAD', { cwd: PROJECT_ROOT, encoding: 'utf8' });
    changedFiles = output.trim().split('\n').filter(Boolean);
  } catch (e) {
    // No git changes or git not available — skip
    process.exit(0);
  }

  if (changedFiles.length === 0) {
    process.exit(0); // No changes — clean
  }

  // Check each changed file against the dependency map
  const staleDocs = new Map(); // docPath → Set of source files that triggered it
  const unmetChecks = [];      // { source, check } for checks that might fail

  for (const file of changedFiles) {
    for (const mapping of deps.mappings) {
      if (matchesPattern(file, mapping.source)) {
        for (const doc of mapping.staleDocs) {
          if (!staleDocs.has(doc)) {
            staleDocs.set(doc, new Set());
          }
          staleDocs.get(doc).add(file);
        }
        if (mapping.check) {
          unmetChecks.push({ source: file, check: mapping.check, reason: mapping.reason });
        }
      }
    }
  }

  // Report
  if (staleDocs.size === 0 && unmetChecks.length === 0) {
    process.exit(0); // No matches — clean
  }

  console.error('');
  console.error('┌─────────────────────────────────────────────────┐');
  console.error('│  📋 DOC FRESHNESS CHECK                          │');
  console.error('├─────────────────────────────────────────────────┤');

  if (staleDocs.size > 0) {
    console.error('│                                                 │');
    console.error('│  📝 Docs that may need review:                   │');
    console.error('│                                                 │');
    for (const [doc, sources] of staleDocs) {
      const exists = fs.existsSync(path.join(PROJECT_ROOT, doc));
      const icon = exists ? '⚠️' : '❌';
      const status = exists ? 'Review' : 'MISSING — needs creation';
      console.error(`│  ${icon} ${doc}`);
      console.error(`│     ${status} (touched by: ${[...sources].join(', ')})`);
    }
  }

  if (unmetChecks.length > 0) {
    console.error('│                                                 │');
    console.error('│  ✅ Checks to verify:                            │');
    console.error('│                                                 │');
    for (const item of unmetChecks) {
      console.error(`│  • ${item.source}`);
      console.error(`│    ${item.check}`);
    }
  }

  console.error('│                                                 │');
  console.error('│  Run /docs-check for a full audit.               │');
  console.error('└─────────────────────────────────────────────────┘');
  console.error('');

  process.exit(0); // Non-blocking — warns but doesn't stop
}

/**
 * Simple glob pattern matcher. Supports * and ** wildcards.
 */
function matchesPattern(filePath, pattern) {
  // Convert glob pattern to regex
  let regexStr = pattern
    .replace(/\./g, '\\.')
    .replace(/\*\*/g, '<<<GLOBSTAR>>>')
    .replace(/\*/g, '[^/]*')
    .replace(/<<<GLOBSTAR>>>/g, '.*');

  // Allow matching from any directory depth for patterns without leading path
  if (!regexStr.startsWith('.*')) {
    regexStr = '(.*/)?' + regexStr;
  }

  const regex = new RegExp('^' + regexStr + '$');
  return regex.test(filePath);
}

main();
