# Agents Catalog

> Copy the agents you need into your project's `.claude/agents/` directory. Each agent is an independent markdown file — grab only what you need.

## Quality & Safety

| Agent | File | What it does | When to use |
|-------|------|-------------|-------------|
| **code-reviewer** | [agents/code-reviewer.md](agents/code-reviewer.md) | Enforces project conventions, catches common mistakes | Before merging any PR |
| **lifecycle-auditor** | [agents/lifecycle-auditor.md](agents/lifecycle-auditor.md) | Traces request lifecycles BEFORE implementation | Before ANY multi-file change |
| **rca-analyst** | [agents/rca-analyst.md](agents/rca-analyst.md) | 5 Whys root cause analysis + prevention plan | After every bug or incident |
| **corrective-action-runner** | [agents/corrective-action-runner.md](agents/corrective-action-runner.md) | Applies all 8 types of RCA fixes + verifies each | After RCA document is written |

## Documentation

| Agent | File | What it does | When to use |
|-------|------|-------------|-------------|
| **docs-maintainer** | [agents/docs-maintainer.md](agents/docs-maintainer.md) | Incrementally updates docs when code changes | After any feature change |
| **arch-documenter** | [agents/arch-documenter.md](agents/arch-documenter.md) | Creates 12 technical architecture docs from codebase | Project documentation sprint |
| **ops-runbook-writer** | [agents/ops-runbook-writer.md](agents/ops-runbook-writer.md) | Creates 8 production operations runbooks | Before going live or handing off |
| **inline-commenter** | [agents/inline-commenter.md](agents/inline-commenter.md) | Adds JSDoc + inline comments to undocumented code | Per-module, during quiet periods |
| **changelog-generator** | [agents/changelog-generator.md](agents/changelog-generator.md) | Generates CHANGELOG.md from git history | Before each release |

## Performance & Security

| Agent | File | What it does | When to use |
|-------|------|-------------|-------------|
| **performance-profiler** | [agents/performance-profiler.md](agents/performance-profiler.md) | Finds N+1 queries, missing indexes, large bundles | Monthly health check; before scaling |
| **dependency-auditor** | [agents/dependency-auditor.md](agents/dependency-auditor.md) | Audits dependencies for vulnerabilities, outdated, unused | Monthly; after any security CVE |
| **accessibility-auditor** | [agents/accessibility-auditor.md](agents/accessibility-auditor.md) | WCAG 2.1 AA compliance audit | Before government/enterprise sales |

## Testing & Workflow

| Agent | File | What it does | When to use |
|-------|------|-------------|-------------|
| **test-generator** | [agents/test-generator.md](agents/test-generator.md) | Generates tests for uncovered code paths | After new features; during hardening |
| **git-workflow-manager** | [agents/git-workflow-manager.md](agents/git-workflow-manager.md) | Creates branches, commits, PRs with proper conventions | Every change |

---

## Quick Start — Minimum Viable Set

If you only pick 3 agents, start with these:

1. **code-reviewer** — catches the most common mistakes before they reach production
2. **lifecycle-auditor** — prevents the entire class of "works locally, broken in production" bugs
3. **rca-analyst** — when things do break, ensures they never break the same way twice
