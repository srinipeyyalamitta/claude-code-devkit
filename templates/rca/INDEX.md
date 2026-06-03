# RCA Index

> Root Cause Analysis documents. One per failure. Never deleted. Used by the `code-reviewer` agent as training data for bug pattern recognition.

| ID | Date | Symptom | Root Cause | Category | Status |
|----|------|---------|-----------|----------|--------|
| — | — | — | — | — | — |

*No RCAs yet. First bug gets RCA-YYYYMMDD-001.*

---

## Categories

| Category | When root cause is |
|----------|-------------------|
| **PROCESS** | Missing convention, lint rule, or automated enforcement |
| **CODE** | Logic error, missing validation, incorrect assumption |
| **DATA** | Bad migration, corrupted data, missing constraint |
| **CONFIG** | Missing env var, wrong setting, infra misconfig |
| **DEPENDENCY** | Third-party package bug, API change, version conflict |
| **TIMING** | Race condition, async ordering, cron overlap |

## Severity

| Level | Meaning |
|-------|---------|
| 🔴 CRITICAL | Data loss, security breach, system down |
| 🟡 HIGH | Data integrity, reporting mismatch, feature broken |
| 🟢 MEDIUM | Degraded performance, cosmetic, edge case |
