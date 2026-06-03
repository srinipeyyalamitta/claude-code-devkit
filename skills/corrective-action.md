---
name: corrective-action
description: Apply corrective actions from an RCA. Invokes the corrective-action-runner agent to execute all 8 types of fixes and verify each one.
user-invocable: true
---

# Corrective Action

Trigger the `corrective-action-runner` agent to apply all corrective actions from an RCA document across all 8 types:

1. **Code fixes** — every instance of the bug pattern in source code
2. **Process fixes** — updated conventions, checklists, CLAUDE.md rules
3. **Workflow fixes** — hooks, lint rules, CI gates
4. **Test fixes** — tests that would have caught the bug
5. **Documentation fixes** — known failure modes, architecture docs, runbooks
6. **Data fixes** — repair corrupted data
7. **Configuration fixes** — env vars, config files, infrastructure
8. **Training fixes** — help content, user guides, training scripts

## When to invoke

After an RCA document has been written and reviewed. The RCA identifies what to fix — corrective action executes the fixes.

## Usage

```
/corrective-action --rca=RCA-20260603-001
/corrective-action --rca=RCA-20260603-001 --type=code     ← Apply only code fixes
/corrective-action --rca=RCA-20260603-001 --verify-only    ← Verify existing fixes
```

## What it does

For each corrective action type with checklist items:
1. Apply each fix
2. Verify using the specified verification method
3. Mark as ✅ DONE or ❌ BLOCKED
4. Update the RCA document with results
5. Update `docs/rca/INDEX.md`

## Rules

- Never skip verification — "trust me" is not verification
- Every code fix is a separate commit
- Data fixes require a snapshot before applying
- If blocked, document the blocker clearly
