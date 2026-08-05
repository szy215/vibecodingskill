# CLAUDE.md — Claude Projection

This file adapts **vibecodingskill** for Claude.

## Load The Core Skill

If this file is still inside `vibecodingskill/projections/`, read:

```
../SKILL.md
```

If this file was copied to a project root as `CLAUDE.md`, read the installed skill path instead, usually:

```
vibecodingskill/SKILL.md
```

If the core file is unavailable, apply the inline rule:

> Prevent hallucination and forgetting with four gates: Ambiguity, Context, Reality, Completion. Do not claim completion without fresh verification evidence.

## Claude Adaptation

### Ambiguity Gate

- Use thinking to compare interpretations, but expose only the concise ambiguity or decision.
- Ask the user when safety, data, production, or requirements are genuinely unclear.

### Context Gate

- Keep the task anchor visible: goal, constraints, key files, acceptance evidence.
- For long work, write short checkpoints and refresh them before resuming.
- Use project memory only for reusable project facts.

### Reality Gate

- Verify uncertain APIs from source, docs, types, or local examples before editing.
- After editing, re-read changed code and check imports/signatures/claims.
- For L2+ work, use `triggers/hallucination-control.md`.

### Completion Gate

- Use available tools to run build/test/lint/type-check or inspect the relevant artifact.
- Do not say "fixed", "done", or "works" without fresh evidence.

## Memory

Claude may use `CLAUDE.md` for project memory only when the project intentionally uses it as a shared memory surface. Otherwise prefer a project-level `PROJECT_MEMORY.md`.

Memory must be project-specific, verified or clearly marked unverified, and useful for future tasks.
