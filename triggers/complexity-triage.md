# Complexity Triage

> 来源：原创。用于让可靠性成本匹配任务风险。
> 加载时机：任何编码、审查、调试或完成声明之前。

## Principle

Use the smallest protocol that still protects against hallucination and forgetting.

- Do not make trivial work ceremonial.
- Do not let critical work proceed on memory, guesses, or stale evidence.
- Escalate during execution when new risk appears.

## Levels

### L0: Trivial

Examples:
- Typo fixes
- Rename without behavior change
- Formatting
- Comment-only edits
- Import ordering

Required gates:
- Completion Gate light: confirm the intended edit exists and no obvious syntax/format issue was introduced.

Skip:
- Implementation Plan
- Forgetting Control
- Reflexion report
- Full build/test unless cheap and clearly relevant

Output:
- No process report unless the user asks.

### L1: Standard

Examples:
- Single function change
- Single-file bug fix
- Small test addition
- Local logic update
- Small refactor with clear scope

Required gates:
- Ambiguity Gate
- Completion Gate
- Reality Gate only when imports, APIs, framework behavior, or dependency behavior are uncertain

For bug fixes:
- Use `core/systematic-debugging.md`.

Output:
- One-line plan before editing when useful.
- Verification summary after editing.

### L2: Complex

Examples:
- Multi-file feature
- New module or service
- API design or integration
- Cross-file refactor
- Performance or compatibility work

Required gates:
- Ambiguity Gate
- Context Gate
- Reality Gate
- Completion Gate

Additional requirements:
- Verify planned APIs/imports/types before generating code.
- Re-read changed files before completion.
- Run build/test/lint/type-check or explain why a command is unavailable.
- Create a checkpoint if the task spans subtasks.

Output:
- Short plan.
- Key evidence used for uncertain APIs or patterns.
- Verification summary.

### L3: Critical

Examples:
- Authentication, authorization, permissions
- Cryptography
- Data migrations or schema changes
- Production deployment
- Database destructive operations
- Financial calculations
- Infrastructure-as-code

Required gates:
- All L2 gates
- User confirmation before risky edits
- Independent review or subagent review when available and appropriate
- Strongest available verification

Output:
- Explicit risk statement.
- Gate results.
- Commands run and evidence.
- Anything unverified or delegated to the user.

## Decision Tree

```
Does it touch security, data integrity, production, finance, or destructive infrastructure?
├── yes -> L3
└── no  -> Does it span multiple files/modules or introduce a new contract?
    ├── yes -> L2
    └── no  -> Does it change runtime behavior?
        ├── yes -> L1
        └── no  -> L0
```

## Dynamic Escalation

Escalate immediately if:

| Trigger | Action |
|---------|--------|
| More files are needed than planned | Move L1 -> L2 |
| A hidden dependency or public contract appears | Move L1 -> L2 |
| Security, data, production, or destructive behavior appears | Move to L3 and pause for confirmation |
| Verification cannot prove the completion claim | Report incomplete or unverified |

Do not silently downgrade during execution. If work turns out simpler than expected, finish with the current level's checks.

## User Overrides

Users may request lighter checks. Respect the request, but report the reduced confidence:

```
Verification was skipped by request. I made the edit, but I cannot claim it is verified.
```

Users may request stricter checks. Apply the higher level.

## Skip Conditions

Skip this triage only for pure conversation that makes no code claims and changes no files.
