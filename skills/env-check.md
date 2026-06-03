---
name: env-check
description: Audit environment variables across .env, secrets store (SSM/vault/etc.), and env.ts. Prevents the "works on my machine → deploy fails" loop caused by missing production env vars.
user-invocable: true
---

# Environment Variable Auditor

Cross-reference all required environment variables against local `.env` and production secrets store. Catches missing vars before deployment.

## Why this matters

Deploy failures from unset env vars are one of the most common production incidents. Code references environment variables that may not exist in production config. The app starts locally but crashes after deploy.

## Process

### 1. Extract required vars from env config

Parse your env config file for all `process.env.*` references. Identify required vs optional:

```typescript
// Required (not optional)
DATABASE_URL: z.string()

// Optional
FEATURE_FLAG_API_KEY: z.string().optional()
```

### 2. Check local .env

Compare required vars against `.env` in project root:

```bash
# Extract all env var names from .env
grep -oP '^[A-Z_]+(?==)' .env | sort
```

### 3. Check production secrets store

If using AWS SSM:
```bash
aws ssm get-parameters-by-path --path /your-project/prod/ --region your-region --query "Parameters[*].Name" --output text
```

If using another secrets store (HashiCorp Vault, Doppler, GitHub Secrets, etc.), use the appropriate CLI.

### 4. Cross-reference

| Variable | .env (local) | Secrets store (production) | Required? | Status |
|----------|-------------|---------------------------|-----------|--------|
| DATABASE_URL | ✅ | ✅ | Yes | ✅ OK |
| API_KEY | ✅ | ❌ | Yes | 🔴 MISSING IN PROD |
| FEATURE_FLAG | ❌ | ❌ | No (optional) | ⚠️ Not set anywhere |

### 5. Check code references

Grep for `process.env.` references NOT in your env config file:

```bash
grep -rn "process\.env\." --include="*.ts" --include="*.js" src/ | grep -v "env\.ts\|env\.js\|node_modules\|\.test\."
```

These are unvalidated direct accesses — they bypass validation and should be migrated into your env config.

### 6. Report

```
✅ 12/12 required vars present in .env
✅ 12/12 required vars present in production
⚠️ 2 optional vars missing
⚠️ 3 unvalidated process.env references outside env config
```

## Rules

- Run before every deployment
- Run after adding any new `process.env.*` reference
- Never add a `process.env.*` outside your env config file — always validate it
- If a new var is required, it MUST exist in both `.env` (local) and production secrets store before deploy
