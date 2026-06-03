# {{PROJECT_NAME}} Product Backlog

> **Last updated:** {{TODAY}}
> **Next review:** {{TWO_WEEKS_FROM_NOW}} (every 2 weeks)

---

## How to use this backlog (read this first)

### What is a backlog?

A backlog is just a **prioritized to-do list** for your product. Nothing more. Think of it like a restaurant kitchen:

```
NOW     = Orders being cooked right now (the grill is full)
NEXT    = Orders queued up next (ingredients prepped, ready to go)
LATER   = Items on the menu (you'll cook them eventually)
SOMEDAY = Ideas on a napkin (might make the menu, might not)
DONE    = Orders served (plates cleared)
```

Right now your work is scattered across multiple documents and mental notes. When you ask "what should I work on next?", you have to check all of them. This backlog puts it all in one place.

### The sections

| Section | Meaning | How many | Analogy |
|---------|---------|----------|---------|
| **NOW** | Building this sprint (1-2 weeks). Top item = build first. | 5 max | Orders on the grill |
| **NEXT** | Pull into NOW within 2-4 weeks. Already understood, ready to go. | 5 | Prepped and waiting |
| **LATER** | Pull into NEXT within 1-3 months. Needs more thinking or dependencies. | No limit | Items on the menu |
| **SOMEDAY** | Nice to have. No commitment. Might never build. | No limit | Ideas on a napkin |
| **DONE** | Shipped. Move items here when complete. Date them. | Keeps growing | Orders served |

### Weekly routine (15 minutes, every Monday)

```
1. Open BACKLOG.md
2. Look at NOW — did you finish anything this week?
   → Yes: Move it to DONE with today's date
   → No: It stays in NOW. Ask why it's stuck.

3. Is there space in NOW? (fewer than 5 items)
   → Yes: Pull the top item from NEXT into NOW
   → No: Finish something before pulling more in

4. Is NEXT looking thin?
   → Pull 1-2 items from LATER into NEXT
   → Spend 5 minutes understanding each one before promoting

5. Update "Last updated" date at the top
6. Done. 15 minutes. Close the file.
```

### When someone asks "can you build X?"

**Don't re-prioritize on the spot.** Use this script:

> "Added it to the backlog. I'll rank it during the next weekly review on Monday."

If they push back:

> "What currently-prioritized item should this replace?"

This forces the conversation to be about tradeoffs, not just adding more work.

### When you finish an item

1. Move it to `## DONE` with today's date
2. Pull the top item from NEXT into NOW
3. If nothing in NEXT feels ready to pull, break it down into smaller pieces
4. Celebrate. Even small wins count.

### How items move between sections

```
SOMEDAY → LATER   (you decide it's worth committing to)
LATER   → NEXT    (it's getting close, you understand the scope)
NEXT    → NOW     (you're actively working on it)
NOW     → DONE    (it's shipped!)

An item can also move backward:
NOW     → NEXT    (something more urgent came up)
NEXT    → LATER   (blocker discovered, deprioritized)
```

Moving backward isn't failure — it's being realistic about priorities.

### Breaking down big items

If an item feels too big for NOW, it's not one item — it's several. Split it.

```
❌ Bad: "Build authentication system" (too big, too vague)
✅ Good: "Add JWT token generation endpoint" (2-3 hours, one endpoint)

❌ Bad: "Write all documentation" (63 files)
✅ Good: "Annotate auth routes with API docs" (3 hours, one module)
```

**Test:** Can you finish this item in a week or less? If not, split it further.

### The 7 rules that make this work

1. **5 items in NOW only.** Want a 6th? One must move down. This forces hard choices. If everything is a priority, nothing is.

2. **One sentence per item.** If you need a paragraph to describe what you're building, it's too big. Split it. The details go in the linked PRD or plan document.

3. **"Why" before "What".** Every item answers: "Why does this matter to the user or business?" before "What do we build?" Context drives better implementation.

