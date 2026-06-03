---
name: docs-check
description: Pre-merge documentation freshness audit. Compares changed files against the doc dependency map and grades documentation freshness. Run before merging to main.
user-invocable: true
---

# Documentation Freshness Check

Check that documentation hasn't gone stale relative to code changes. Uses the doc dependency map (`docs/.doc-deps.json` + `docs/DOC_DEPENDENCY_MAP.md`) to determine which docs need review.

## Why this matters

Documentation rots silently. Code changes, docs don't. Over time, the docs become wrong — and wrong docs are worse than no docs because they actively mislead. This check catches staleness before it reaches production.

## Process

### 1. Identify changed files

```bash
# Changed but not committed
git diff --name-only

# Already committed but not pushed to main
git diff --name-only main...HEAD
```

### 2. Cross-reference against dependency map

For each changed file, look up which docs it affects in `docs/.doc-deps.json`.

### 3. Check each affected doc

For each doc flagged as potentially stale:

| Check | What to verify |
|-------|---------------|
| **Exists** | Does the doc file actually exist? |
| **API annotations** | If routes changed — do all handlers have API docs? |
| **JSDoc coverage** | If services changed — do all exported functions have JSDoc? |
| **Command accuracy** | If ops docs — do commands, ports, process names match actual config? |
| **UI labels** | If help docs — do UI labels match the component's actual text? |
| **File references** | Are all inline file:line references still valid paths? |
| **Timestamps** | Has the doc been reviewed since the last related code change? |

### 4. Grade freshness

For each doc:

| Grade | Meaning | Action |
|-------|---------|--------|
| 🟢 **FRESH** | Reviewed within 30 days of last related code change | None |
| 🟡 **STALE** | Last reviewed 30-90 days ago, or minor code changes since | Review when convenient |
| 🔴 **EXPIRED** | Last reviewed 90+ days ago, or significant code changes since | Review before next release |
| ❌ **MISSING** | Referenced by dependency map but file doesn't exist | Create before next release |

### 5. Report

```
📋 Documentation Freshness Audit
================================
Files changed: 5
Docs flagged for review: 8

🟢 FRESH:   3 docs
🟡 STALE:   2 docs
🔴 EXPIRED: 2 docs
❌ MISSING: 1 doc

🔴 EXPIRED — review before next release:
  - docs/technical/data_model.md (last reviewed 2026-02-15, migration 195 changed schema)
  - docs/support/deployment_sop.md (last reviewed 2026-01-10, deploy.yml changed)

❌ MISSING — create before next release:
  - docs/api/openapi.json (referenced by 12 route files, never generated)
```

## Rules

- Run before every merge to main
- RED docs should block the merge
- If a MISSING doc is legitimately not needed, update the dependency map to remove the reference
- Don't move goalposts — if the dependency map says a doc should exist, either create it or update the map
