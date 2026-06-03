# RCA-YYYYMMDD-NNN: [Short Symptom Title]

**Date:** YYYY-MM-DD
**Severity:** 🔴 CRITICAL / 🟡 HIGH / 🟢 MEDIUM
**Status:** ANALYZING → ANALYZED → FIXING → FIXED → VERIFIED
**Category:** PROCESS / CODE / DATA / CONFIG / DEPENDENCY / TIMING

---

## Symptom

[What was observed. Error message, stack trace, behavioral difference, or user report.]

## 5 Whys

| Why | Answer | Evidence | Certainty |
|-----|--------|----------|-----------|
| 1 | [answer] | [file:line, log, commit, query result] | Confirmed / Likely / Possible |
| 2 | [answer] | | |
| 3 | [answer] | | |
| 4 | [answer] | | |
| 5 | [answer — process failure or one-time event] | | |

**Root cause:** [CATEGORY] — [one-line summary]

---

## Impact

### Blast radius

- **Same file:** N other instances
- **Same module:** N copies across N files
- **Cross-module:** N modules affected
- **Data impact:** N records corrupted / missing / incorrect
- **Historical:** [Has this class of bug occurred before? Link to past RCAs.]

### Severity justification

[Why this severity level. Data loss = CRITICAL. Reporting mismatch = HIGH. Cosmetic = MEDIUM.]

---

## Downstream Impact Chain

> **Maps every corrected file through all 7 documentation layers.**
> **Legend:** ✅ Reviewed (no change) | 🔧 Needs update (checklist item) | ⬜ Not yet reviewed | ⏭️ N/A

| Changed file | L1: API | L2: Tech Docs | L3: Support | L4: User Guide | L5: Help | L6: Training | L7: Index |
|-------------|---------|---------------|-------------|----------------|----------|-------------|-----------|
| *(add row per changed file)* | | | | | | | |

**Propagation gaps found:** N → converted to Type 5 (Doc) or Type 8 (Training) checklist items below.

---

## Corrective Action Checklist

> **Track every instance individually. Verify every fix independently.**
> **Status:** ⬜ TODO | 🔧 IN PROGRESS | ✅ DONE | ❌ BLOCKED | ⏭️ N/A

---

### Type 1: Code Fixes

*Fix every instance of the bug pattern in source code.*

| ID | Instance (file:line) | Description | Fix approach | Status | Verified by | Date |
|----|----------------------|-------------|-------------|--------|------------|------|
| C1 | | | | ⬜ | | |

**Verification:** For each code fix — test passes, no regression, manual smoke test if UI-affecting.
**Rollback:** `git revert <commit>` per instance (each is a separate commit).

---

### Type 2: Process Fixes

*Update conventions, checklists, and team practices so humans don't repeat the mistake.*

| ID | Process document | What to add/change | Status | Verified by | Date |
|----|-----------------|-------------------|--------|------------|------|
| P1 | | | ⬜ | | |

**Verification:** Human review. Team acknowledges the convention change.
**Rollback:** Revert the document edit.

---

### Type 3: Workflow Fixes

*Add automated gates — hooks, CI checks, lint rules — that catch the pattern mechanically.*

| ID | Workflow | What to add/change | Status | Verified by | Date |
|----|----------|-------------------|--------|------------|------|
| W1 | | | ⬜ | | |

**Verification:** For each workflow fix — trigger the automated check with a deliberate violation, confirm it blocks.
**Rollback:** Revert the config change. Restart Claude Code for hooks.

---

### Type 4: Test Fixes

*Add tests that would have caught this bug. They must FAIL before the code fix and PASS after.*

| ID | Test file | What it tests | Status | Verified by | Date |
|----|----------|--------------|--------|------------|------|
| T1 | | | ⬜ | | |

**Verification:** Run test BEFORE fix → fails. Run test AFTER fix → passes. This is the most important verification.
**Rollback:** Remove the test file or `it.skip()` the test.

---

### Type 5: Documentation Fixes

*Update docs so knowledge of this failure mode survives team changes.*

| ID | Document | What to add/change | Status | Verified by | Date |
|----|----------|-------------------|--------|------------|------|
| D1 | | | ⬜ | | |

**Verification:** `/docs-check` passes. Every file reference is a valid path. Human review.
**Rollback:** Revert the doc edit.

---

### Type 6: Data Fixes

*Repair corrupted or missing data caused by the bug. Create a migration or script.*

| ID | Data issue | Fix approach | Status | Verified by | Date |
|----|-----------|-------------|--------|------------|------|
| DT1 | | | ⬜ | | |

**Verification:** Query the database before and after. Confirm data is correct, not just present.
**Rollback:** Data fixes that modify data: take a snapshot first. For migrations: create a reverse migration.

---

### Type 7: Configuration Fixes

*Update environment config, secrets, reverse proxy settings, DNS rules, or infrastructure.*

| ID | Config | What to change | Status | Verified by | Date |
|----|--------|---------------|--------|------------|------|
| CF1 | | | ⬜ | | |

**Verification:** Apply config change → run the verification command → confirm it catches violations.
**Rollback:** Revert the config file.

---

### Type 8: Training Fixes

*Update user-facing help, training videos, user guides to mention the edge case or changed behavior.*

| ID | Training asset | What to add/change | Status | Verified by | Date |
|----|---------------|-------------------|--------|------------|------|
| TR1 | | | ⬜ | | |

**Verification:** Human review of the updated content. Screenshots if UI changed.
**Rollback:** Revert the content edit.

---

## Prevention Verification

> **The most important checkbox.** After ALL corrective actions are done, verify the prevention layer actually works.

| Check | Method | Status |
|-------|--------|--------|
| **Hook blocks new instances** | Write a test edit with the bug pattern → hook blocks it | ⬜ |
| **Lint catches the pattern** | Lint on a file with deliberate violation → flags it | ⬜ |
| **Test catches the bug** | Run the new test → passes (proving it would fail on old code) | ⬜ |
| **CI enforces the check** | Push a branch with deliberate violation → CI fails | ⬜ |
| **Doc freshness preserved** | `/docs-check` passes → no stale docs from these changes | ⬜ |
| **RCA index updated** | `docs/rca/INDEX.md` has this RCA with status VERIFIED | ⬜ |

---

## Resolution Timeline

| Milestone | Date | Who |
|-----------|------|-----|
| RCA written | YYYY-MM-DD | rca-analyst |
| Symptom fix deployed | YYYY-MM-DD | |
| All code fixes applied | YYYY-MM-DD | |
| All process fixes applied | YYYY-MM-DD | |
| All workflow fixes applied | YYYY-MM-DD | |
| All test fixes applied | YYYY-MM-DD | |
| All doc fixes applied | YYYY-MM-DD | |
| All data fixes applied | YYYY-MM-DD | |
| All config fixes applied | YYYY-MM-DD | |
| All training fixes applied | YYYY-MM-DD | |
| Prevention verified | YYYY-MM-DD | |
| **RCA closed** | YYYY-MM-DD | |

---

*RCA documents are permanent. Never deleted. They are training data for the code-reviewer agent and a searchable knowledge base of every failure mode.*
