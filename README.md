# Claude Code Devkit

> **A product development operating system for solo developers using Claude Code.**
>
> 13 agents, 7 skills, 2 scripts, 5 templates, and 1 hook configuration — everything you need to build production-grade software with Claude Code.

---

## What is this?

This is the generic, reusable infrastructure extracted from a production SaaS product (U-CLRM — 200+ database migrations, 31 API modules, deployed on AWS). After building 48 items of Claude Code infrastructure, it became clear that ~71% of it applies to **any** software project, not just that one.

This devkit is that 71% — de-branded, de-specialized, and ready for your project.

## Who is this for?

- **Solo developers** building production software with Claude Code
- **Small teams** that want engineering discipline without a dedicated DevOps/QA/tech writing team
- **Anyone** who wants Claude to do more than just write code — to audit, document, review, and prevent bugs

## What's included

### Agents (13) — `.claude/agents/`

Specialized Claude sub-agents for specific tasks:

| # | Agent | Category |
|---|-------|----------|
| 1 | `code-reviewer` | Quality — enforces project conventions |
| 2 | `lifecycle-auditor` | Quality — traces request paths before coding |
| 3 | `rca-analyst` | Quality — 5 Whys root cause analysis |
| 4 | `corrective-action-runner` | Quality — applies RCA fixes across 8 types |
| 5 | `docs-maintainer` | Documentation — incremental doc updates |
| 6 | `arch-documenter` | Documentation — 12 architecture docs |
| 7 | `ops-runbook-writer` | Documentation — 8 production runbooks |
| 8 | `inline-commenter` | Documentation — JSDoc + inline comments |
| 9 | `changelog-generator` | Documentation — Keep a Changelog format |
| 10 | `performance-profiler` | Performance — N+1, indexes, bundles |
| 11 | `dependency-auditor` | Security — vulnerabilities, outdated packages |
| 12 | `accessibility-auditor` | Quality — WCAG 2.1 AA compliance |
| 13 | `test-generator` | Quality — tests for uncovered paths |
| 14 | `git-workflow-manager` | Workflow — branches, commits, PRs |

### Skills (7) — `.claude/skills/`

User-invocable `/` slash commands:

| # | Skill | What it does |
|---|-------|-------------|
| 1 | `/ship` | Production deployment checklist (8 phases) |
| 2 | `/env-check` | Audit env vars across .env + production |
| 3 | `/docs-check` | Documentation freshness audit |
| 4 | `/lifecycle` | Enforce lifecycle-first design |
| 5 | `/audit-async` | Find fire-and-forget async bugs |
| 6 | `/rca` | Trigger root cause analysis |
| 7 | `/corrective-action` | Apply RCA fixes |

### Scripts (2) — `.claude/scripts/`

Hook-driven automation:

| # | Script | What it checks |
|---|--------|---------------|
| 1 | `safety-check.js` | Blocks dangerous SQL, hardcoded secrets |
| 2 | `doc-check.js` | Warns about stale documentation on stop |

### Templates (5) — copy to your project:

| # | Template | Purpose |
|---|----------|---------|
| 1 | `templates/CLAUDE.md.template` | Project context file — fill in your stack |
| 2 | `templates/BACKLOG.md` | Product backlog with NOW/NEXT/LATER/SOMEDAY |
| 3 | `templates/DOC_DEPENDENCY_MAP.md` | Maps source files → docs that need review |
| 4 | `templates/.doc-deps.json` | Machine-readable version of the above |
| 5 | `templates/rca/RCA_TEMPLATE.md` | Full RCA document template (8 corrective action types) |

### Hooks (1) — `.claude/settings.local.json`

Pre-configured hook setup:
- **PreToolUse**: Safety check (blocks dangerous patterns)
- **PostToolUse**: Type-check after edits + doc freshness reminders
- **Stop**: Show uncommitted changes + stale doc warnings

---

## Quick Start (5 minutes)

### 1. Clone this repo

```bash
git clone https://github.com/YOUR_USERNAME/claude-code-devkit.git
```

