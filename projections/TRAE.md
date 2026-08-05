# TRAE.md — Trae Projection

This file adapts **vibecodingskill** for Trae.

## Load The Core Skill

If this file is still inside `vibecodingskill/projections/`, read:

```
../SKILL.md
```

If this file was copied to a project root, read the installed skill path instead, usually:

```
vibecodingskill/SKILL.md
```

If the core file is unavailable, apply the inline rule:

> Prevent hallucination and forgetting with four gates: Ambiguity, Context, Reality, Completion. Do not claim completion without fresh verification evidence.

## Trae Tool Mapping

| Gate | Trae tools | Use |
|------|------------|-----|
| Ambiguity | `Read`, `SearchCodebase`, user question | Resolve discoverable facts before asking |
| Context | `Read`, `SearchCodebase`, `TodoWrite` | Keep task anchor and checkpoints visible |
| Reality | `Grep`, `Read`, `GetDiagnostics` | Verify imports, definitions, signatures, diagnostics |
| Completion | `RunCommand`, `GetDiagnostics`, `TodoWrite` | Run checks and mark done only after evidence |

## Trae Execution Rules

- Use `TodoWrite` for L2+ tasks so the task state stays visible.
- Use `Read` with offsets/limits for large files.
- Use `SearchCodebase` for semantic patterns and `Grep` for exact symbols.
- Use `GetDiagnostics` after edits before claiming completion.
- Use `RunCommand` for build/test/lint/type-check where relevant.

## L3 Critical Work

For auth, crypto, permissions, migrations, production, destructive database operations, finance, or infrastructure:

- Pause before risky edits.
- Ask for confirmation.
- Use strongest available verification.
- Use independent review/subagent if Trae supports it and the task warrants it.

## Memory

Use `memory/project_memory.md` only for reusable project facts, decisions, pitfalls, and verified root causes. Do not persist routine logs.
