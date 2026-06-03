/**
 * PreToolUse safety hook — blocks dangerous patterns before they land on disk.
 *
 * Called by the PreToolUse hook in settings.local.json.
 * Reads tool input from stdin (JSON), checks for violations.
 *
 * Exit codes:
 *   0 = clean, allow
 *   2 = blocked, reject with error message to stderr
 *
 * CUSTOMIZE: Add your project's specific blocked patterns below.
 */

const fs = require('fs');

// ============================================================
// CONFIGURATION — customize these patterns for your project
// ============================================================

// Patterns that BLOCK the edit (exit code 2)
const BLOCKED = [
  {
    pattern: /\bSELECT\s+\*\b/i,
    rule: 'No SELECT * — always specify columns explicitly',
    severity: 'BLOCKER',
  },
  {
    pattern: /\bDELETE\s+FROM\s+(?!.*WHERE\s+.*deleted_at)/i,
    rule: 'No hard DELETE — use soft delete (SET deleted_at = NOW())',
    severity: 'BLOCKER',
  },
  {
    pattern: /\bDROP\s+TABLE\b/i,
    rule: 'DROP TABLE is forbidden in application code — use migrations only',
    severity: 'BLOCKER',
  },
  {
    pattern: /\bDROP\s+DATABASE\b/i,
    rule: 'DROP DATABASE is forbidden in application code',
    severity: 'BLOCKER',
  },
];

// Patterns that WARN but don't block (exit code 0)
const WARNINGS = [
  {
    pattern: /\bconsole\.log\b/,
    rule: 'No console.log in production paths — use a proper logger',
    severity: 'WARNING',
  },
  {
    pattern: /(sk-[a-zA-Z0-9]{32,})/,
    rule: 'Hardcoded API key detected — use environment variables',
    severity: 'BLOCKER',
  },
  {
    pattern: /password\s*[:=]\s*['"][^'"]+['"]/i,
    rule: 'Hardcoded password detected — use environment variables',
    severity: 'BLOCKER',
  },
];

// ============================================================
// FILE FILTERING — which files to check
// ============================================================

/**
 * Is this file type relevant for safety checking?
 * Customize for your project's file types.
 */
function isRelevantFile(filePath) {
  return (
    filePath.endsWith('.sql') ||
    (filePath.endsWith('.ts') && filePath.includes('queries')) ||
    (filePath.endsWith('.ts') && filePath.includes('migration')) ||
    filePath.endsWith('.queries.ts') ||
    filePath.endsWith('.js')
  );
}

// ============================================================
// MAIN — don't modify below this line unless changing behavior
// ============================================================

function main() {
  let input;
  try {
    const raw = fs.readFileSync('/dev/stdin', 'utf8');
    if (!raw || raw.trim() === '') {
      process.exit(0); // No stdin data — allow
    }
    input = JSON.parse(raw);
  } catch (e) {
    process.exit(0); // Can't parse stdin — allow
  }

  const filePath = input?.tool_input?.file_path || input?.file_path || '';
  const content = input?.tool_input?.content || input?.content || input?.tool_input?.new_string || '';

  if (!isRelevantFile(filePath) || !content) {
    process.exit(0); // Not a file we check — allow
  }

  const violations = [];

  for (const check of [...BLOCKED, ...WARNINGS]) {
    if (check.pattern.test(content)) {
      violations.push(check);
    }
  }

  if (violations.length > 0) {
    const blockers = violations.filter((v) => v.severity === 'BLOCKER');
    const warnings = violations.filter((v) => v.severity === 'WARNING');

    console.error('');
    console.error('╔══════════════════════════════════════════╗');
    console.error('║  ⚠️  SAFETY CHECK — VIOLATIONS FOUND     ║');
    console.error('╠══════════════════════════════════════════╣');

    for (const v of violations) {
      const icon = v.severity === 'BLOCKER' ? '🔴' : '🟡';
      console.error(`║  ${icon} ${v.rule.padEnd(36)} ║`);
    }

    console.error('╠══════════════════════════════════════════╣');
    console.error(`║  File: ${filePath.substring(0, 34).padEnd(34)} ║`);
    console.error('╚══════════════════════════════════════════╝');
    console.error('');

    if (blockers.length > 0) {
      console.error('BLOCKED: Fix the 🔴 violations above before this edit can proceed.');
      console.error('See CLAUDE.md project conventions for details.');
      process.exit(2); // Block the tool
    }

    // Warnings only — allow but notify
    console.error('WARNING: Review the 🟡 items above. Proceeding but please fix.');
    process.exit(0);
  }

  process.exit(0); // Clean
}

main();
