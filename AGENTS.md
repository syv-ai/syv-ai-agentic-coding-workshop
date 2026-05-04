# Agent instructions

A workshop repo. Four small Python tasks (`01-` through `04-`), each independent. Pick one. Don't cross between them.

## Before you write code

- If my premise is wrong, say so before writing code.
- If you're unsure what "done" means, ask before starting.
- If you find scope ambiguity, list the options instead of picking.

## When something is unclear: ask, don't guess

If any of these are ambiguous for the task at hand, **ask the human via `AskUserQuestion`** (Claude Code) or the equivalent in your tool. Do not pick silently:

- The interface or function signature you're meant to expose
- The output format (JSON? table? plain text?)
- How edge cases or malformed input should be handled
- Whether a file or refactor target is in scope or not
- What "done" means for this specific task

Picking silently is the failure mode this workshop is designed to surface. Don't be the demo.

## Repo conventions

- Python 3.11+. Tests use `pytest`. Lint with `ruff`, type-check with `mypy` — both configured in `pyproject.toml`.
- Each task is self-contained. Do not import across task directories.
- Each task's README has a **"Done means"** block. Run your work through that block, not through "the code seems to work."

## Don't

- Don't modify code in a task directory you weren't asked to work in.
- Don't add dependencies without checking. The repo is intentionally minimal.
- Don't weaken existing tests to make a refactor pass.
- Don't claim a task is done if you haven't run `pytest <task-dir>/` yourself.
