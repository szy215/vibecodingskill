# Hallucination Control

> 加载时机：L2+ 任务、使用不熟悉 API/依赖/框架时、生成代码后需要核查事实时。

## Principle

Prevent hallucination at the two points where it usually enters:

1. **Before editing**: the agent guesses an API, import, signature, version, or local pattern.
2. **After editing**: the agent claims the code works without checking reality.

This module is not a report template. It is a gate.

## Pre-Edit Reality Check

Run this before generating or editing when the change depends on uncertain facts.

Check:

| Risk | Evidence to gather |
|------|--------------------|
| Unknown API or function | Read source, type definition, or official docs |
| Import path | Search exports and existing imports |
| Framework behavior | Read local examples, project docs, or official docs |
| Dependency version | Check lockfile, package manifest, requirements, go.mod, Cargo.toml |
| Local convention | Search similar code in the repo |
| Security/data behavior | Use primary docs/source and pause for L3 confirmation |

Protocol:

```
1. List the uncertain APIs, imports, types, framework calls, and local patterns.
2. Verify each from source, types, docs, or existing project code.
3. Remove or replace anything that cannot be verified.
4. Edit only after the needed facts are fresh in context.
```

For L1, this can be implicit and brief. For L2/L3, it is mandatory.

## Post-Edit Reality Check

Run this after editing and before completion claims.

Check:

- Changed files were re-read after the final edit.
- New imports resolve to real exports.
- Function calls match actual signatures.
- Return values and errors are handled according to the contract.
- Types compile or the relevant type checker was run.
- Claims in the final response are backed by code or command output.

Protocol:

```
1. Re-read changed code.
2. Search definitions for new imports/functions when type-checking is unavailable or insufficient.
3. Run the relevant checker or tests.
4. Remove unsupported claims from the final response.
```

## Evidence Standards

Acceptable evidence:
- Source code definitions
- Type definitions
- Official documentation
- Existing project examples
- Build/test/lint/type-check output
- Reproduced bug behavior before and after the fix

Not evidence:
- "I remember this API"
- "This should work"
- "The logic seems correct"
- "Tests passed earlier"

## Output Guidance

Do not dump a full Hallucination Control report for routine work.

| Level | Output |
|-------|--------|
| L0 | none |
| L1 | mention only if an uncertainty changed the implementation |
| L2 | summarize key evidence and verification |
| L3 | explicitly list risks, evidence, unresolved uncertainty, and verification |

## Failure Handling

If a fact cannot be verified:

- Prefer a simpler verified approach.
- Ask the user when the uncertainty changes requirements or risk.
- Do not proceed with a guessed API in L2+.
- Do not claim success when verification is missing or failed.
