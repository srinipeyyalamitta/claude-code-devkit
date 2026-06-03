---
name: lifecycle
description: Enforce Lifecycle-First Design before any multi-file change. Produces request trace, state mutation map, and edge case matrix.
---

# Lifecycle Skill

Trigger the Lifecycle-First Design workflow before implementing any change that touches ≥2 files or involves middleware/route/auth changes.

## When to invoke

Before writing ANY code for:
- New API routes or middleware
- Auth/permission changes
- Multi-file features
- Multi-tenant/subdomain changes
- Feature gating changes

## What it produces

Claude must output all of the following before writing a single line of code:

### 1. Request Lifecycle Trace

For every affected request path:
```
Browser: {URL}
  ↓ DNS / CDN → Server
  ↓ Reverse proxy: which block matches? Headers set?
  ↓ Middleware chain (IN ORDER)
  ↓ Controller → Service → Query → Database
  ↓ Response → Browser → Next action
```

### 2. State Mutation Map

| Step | Middleware | Sets | Overwrites? | Notes |
|------|-----------|------|-------------|-------|
| ... | ... | ... | ... | ... |

### 3. Edge Case Matrix

| Scenario | Expected behavior | Actual before code |
|----------|------------------|--------------------|
| ... | ... | ... |

### 4. Pre-Deploy Checklist

- [ ] Type-check passes for all packages
- [ ] Dev server starts without errors
- [ ] Auth/login works locally
- [ ] One gated API call passes
- [ ] One ungated API call works as before
- [ ] No new env vars required that aren't in production config

## Rules

- Never skip this for multi-file changes
- The test: Can Claude trace every possible request path and state mutation BEFORE writing code?
- If the answer is no, the design is incomplete
