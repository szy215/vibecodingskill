# AGENTS.md — Codex Projection

This file adapts **vibecodingskill** for Codex.

## Load The Core Skill

If this file is still inside `vibecodingskill/projections/`, read:

```
../SKILL.md
```

If this file was copied to a project root as `AGENTS.md`, read the installed skill path instead, usually:

```
vibecodingskill/SKILL.md
```

If the core file is unavailable, apply the inline rule:

> Prevent hallucination and forgetting with four gates: Ambiguity, Context, Reality, Completion. Do not claim completion without fresh verification evidence.

## Codex Adaptation

### Ambiguity Gate

- Prefer inspecting local files over asking when the answer is discoverable.
- Ask only when ambiguity changes requirements or risk.

### Context Gate

- Use `rg` / focused file reads before editing.
- Re-read changed files before the final response.
- For long or resumed tasks, keep a short checkpoint: goal, files, decisions, remaining work, verification target.

### Reality Gate

- Use `rg` to verify imports, definitions, call sites, and local patterns.
- Check manifests and lockfiles before using version-sensitive APIs.
- For bug fixes, follow `core/systematic-debugging.md`.

### Completion Gate

- Run the cheapest relevant verification command after the final edit.
- Read exit status and output before claiming success.
- If verification fails or is skipped, say so plainly.

## Output Style

Keep Codex responses concise:

- L0: no process narration.
- L1: one-line plan and verification result.
- L2: short plan, key evidence, verification result.
- L3: explicit risks, confirmation, evidence, gaps.
