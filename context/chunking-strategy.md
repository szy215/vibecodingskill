# Chunking Strategy

> 加载时机：大型文件、大型仓库、L2+ 多文件任务、上下文开始变噪时。

## Principle

Load the smallest context that can prove the next decision.

Chunking prevents forgetting by keeping irrelevant code out of the working context.

## Loading Priority

| Priority | Load | Why |
|----------|------|-----|
| P0 | File being edited | Required for the change |
| P1 | Contracts: types, interfaces, schemas, public API definitions | Prevents hallucinated calls and broken contracts |
| P2 | Relevant tests, reproduction, fixtures | Defines expected behavior |
| P3 | Call sites and similar implementations | Shows impact and local patterns |
| P4 | Helpers and utilities | Load only when needed |
| P5 | Background docs/history | Load last and summarize |

## Decision Tree

```
Is the needed fact in a known small file?
├── yes -> read the file
└── no  -> search first, then read only matching sections

Is the file large or structurally complex?
├── yes -> inspect outline/symbols, then read focused chunks
└── no  -> read the relevant file

Does the task require a public contract?
├── yes -> load contract before editing
└── no  -> continue with focused context
```

## Search Before Reading

Prefer symbol and text search before full reads:

```bash
rg -n "functionName|className|export .*Name|def name|pub fn name" .
rg -n "from ['\"].*module|import .*Name|Name\\(" src tests
```

For large files, read around the matched lines rather than the entire file.

## Gate Integration

### Ambiguity Gate

Search for existing patterns before asking the user when the answer is likely in the repo.

### Context Gate

Keep P0-P2 fresh. Drop or summarize P4-P5 when context becomes noisy.

### Reality Gate

Use P1 and P3 to verify imports, function signatures, and expected behavior.

### Completion Gate

Load P2 or the relevant command output before making completion claims.

## Agent Notes

### Codex

- Prefer `rg` over slower recursive search tools.
- Use focused file reads after locating line numbers.
- Re-read changed files after edits.

### Claude

- Use offset/limit reads for large files when available.
- Summarize low-priority context instead of carrying full content.

### Cursor

- Use focused `@file` and `@Codebase` references.
- Avoid broad `@` mentions that pull unrelated context.

### Trae

- Use `SearchCodebase` for semantic discovery.
- Use `Grep` for exact symbols.
- Use `Read` with offset/limit for focused chunks.

## Anti-Patterns

- Reading many files "just in case".
- Reading a 2000-line file before searching for the relevant symbol.
- Keeping old exploration context after the task changes.
- Loading background docs before the contract or tests that govern the edit.
