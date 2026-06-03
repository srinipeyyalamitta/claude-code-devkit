---
name: ship
description: Production deployment checklist. Runs the full pre-deploy verification — type-check, auth test, gate test, env var audit — before shipping to production.
user-invocable: true
disable-model-invocation: true
---

# Ship — Production Deployment Checklist

Run the full pre-deploy verification before pushing to main and deploying to production.

## Pre-Deploy Checklist (MANDATORY)

### Phase 1: Code Quality

- [ ] **All packages** type-check: clean
- [ ] **Lint** (if configured): clean

### Phase 2: Shared/Types Build

- [ ] **Shared/dist/** (or equivalent) is fresh and up to date

### Phase 3: Dev Server

- [ ] **Backend** starts without errors
- [ ] **Frontend** starts without errors
- [ ] No console errors in startup logs

### Phase 4: Auth & Access

- [ ] **Login**: Returns valid tokens with expected fields
- [ ] **Token refresh**: Works correctly
- [ ] **Gated API**: One API call that requires authorization passes (200)
- [ ] **Ungated API**: One API call without authorization still works (200)

### Phase 5: Environment

Run `/env-check`

- [ ] **No new required env vars** missing from production secrets store
- [ ] **No new optional env vars** that should be required
- [ ] **No unvalidated `process.env.*`** outside env config file

### Phase 6: Migrations

- [ ] **All pending migrations** applied locally
- [ ] **Migrations table** matches migration count
- [ ] **CLAUDE.md** migration count updated (if applicable)

### Phase 7: Business Rules (for changed modules)

For each module touched by this change, verify:

- [ ] **Key validation rules** still enforced
- [ ] **Status transitions** still enforced
- [ ] **Auth/permission gates** still enforced
- [ ] **Soft delete** — no hard DELETEs introduced
- [ ] **Audit logs** — all write operations log to audit trail

### Phase 8: Git

```bash
git status
git diff --stat main...HEAD
```

- [ ] **All changed files** trace to the feature request
- [ ] **No unrelated changes** slipped in
- [ ] **Commit message** includes `Co-Authored-By: Claude <noreply@anthropic.com>` (if applicable)

## If anything fails

Stop. Fix the issue. Re-run the full checklist from Phase 1. Never ship with a failing checklist item.

## Post-deploy verification

After deployment completes:
- [ ] Visit production URL — loads without errors
- [ ] Login with production credentials — succeeds
- [ ] Smoke test one critical flow
- [ ] Check error tracker for new errors in the first 5 minutes
- [ ] Verify all services are running

## Rules

- This skill is `disable-model-invocation: true` — a human must explicitly invoke `/ship`
- Never skip phases because "the change was small"
- If a phase is not applicable, mark it N/A with a reason — don't leave it unchecked
