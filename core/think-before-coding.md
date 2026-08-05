# Think Before Coding

> 来源：改编自 multica-ai/andrej-karpathy-skills。
> 加载时机：L1+ 任务、需求/API/环境存在不确定性时。

## Principle

Think just enough to avoid guessing.

This module supports the Ambiguity Gate. It is not a requirement to print a long plan for every task.

## Pre-Edit Questions

Before editing, check:

1. **Intent**: What outcome did the user actually ask for?
2. **Scope**: Which files or behaviors should change, and which should not?
3. **Uncertainty**: What am I assuming about APIs, imports, environment, data shape, or existing conventions?
4. **Simplicity**: Is there a smaller verified change that solves the task?
5. **Risk**: Does this touch security, data, production, migrations, finance, or public contracts?
6. **Evidence**: What must be verified before claiming completion?

## When To Ask

Ask the user when:

- Multiple interpretations would lead to different implementations.
- The task touches L3 risk and needs confirmation.
- The answer cannot be discovered from local code/docs.
- The user request conflicts with existing project constraints.

Do not ask when a quick file read, search, test, or doc lookup can answer safely.

## Output Guidance

| Level | Before-edit output |
|-------|--------------------|
| L0 | none |
| L1 | one-line plan when useful |
| L2 | short plan with files, risks, and verification target |
| L3 | explicit assumptions, risk, confirmation request, verification plan |

Example L1:

```
Plan: update the parser's null handling in parser.ts, then run the focused parser tests.
```

Example L2:

```
Plan:
- Change request parsing in api/request.ts and update related tests.
- Verify existing route middleware pattern before editing.
- Run type-check and request tests.
```

## Anti-Patterns

- Writing a plan that restates the obvious.
- Asking the user instead of reading discoverable code.
- Proceeding with guessed APIs in L2+.
- Expanding scope silently because a plan was vague.
