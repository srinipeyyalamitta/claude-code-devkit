# Skills Catalog

> Copy the skills you need into your project's `.claude/skills/` directory. Skills are `/` slash commands — user-invocable shortcuts for common workflows.

## Pre-Deploy

| Skill | File | What it does | Invocation |
|-------|------|-------------|------------|
| **ship** | [skills/ship.md](skills/ship.md) | Full pre-deploy checklist — 8 phases of verification | `/ship` |
| **env-check** | [skills/env-check.md](skills/env-check.md) | Cross-reference env vars against .env + production secrets | `/env-check` |
| **docs-check** | [skills/docs-check.md](skills/docs-check.md) | Documentation freshness audit against dependency map | `/docs-check` |

## Quality

| Skill | File | What it does | Invocation |
|-------|------|-------------|------------|
| **lifecycle** | [skills/lifecycle.md](skills/lifecycle.md) | Enforce lifecycle-first design before multi-file changes | `/lifecycle` |
| **audit-async** | [skills/audit-async.md](skills/audit-async.md) | Find fire-and-forget async calls without error handling | `/audit-async` |

## Incidents

| Skill | File | What it does | Invocation |
|-------|------|-------------|------------|
| **rca** | [skills/rca.md](skills/rca.md) | Trigger root cause analysis via rca-analyst agent | `/rca "description of symptom"` |
| **corrective-action** | [skills/corrective-action.md](skills/corrective-action.md) | Apply all 8 types of RCA fixes | `/corrective-action --rca=RCA-ID` |

---

## Quick Start — Minimum Viable Set

If you only pick 3 skills, start with these:

1. **ship** — production deployment checklist (human-invocable only)
2. **docs-check** — catches stale documentation before it rots
3. **lifecycle** — enforces request tracing before any multi-file change
