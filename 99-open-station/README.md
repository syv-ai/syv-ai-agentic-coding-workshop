# 99 — Open station

Bring your own task. Use this directory as a scratchpad and the rest of the repo (`AGENTS.md`, `validate.sh`, `pyproject.toml`, the `.claude/agents/` subagents) as scaffold.

## How to use this station

1. Open `SPEC.md` and fill it in. **Do this before you open your agent.** Pen and paper is fine, but write it down somewhere.
2. Drop relevant context into this directory: a README from another repo, a snippet of code you want to mimic, an example output you want the agent to match.
3. Invoke your agent with the spec as the brief. If you have Claude Code, run the `spec-validator` subagent first to catch missing pieces.
4. Run `./validate.sh 99-open-station` between iterations.

## What works as a workshop-sized open task

Good fits:
- A small internal tool you've thought about but never built
- A migration script you've been meaning to write
- A log-parser, a data-cleaner, a one-off report generator
- A wrapper around an internal API

Less good fits for 20 minutes:
- Anything that requires production credentials
- Anything that touches a system you can't recover from
- Anything where "done" is genuinely fuzzy (start by sharpening it)

## Note

This directory is intentionally empty (besides this README and the spec template). What you put here is yours; don't commit it back if it contains anything sensitive.