4. **Blockers are explicit.** If something can't start until X happens, say so. `Blocked by: API credentials from vendor` tells you to stop thinking about it until the blocker clears. Don't waste mental energy.

5. **Re-rank every 2 weeks.** Priorities change. What was #1 two weeks ago might be #8 today. The backlog is a living document, not a contract. If you don't re-rank, it rots.

6. **Backlog items reference their source.** Every item links to the PRD section, planning document, or agent that contains the full details. The backlog is the index — not the encyclopedia.

7. **DONE is celebrated.** Moving items to DONE is the best part. Date every completed item. Looking back at a growing DONE section is proof of progress.

### Tools: start simple, stay simple

| Complexity | Tool | When to use |
|-----------|------|-------------|
| **You are here →** | `docs/BACKLOG.md` — one markdown file | Solo dev. All you need. |
| **Future option** | GitHub Issues + GitHub Projects | 3+ contributors. Share with non-developers. |
| **Overkill** | Linear, Jira, Notion | 10+ people. Sprints, velocity tracking, epics. |

**Don't migrate to a tool until the markdown file breaks.** And the markdown file doesn't break until you physically can't find things in it. That day might never come for a solo project.

### FAQ

**Q: What if I finish all 5 NOW items before the 2 weeks are up?**
A: Great. Pull from NEXT. If NEXT is empty, pull from LATER. If LATER is empty, go outside — you've earned it.

**Q: What if I don't finish any NOW items in 2 weeks?**
A: The items are too big. Split them. Or you're working on too many things at once. Reduce to 3 items.

**Q: What if a critical bug appears and I need to drop everything?**
A: Move the least-important NOW item back to NEXT. Add the bug fix to NOW. Fix it. Then pull the original item back.

**Q: How detailed should each item be?**
A: Enough that someone else (or future-you) could start working on it without asking questions. Link to the full plan doc. The backlog item is the headline — the linked document is the article.

**Q: What's the difference between SOMEDAY and deleting an idea?**
A: SOMEDAY says "this is a valid idea but we're not committing to it." Deleting says "this is a bad idea." Most ideas should be SOMEDAY, not deleted. Storage is free. Ideas are cheap.

---

## NOW (building this sprint — 1-2 weeks)

*Move your top 1-5 items here.*

### 1. 📄 [Item title]

**Why:** [Why does this matter to the user or business?]

**What:** [One sentence describing what to build. Details in linked docs.]

**Effort:** [Hours/days estimate]

**PRD ref:** [Link to relevant doc]

---

## NEXT (building within 2-4 weeks)

*Items you'll pull into NOW next. Already understood, ready to go.*

### 1. [Item title]

**Why:** [Why]

**What:** [What]

**Effort:** [Estimate]

**Depends on:** [Any blockers from NOW?]

---

## LATER (building within 1-3 months)

*Items that need more thinking or have dependencies. Pull into NEXT as space opens.*

### Track A: [Theme name]

| # | Item | Effort | Depends on |
|---|------|--------|-----------|
| 1 | [Item] | [Estimate] | [Dependency] |
| 2 | [Item] | [Estimate] | [Dependency] |

---

## SOMEDAY (nice to have — no commitment)

*Ideas worth remembering. May or may not ever build. Storage is free.*

| # | Item | Why someday |
|---|------|-----------|
| 1 | [Item] | [Reason it's not prioritized] |

---

## DONE (shipped ✅)

### {{TODAY}}

| # | Item | What |
|---|------|------|
| ✅ | [Item] | [What was done] |

---

## Quick Reference

### Which agent or skill runs each item?

| Item # | Agent or Skill |
|--------|---------------|
| — | — |

### Key documents referenced

| Document | What it contains |
|----------|-----------------|
| — | — |

---

*Backlog format inspired by the Shape Up methodology (Basecamp) and Keep a Changelog.*
