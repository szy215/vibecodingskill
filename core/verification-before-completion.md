# Verification Before Completion

> 来源：改编自 obra/superpowers。
> 加载时机：任何完成、修复、通过、可用声明之前。

## Iron Law

```
NO COMPLETION CLAIMS WITHOUT FRESH VERIFICATION EVIDENCE
```

Fresh evidence means evidence gathered in the current task after the final relevant change.

## Completion Claims

Do not say:

- "done"
- "fixed"
- "passing"
- "works"
- "implemented successfully"

unless a command, reproduction, checker, or direct inspection proves the claim.

## Evidence By Task Type

| Task | Strong evidence |
|------|-----------------|
| Bug fix | Original failure reproduced or represented, then shown gone |
| New feature | Build/checks plus relevant tests or smoke path |
| Refactor | Build/checks plus relevant existing tests |
| Type change | Type checker or compiler |
| Config change | Config validation and service/startup check when applicable |
| Dependency update | Lockfile/package version plus build/tests |
| Docs-only | Changed docs inspected; examples/links checked when relevant |
| L0 edit | File inspected; no obvious syntax/format break |

## Verification Protocol

1. Identify the claim you want to make.
2. Choose the cheapest command or inspection that proves it.
3. Run it after the last change.
4. Read the output and exit status.
5. Report success, failure, partial verification, or skipped verification honestly.

Examples:

```bash
# JavaScript/TypeScript
npm run build
npm test
npx tsc --noEmit
npm run lint

# Python
python -m pytest
python -m mypy .
ruff check .

# Go
go test ./...
go build ./...

# Rust
cargo test
cargo build
```

Use project-specific scripts when available.

## Reporting

Keep reports proportional:

| Level | Report |
|-------|--------|
| L0 | "Verified by inspecting the changed file" or omit if obvious |
| L1 | Command or inspection and result |
| L2 | Commands run, key pass/fail result, any gaps |
| L3 | Full evidence, gaps, risks, and any independent review result |

If verification fails:

```
Verification failed: [command/result].
I cannot claim this is complete yet.
```

If the user skipped verification:

```
Verification was skipped by request. I made the edit, but I cannot claim it is verified.
```

## Common Violations

- Claiming success from reasoning alone.
- Using test results from before the final edit.
- Saying failures are pre-existing without verifying that fact.
- Running checks, seeing failure, and still claiming completion.
- Treating confidence as evidence.
