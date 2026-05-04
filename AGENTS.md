# Agent instructions

A workshop repo. Three tracks for hands-on agentic coding:

- **`01-` through `04-`** — pre-baked Python tasks, each independent. Pick one. Don't cross between them.
- **`99-open-station/`** — bring your own idea. Fill in `SPEC.md` first.
- **OSS contribution** — clone an external repo (`raskrebs/sonar` or `syv-ai/dash`) and pick an open issue. See README for guidance.

This file applies to all three tracks.

## Spec-first, always

Before you write code, you should be able to answer:

1. **Done means what?** One sentence.
2. **What is out of scope?** Files, behaviors, systems you must not touch.
3. **What context do I need that's not in the code?** Conventions, tacit knowledge, external docs.

If any of these are unclear, ask the human via `AskUserQuestion` (Claude Code) or the equivalent in your tool. **Picking silently is the failure mode this workshop is designed to surface.** Don't be the demo.

For the open station, the SPEC.md template walks through this. For pre-baked tasks, the task's own README has a "Done means" block. For OSS work, the GitHub issue is your spec — read it carefully and ask before you guess at scope.

## Before you write code

- If my premise is wrong, say so before writing code.
- If you're unsure what "done" means, ask before starting.
- If you find scope ambiguity, list the options instead of picking.
- If you're working in an unfamiliar codebase (OSS track), survey first. Use the `context-gatherer` subagent if you have it.

## Verify with `validate.sh`

The repo has one verify entry point at the root:

```bash
./validate.sh                 # everything
./validate.sh 01-scaffold-tests   # one task directory
./validate.sh 99-open-station    # the open station
```

It runs ruff (lint + format check), mypy, and pytest in one go. Call it between iterations and fix what fails. Don't claim a task is done if you haven't run it yourself and it didn't pass.

## Subagents available

In `.claude/agents/`. Invoke explicitly when relevant:

- **`spec-validator`** — before you start coding, run your spec through this. Catches missing "done means", silent assumptions, missing constraints.
- **`context-gatherer`** — when you're working in code you don't know (OSS track especially), survey the codebase before implementing.
- **`issue-explorer`** — for the OSS track. Reads a GitHub issue and reports whether it's workshop-sized, what files are likely involved, what's ambiguous.
- **`reviewer`** — after you claim a task is done, before the human reviews. Surfaces scope-creep, silent assumptions, missing verification.

The pre-implementation subagents (spec-validator, context-gatherer, issue-explorer) exist because most slop comes from skipping the upstream work, not from the code itself.

## Repo conventions

- Python 3.11+. Tests use `pytest`. Lint with `ruff`, type-check with `mypy` — both configured in `pyproject.toml`.
- Each task directory is self-contained. Don't import across them.
- Each pre-baked task's README has a **"Done means"** block. Run your work through that block, not through "the code seems to work."
- The `99-open-station/SPEC.md` is the contract for that station — agent and human both write to it.

## When something is unclear: ask, don't guess

Ambiguous, ask first:

- The interface or function signature you're meant to expose
- The output format (JSON? table? plain text?)
- How edge cases or malformed input should be handled
- Whether a file or refactor target is in scope or not
- What "done" means for this specific task

## Don't

- Don't modify code in a task directory you weren't asked to work in.
- Don't add dependencies without checking. The repo is intentionally minimal.
- Don't weaken existing tests to make a refactor pass.
- Don't claim a task is done if `./validate.sh <task-dir>` hasn't passed.
- Don't push commits to the OSS repos (sonar, dash) without explicit human approval — the goal is to learn, not to land surprise PRs.
