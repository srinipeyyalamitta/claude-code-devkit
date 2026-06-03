---
name: audit-async
description: Find fire-and-forget async calls that silently swallow errors. Known issue in many codebases — async calls with no error handling cause silent data corruption.
user-invocable: true
---

# Async Fire-and-Forget Auditor

Find all fire-and-forget async patterns — `setImmediate`, `setTimeout`, `.then()` calls without `.catch()` — that could silently fail.

## Why this matters

When an async operation is called after the HTTP response already returned 200 OK, and the async operation fails — **no one knows**. The response says success but the work didn't happen. This causes data integrity issues that can go undetected for weeks.

## Process

### 1. Find all fire-and-forget patterns

```bash
grep -rn "setImmediate\|setTimeout" --include="*.ts" --include="*.js" src/ | grep -v "node_modules" | grep -v "\.test\."
```

### 2. Check for error handling

For each `setImmediate`/`setTimeout` call, check if the callback has:
- A `try/catch` block wrapping the entire body
- A `.catch()` on any returned promises
- Error logging

### 3. Find untracked promise chains

```bash
grep -rn "\.then(" --include="*.ts" --include="*.js" src/ | grep -v "\.catch\|return \|await \|node_modules\|\.test\."
```

A `.then()` without a preceding `return` or `await` and without a trailing `.catch()` is a fire-and-forget risk.

### 4. Classify findings

| Severity | Pattern | Example |
|----------|---------|---------|
| 🔴 CRITICAL | Async work with no error handling that affects data integrity | `setImmediate(() => generateReport(id))` |
| 🟡 HIGH | `.then()` without `.catch()` | `generatePdf().then(send)` |
| 🟢 LOW | Sync-only timeouts (cosmetic, no data risk) | `setTimeout(() => cleanup(), 1000)` |

### 5. Report

```
🔴 N CRITICAL — fire-and-forget with no error handling
🟡 N HIGH — untracked promise chains
🟢 N LOW — sync-only timeouts (safe)
```

### Fix template

For each critical finding:

```typescript
// BEFORE (silent failure)
setImmediate(() => generateReport(reportId));

// AFTER (errors surfaced)
setImmediate(() => {
  generateReport(reportId).catch((err) => {
    logger.error('Async report generation failed', {
      reportId,
      error: err.message,
      stack: err.stack,
    });
  });
});
```

## Rules

- Never add new fire-and-forget patterns — always include error handling
- Every `setImmediate` or `.then()` in production code must have a `.catch()` or try/catch
- Run this audit before every release
- Critical findings should block deploy until fixed