### 2. Copy what you need into your project

```bash
# Option A: Take everything
cp -r claude-code-devkit/agents .claude/agents/
cp -r claude-code-devkit/skills .claude/skills/
cp -r claude-code-devkit/scripts .claude/scripts/
cp claude-code-devkit/hooks/settings.local.json .claude/settings.local.json
cp -r claude-code-devkit/templates/* docs/

# Option B: Pick and choose
# Just copy the specific agents/skills you want from the catalog
# See AGENTS.md and SKILLS.md for descriptions
```

### 3. Create your CLAUDE.md

Copy `templates/CLAUDE.md.template` to `CLAUDE.md` in your project root. Fill in:
- Project name, purpose, stage, owner
- Tech stack (frontend, backend, database, etc.)
- Business rules (the things that must never break)
- UI design tokens (colors, conventions)
- Project structure (directories, modules)

### 4. Create your backlog

Copy `templates/BACKLOG.md` to `docs/BACKLOG.md`. Move your current work into NOW, NEXT, LATER, and SOMEDAY sections.

### 5. Set up the doc dependency map

Copy `templates/.doc-deps.json` and `templates/DOC_DEPENDENCY_MAP.md` to `docs/`. Customize the mappings for your project's source→doc relationships.

### 6. Set up the RCA system

Copy `templates/rca/` to `docs/rca/`. First bug gets `RCA-YYYYMMDD-001.md`.

### 7. Customize the hooks

Edit `.claude/settings.local.json`:
- Update paths in `command` fields to match your project structure
- Adjust the type-check hook for your package manager/language
- Remove any hooks you don't need

### 8. Customize the safety check

Edit `.claude/scripts/safety-check.js`:
- Add your project's specific blocked patterns
- Adjust file filters (`isRelevantFile`) for your tech stack
- Add any project-specific rules

### 9. Restart Claude Code

Close and reopen Claude Code (or restart the extension). The agents, skills, and hooks will be available.

---

## Philosophy

### The 3 Layers

This devkit is built around three layers of defense:

1. **Before coding** — Lifecycle auditor traces every request path so you find bugs in your head, not in production.
2. **While coding** — Code reviewer, safety hooks, and type-check hooks catch mistakes as you make them.
3. **After coding** — RCA analyst ensures every bug becomes a permanent prevention layer (hooks, tests, lint rules, docs).

### The 8 Corrective Action Types

When something breaks, the RCA template enforces all 8 layers of fix:

| Type | Layer | What it prevents |
|------|-------|-----------------|
| Code | Fix this instance | The same bug recurring in this file |
| Process | Update conventions | The same mistake by a different developer |
| Workflow | Automated gates | The same pattern reaching production |
| Test | Regression tests | The same bug after refactoring |
| Doc | Written knowledge | The same failure mode being forgotten |
| Data | Repair damage | Corrupted data persisting |
| Config | Environment | "Works on my machine" failures |
| Training | User education | Users repeating the trigger |

### Start Simple, Scale Up

This devkit looks big. You don't need everything on day one:

- **Day 1:** CLAUDE.md + BACKLOG.md + code-reviewer agent
- **Week 1:** `/ship` skill + lifecycle auditor + safety-check hook
- **Week 2:** RCA template + doc dependency map + `/docs-check`
- **Month 1:** Architecture docs + ops runbooks (agent-generated)
- **Month 2:** Performance profiling + accessibility audit + dependency audit

Every item works independently. Grab what solves today's problem — the rest will be here when you need it.

---

## Customizing for Your Project

### If you use a different tech stack

Most agents are stack-agnostic in their methodology. The specific patterns they check (e.g., `SELECT *`, Zod schemas) are in the examples — swap them for your stack's equivalents:

