---
name: rca
description: Trigger a Root Cause Analysis. Invokes the rca-analyst agent to perform 5 Whys analysis, blast radius scan, and generate an RCA document with corrective action checklist.
user-invocable: true
---

# RCA — Root Cause Analysis

Trigger the `rca-analyst` agent to perform a full Root Cause Analysis on a bug, error, or failure.

## When to invoke

- After any production bug is fixed (to prevent recurrence)
- When a data integrity issue is discovered
- When the same type of bug keeps happening
- After any incident that caused user-visible downtime

## What it does

The `rca-analyst` agent will:

1. **Gather evidence** — error messages, stack traces, git history, affected data
2. **Perform 5 Whys** — drill down until the root cause is a process failure, not a code failure
3. **Scan blast radius** — find every instance of the same pattern across the codebase
4. **Design fix** — symptom fix (immediate) + root cause fix (permanent)
5. **Build prevention plan** — hooks, tests, lint rules, docs
6. **Write RCA document** → `docs/rca/RCA-YYYYMMDD-NNN.md`
7. **Update RCA index** → `docs/rca/INDEX.md`

## Usage

```
/rca "Revenue KPI shows different number than Monthly Spread page"
/rca --from-sentry=<issue_id>
/rca --from-log=<error_log_file>
```

## Rules

- Never skip RCA because "it was a simple bug" — simple bugs have root causes too
- Run before deploying the fix — the RCA findings may change the fix approach
- RCA documents are permanent — never delete them
