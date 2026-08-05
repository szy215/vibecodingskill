# Memory Compression

> 加载时机：L2+ 任务、跨会话连续任务、长任务 checkpoint、恢复中断任务。

## Principle

Memory exists to prevent forgetting, not to archive the conversation.

Persist only facts that will help a future agent avoid repeating mistakes or losing project-specific context.

## What To Keep

Keep:

- Project-specific conventions.
- Architecture decisions and reasons.
- API contracts discovered during the task.
- Root causes of bugs and how they were verified.
- Reusable pitfalls: "do not do X because Y".
- Key file maps that are not obvious from names.

Discard:

- Generic programming advice.
- Routine command logs.
- Long exploration transcripts.
- Failed attempts unless the lesson is reusable.
- Full file contents.
- User-facing chatter.

## Memory Layers

### Session Checkpoint

Use inside the current task when context becomes noisy or work spans subtasks.

```
Checkpoint:
- Goal:
- Completed:
- Current files:
- Key decisions:
- Remaining:
- Verification target:
- Open uncertainty:
```

### Cross-Session Memory

Write only after L2+ work when a reusable project fact was learned.

```
Project Memory Update:
- Convention:
- Decision:
- Pitfall:
- Key file:
- Evidence:
```

## Agent Storage

| Agent | Recommended storage |
|-------|---------------------|
| Codex | `.codex/memory/project.md` or project-level `PROJECT_MEMORY.md` |
| Claude | `CLAUDE.md` project memory section or project-level `PROJECT_MEMORY.md` |
| Cursor | `.cursor/rules/` or project-level `PROJECT_MEMORY.md` |
| Trae | `memory/project_memory.md` |

Do not write another agent's instruction file as a shortcut. For example, Codex should not append to `CLAUDE.md` unless the user explicitly wants that shared memory surface.

## When To Write

Write memory when:

- A convention was discovered and will recur.
- A bug root cause was non-obvious.
- A project-specific API contract was clarified.
- A decision changes future implementation choices.
- A long task needs a resume point.

Do not write memory when:

- The task was L0/L1 and no reusable project fact emerged.
- The fact is obvious from code.
- The content is generic engineering advice.

## Integration With Forgetting Control

Use cross-session memory as Context Gate input:

1. Read relevant memory before L2+ work if available.
2. Keep memory facts near the task anchor.
3. Refresh memory-derived assumptions against current code when they may be stale.
4. Write only after verification or after clearly marking work as unverified.
