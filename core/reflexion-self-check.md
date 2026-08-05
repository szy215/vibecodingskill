# Reflexion Self-Check

> 来源：改编自 NeoLabHQ/context-engineering-kit。
> 加载时机：L1+ 编辑后、验证前；L2+ 与 Hallucination Control 结合使用。

## Principle

Reflect to catch mistakes, not to produce a ceremonial report.

Use this as a short Reality Gate after editing:

```
Read -> Critique -> Refine -> Verify
```

## Read

Re-read the changed code after the final edit.

Check:

- Did the edit implement the intended change?
- Did it touch extra behavior?
- Are imports real?
- Are called functions and types real?
- Are error and edge paths handled?

## Critique

Ask adversarially:

- What is the first thing likely to fail at runtime?
- Did I rely on a remembered API without checking it?
- Did I preserve existing behavior outside the requested scope?
- Did I handle null/empty/error/boundary cases relevant to the task?
- Did I create a security, data, or production risk that changes triage level?

## Refine

Before verification:

- Fix any concrete issue found.
- Re-read again if the refinement was non-trivial.
- Escalate triage if new risk appears.

## L2+ Deep Check

For complex work:

- Compare implementation against the task anchor.
- Re-check new imports, signatures, and public contracts.
- Load relevant tests or call sites.
- Use `triggers/hallucination-control.md` for uncertain APIs or claims.

## Output Guidance

Do not emit a full Reflexion report by default.

| Level | Output |
|-------|--------|
| L0 | none |
| L1 | mention only meaningful issue/refinement |
| L2 | short self-check summary if it affects confidence |
| L3 | explicit risks, refinements, and unresolved uncertainty |

If no concrete issue was found, do not write a long "no issues" report. Proceed to verification.
