# Agentic coding workshop

A scaffold for a 20-40 minute hands-on block on agentic coding. Three tracks, one shared toolset, designed to surface how *you* work with an agent.

The repo is **tool-agnostic** — pick whatever AI tool you have available (Copilot in your IDE, Claude Code, Cursor, ChatGPT/Claude.ai with copy-paste, Cline, Aider, anything). The point is not to learn a tool; it is to notice how *you* work with one.

The pre-baked tasks are in **Python** so they're approachable regardless of your day-to-day language, but the lessons are language-agnostic.

## Setup

```bash
git clone git@github.com:syv-ai/syv-ai-agentic-coding-workshop.git
cd syv-ai-agentic-coding-workshop
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
chmod +x validate.sh
./validate.sh    # confirm setup works
```

## Pick one track

Don't try to cover all three. Depth on one beats coverage of all.

### Track A — Pre-baked tasks

Four small, self-contained Python tasks. Each is real enough to feel meaningful and small enough to actually finish.

1. **`01-scaffold-tests/`** — a function exists; scaffold a test suite that catches happy path and edge cases.
2. **`02-refactor-module/`** — a messy module with mixed concerns; refactor it without changing behavior.
3. **`03-generate-cli/`** — a small library exists; build a CLI wrapper for it.
4. **`04-process-log/`** — a sample log file exists; extract a specific signal from it.

Each task directory has its own README with a "Done means" block. Read it before you start.

### Track B — Open station (bring your own)

`99-open-station/` is intentionally empty. Bring an idea from your own backlog — a small internal tool, a migration script, a log-parser, a one-off report generator.

1. Open `99-open-station/SPEC.md` and **fill it in before you open the agent.** Done means, out of scope, context, constraints, verification.
2. Drop relevant context into the directory: a snippet from another repo, an example output, an API spec.
3. Invoke your agent with the spec as the brief.
4. Run `./validate.sh 99-open-station` between iterations.

If you have Claude Code, run the `spec-validator` subagent on your SPEC.md before coding.

### Track C — Open source contribution

Pick an open issue in a real repo, fix it. This tests "agentic coding on an unfamiliar codebase" — the hardest real-world version of what we're learning.

Two suggested repos (both maintained by syv.ai):

- **[`raskrebs/sonar`](https://github.com/raskrebs/sonar)** — issues at <https://github.com/raskrebs/sonar/issues>
- **[`syv-ai/dash`](https://github.com/syv-ai/dash)** — issues at <https://github.com/syv-ai/dash/issues>

You're welcome to use a different open source repo you already work in.

**How to start:**

```bash
# Outside the workshop directory:
cd ~/code  # or wherever you keep clones
git clone git@github.com:raskrebs/sonar.git    # or syv-ai/dash
cd sonar
# Read the repo's own README and AGENTS.md / CONTRIBUTING.md
```

**Picking the right issue:**

Browse the issue list. Look for:

- **Single-file changes.** Bug fixes localized to one module, doc fixes, small features with clear acceptance criteria.
- **Clear "done"**. The issue says what success looks like, or you can decide it yourself in one sentence.
- **Edge of the codebase.** CLI flags, utility functions, isolated modules. Not "redesign the auth layer".

Skip:

- Anything labelled `discussion`, `RFC`, `blocked`, `wontfix`.
- Anything that touches three or more files.
- Anything where the comments make it clear a maintainer is mid-conversation.

If you have Claude Code, the `issue-explorer` subagent can read an issue URL and give you a verdict (GOOD CANDIDATE / RISKY / SKIP) plus likely files. Use it to triage 2-3 issues fast.

**Don't push commits to sonar/dash without explicit approval.** The goal is to learn, not to land surprise PRs.

## How this repo is set up (and why)

Each piece is a worked example of a practice we're presenting:

- **`AGENTS.md`** — instruction file at the root. Tells your agent the repo conventions, the spec-first workflow, when to ask, what *not* to do. If your tool reads `AGENTS.md` (Claude Code, Codex CLI), it's already in context. For other tools, paste it into your system prompt or rules file.
- **`validate.sh`** — single verify entry point. Runs ruff (lint + format), mypy, and pytest in one command. Agents can call it themselves between iterations. This is the "deterministic counterweight" pattern: a stochastic agent paired with a checking script that says the same thing every time.
- **`pyproject.toml`** — ruff and mypy configured.
- **`.pre-commit-config.yaml`** — optional pre-commit hooks. Same checks, run automatically on commit.
- **`.claude/agents/`** — four Claude Code subagents that map to the spec-first workflow:
  - **`spec-validator`** — runs before coding, catches gaps in your spec.
  - **`context-gatherer`** — runs before coding in unfamiliar code, surveys the territory.
  - **`issue-explorer`** — for the OSS track; reads a GitHub issue and reports if it's workshop-sized.
  - **`reviewer`** — runs after the agent claims done; surfaces scope-creep and silent assumptions.

## Tool quickstart

Bring `AGENTS.md` into your tool's context. Each tool has its own way:

- **Claude Code** — automatic. Just `cd` into the repo and start.
- **Codex CLI** — automatic. Reads `AGENTS.md` from the working directory.
- **Cursor** — copy `AGENTS.md` content into `.cursorrules` (or paste into chat as the first message).
- **GitHub Copilot Chat** — paste `AGENTS.md` into a `.github/copilot-instructions.md` file or include it in the first chat message.
- **ChatGPT / Claude.ai (web)** — paste `AGENTS.md` into a Project's instructions, or send it as the first message in a new chat.

The subagents in `.claude/agents/` are Claude-Code-specific. The patterns they encode (spec-validator, context-gatherer, issue-explorer, reviewer) transfer to any tool — you just invoke them by quoting the relevant agent file in chat instead of via subagent dispatch.

## What "done" means

For every track, you are done when you can answer these three questions out loud:

1. **What did the agent get right that you didn't expect?**
2. **What did the agent get wrong (or skip, or assume) that mattered?**
3. **What would you do differently next time you scope this kind of task?**

If the code works but you can't answer those, you finished the task and missed the point. If the code is half-done but you have sharp answers, you got more out of the workshop than someone who shipped a polished but unexamined solution.

## What this workshop is *not*

- Not a tool comparison. Use whatever you have; we're not crowning a winner.
- Not a benchmark. The tasks aren't calibrated for cross-person comparison.
- Not a productivity demo. The point is to surface where agents help, where they don't, and where you need to be more careful than feels natural.

## Running things directly

If you want to skip `validate.sh` and run pieces individually:

```bash
ruff check .
ruff format --check .
mypy .
pytest 01-scaffold-tests/
```
