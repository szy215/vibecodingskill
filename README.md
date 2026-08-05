# Vibe Coding Skill

A cross-agent reliability skill for reducing two AI coding failures:

1. **Hallucination**: inventing APIs, imports, functions, behavior, or completion claims.
2. **Forgetting**: losing the goal, constraints, key files, current state, or acceptance criteria during long work.

The design borrows useful ideas from:

- `obra/superpowers`: verification before completion and systematic debugging.
- `NeoLabHQ/context-engineering-kit`: reflection, memory, and context discipline.
- `multica-ai/andrej-karpathy-skills`: think-before-coding, projection, and simplicity.

The goal is not to mirror those projects. The goal is to keep only the parts that directly fight hallucination and forgetting across Codex, Claude, Cursor, and Trae.

## Core Model

The skill is organized around four gates:

| Gate | Purpose |
|------|---------|
| Ambiguity Gate | Do not guess unclear requirements, APIs, contracts, or environments |
| Context Gate | Keep the task anchor alive: goal, constraints, key files, current state, acceptance evidence |
| Reality Gate | Verify uncertain APIs/imports/signatures before and after editing |
| Completion Gate | Do not claim done/fixed/passing/works without fresh verification evidence |

`triggers/complexity-triage.md` maps these gates to L0-L3 task risk levels so small tasks stay lightweight and critical tasks get strong checks.

## Directory Structure

```
vibecodingskill/
├── SKILL.md
├── core/
│   ├── reflexion-self-check.md
│   ├── systematic-debugging.md
│   ├── think-before-coding.md
│   └── verification-before-completion.md
├── context/
│   ├── chunking-strategy.md
│   ├── forgetting-control.md
│   └── memory-compression.md
├── triggers/
│   ├── complexity-triage.md
│   └── hallucination-control.md
├── projections/
│   ├── AGENTS.md
│   ├── CLAUDE.md
│   ├── .cursorrules
│   └── TRAE.md
└── scripts/
    └── install-projections.ps1
```

## Activation

Agents only read files in their own expected locations. The projection files in `projections/` are source templates; install them into the target project before expecting the skill to activate.

Recommended:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-projections.ps1 -Target C:\path\to\project -Agent all
```

This installs:

| Agent | Installed entry |
|-------|-----------------|
| Codex | `AGENTS.md` |
| Claude | `CLAUDE.md` |
| Cursor | `.cursorrules` |
| Trae | `TRAE.md` |

It also copies the core skill to:

```
vibecodingskill/SKILL.md
```

Use `-Agent codex`, `-Agent claude`, `-Agent cursor`, or `-Agent trae` to install one projection. Use `-Force` to refresh an existing install.

Manual install:

- Copy `projections/AGENTS.md` to project root `AGENTS.md` for Codex.
- Copy `projections/CLAUDE.md` to project root `CLAUDE.md` for Claude.
- Copy `projections/.cursorrules` to project root `.cursorrules` for Cursor.
- Copy `projections/TRAE.md` to project root `TRAE.md` for Trae.
- Ensure the project root also contains `vibecodingskill/SKILL.md`.

## Usage Philosophy

Keep routine work quiet:

- L0: edit and lightly verify.
- L1: short plan and verification summary.
- L2: short plan, key evidence, verification summary.
- L3: explicit risk, confirmation, evidence, verification, and review where available.

The skill should make agents more reliable, not more ceremonial.

## License

MIT
