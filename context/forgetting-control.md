# Forgetting Control

> 加载时机：L2+ 任务、长上下文任务、恢复中断任务、多文件任务、调试任务。

## Principle

Prevent forgetting by keeping the task anchor alive:

- What is the goal?
- What must not be broken?
- Which files and contracts matter?
- How will completion be proven?
- What is the current state?

The U-curve idea is useful background, but the operational rule is simpler: put critical facts where the agent will actually use them, and refresh them before editing or resuming.

## Task Anchor

At the start of non-trivial work, identify:

| Anchor | Meaning |
|--------|---------|
| Goal | The concrete outcome requested by the user |
| Hard constraints | Safety, data, API, compatibility, style, scope |
| Acceptance evidence | Build/test/lint/reproduction/smoke result needed |
| Key files | Files being changed and files defining their contracts |
| Current state | What has been done, what remains, what is uncertain |

For L1, this may be a short internal note. For L2+, keep it explicit enough to survive long context.

## Context Loading

Load context by relevance, not by volume.

Priority:

1. User request and latest correction.
2. Files being edited.
3. Types/interfaces/contracts those files depend on.
4. Relevant tests or reproduction.
5. Existing similar implementation.
6. Background docs or history.

Avoid reading many full files "just in case". Use `context/chunking-strategy.md` when files are large.

## Refresh Points

Refresh the task anchor:

- Before the first edit.
- After any dynamic scope change.
- Before switching subtasks.
- After a long debugging branch.
- Before the final response.
- After interruption, resume, or context compaction.

Refresh means re-checking the latest user instruction, changed files, current plan, and verification target.

## Checkpoints

For L2+ or long tasks, compress state at natural boundaries:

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

Keep checkpoints short. They exist to prevent forgetting, not to narrate every action.

## Agent Adaptation

### Codex

- Use `rg` and focused file reads.
- Re-read changed files before completion.
- Keep user updates short; do not print full internal reports unless useful.

### Claude

- Use project memory and longer summaries when context is large.
- Restate the task anchor before substantial generation.

### Cursor

- Put key files in `@` references.
- Use `@Codebase` for local patterns and `@Docs` for external API uncertainty.
- Check the Problems panel before completion claims.

### Trae

- Use `Read` for key files, `SearchCodebase` for patterns, `Grep` for exact symbols.
- Use `TodoWrite` for visible checkpoints on L2+ tasks.

## Anti-Patterns

- Loading unrelated files to feel safer.
- Forgetting the latest user correction after reading old context.
- Continuing after scope expansion without re-triage.
- Summarizing history but omitting current verification target.
- Persisting generic advice instead of project-specific facts.