| U-CLRM pattern | Your stack equivalent |
|---------------|----------------------|
| `SELECT *` in PostgreSQL | ORM lazy loading, missing `select` |
| Zod validation schemas | Your validation library |
| Express middleware chain | Your framework's middleware/interceptors |
| JWT + httpOnly cookies | Your auth mechanism |
| PM2 process manager | Your process manager (systemd, Docker, K8s) |
| AWS SSM Parameter Store | Your secrets manager |

### If you don't use TypeScript

- Remove the PostToolUse type-check hook
- Skip inline-commenter's JSDoc instructions
- The methodology still applies — just the examples change

### If you're not on AWS

- `/env-check` references SSM by default — swap for your secrets manager (Vault, Doppler, GitHub Secrets, etc.)
- Ops runbooks reference EC2/RDS — swap for your infrastructure

---

## Repository Structure

```
claude-code-devkit/
├── README.md                      ← This file
├── AGENTS.md                      ← Agent catalog (descriptions + recommendations)
├── SKILLS.md                      ← Skills catalog (descriptions + recommendations)
├── agents/                        ← 13 specialized Claude Code agents
│   ├── code-reviewer.md
│   ├── lifecycle-auditor.md
│   ├── rca-analyst.md
│   ├── docs-maintainer.md
│   ├── arch-documenter.md
│   ├── ops-runbook-writer.md
│   ├── changelog-generator.md
│   ├── dependency-auditor.md
│   ├── accessibility-auditor.md
│   ├── performance-profiler.md
│   ├── inline-commenter.md
│   ├── git-workflow-manager.md
│   ├── test-generator.md
│   └── corrective-action-runner.md
├── skills/                        ← 7 user-invocable slash commands
│   ├── lifecycle.md
│   ├── ship.md
│   ├── env-check.md
│   ├── audit-async.md
│   ├── docs-check.md
│   ├── rca.md
│   └── corrective-action.md
├── scripts/                       ← 2 hook-driven automation scripts
│   ├── safety-check.js
│   └── doc-check.js
├── hooks/                         ← Hook configuration
│   └── settings.local.json
└── templates/                     ← 5 templates to copy into your project
    ├── CLAUDE.md.template
    ├── BACKLOG.md
    ├── DOC_DEPENDENCY_MAP.md
    ├── .doc-deps.json
    └── rca/
        ├── INDEX.md
        └── RCA_TEMPLATE.md
```

---

## FAQ

**Q: Do I need all 13 agents?**
A: No. Most projects run well with just 3-5. Start with code-reviewer, lifecycle-auditor, and rca-analyst.

**Q: Will this slow down my workflow?**
A: The lifecycle auditor adds ~5 minutes before multi-file changes. The safety hook runs in <1s. The doc-check runs on stop. All are designed to save more time than they cost.

**Q: Can I use this with a team?**
A: Yes. The agents and skills work for solo devs and small teams. For larger teams, the backlog methodology scales to GitHub Projects or Linear.

**Q: What if my stack is completely different?**
A: The methodology (lifecycle-first design, 5 Whys RCA, 8-type corrective actions, doc dependency mapping) is stack-agnostic. The specific patterns in examples are just examples — swap them for yours.

**Q: Is this only for web apps?**
A: The methodology works for any software project. Some agents (accessibility-auditor, performance-profiler for bundles) assume a web frontend — skip them if you're building a CLI, library, or mobile app.

**Q: How do I contribute improvements?**
A: If you create a new agent, skill, or template that works well for your project, open a PR! The devkit grows as the community discovers new patterns.

---

## Origin

This devkit was extracted from U-CLRM, a production SaaS platform (Express + React + PostgreSQL, 200+ migrations, 31 API modules, deployed on AWS). After building 48 items of Claude Code infrastructure, it was clear that ~34 of them (71%) were generic product development methodology, not project-specific code.

What stayed with U-CLRM: business rules (commission caps, India-specific validation), tech-stack-specific tooling (custom SQL migration runner, Zod shared-build contract), and domain-specific features (healthcare CRM, revenue recognition, e-invoicing).

What became this devkit: everything else.

---

*Built from production experience. Use what helps. Ignore what doesn't. Ship better software.*
