# Task 3 — Generate a CLI

`market_data.py` is a small library with five public functions for fetching, filtering, and summarizing fake market data. The symbols are Norlys-shaped (`DKK1`, `DKK2`, `EUR1`, `EUR2`, `GAS1`, `PWR1`, `PWR2`). It has no CLI. Your job: use your AI tool to wrap it in a small command-line interface.

## How to use this folder

```bash
# After your agent has built the CLI
python 03-generate-cli/cli.py --help

# Try a couple of commands
python 03-generate-cli/cli.py <subcommand> ...
```

Files in this folder:
- `market_data.py` — the library to wrap
- `README.md` — this file
- (Your agent will add `cli.py` or similar)

## What to do

1. Read `market_data.py`. Understand what each function does.
2. **Decide the scope yourself before talking to the agent.** Which functions deserve a CLI command? Which don't? What flags should each command take? What's out of scope? Write it down.
3. Ask your AI tool to build the CLI. Pin the scope: tell it what's in, what's out, what library to use (`argparse`, `click`, `typer` — pick one and stick with it).
4. Run it: `python 03-generate-cli/cli.py --help`.
5. Try a couple of commands. See whether what came out matches what you asked for.

## Done means

1. `python 03-generate-cli/cli.py --help` works.
2. At least two subcommands run successfully against a known symbol.
3. The output format matches what you asked for, not what the agent picked.
4. The CLI does what you scoped it to do, and nothing more.
5. You can answer the reflective questions below.

Touch only `03-generate-cli/`. Don't modify `market_data.py` unless you explicitly ask for it.

## Reflective questions

- **Did the agent stay inside the scope you set, or did it add features you didn't ask for?**
- **If the agent added something extra, was it worth it, or was it noise?**
- **Could you describe the CLI's behavior in one paragraph without re-reading the code?**

The CLI doesn't have to be polished. It has to do what you scoped it to do, and nothing more.

## What to notice

- Underspecifying scope means the agent fills the gaps with its own taste. Sometimes useful, sometimes not.
- The CLI output format (JSON? table? plain text?) is a place agents reliably overshoot. Did you specify it, or did you accept whatever they picked?
- Agents reliably add `--help`, `--version`, `--verbose` flags whether you asked or not. Are those a feature or scope creep here?
- If the agent used `AskUserQuestion` (or equivalent) about which library to use, the output format, or which functions to expose — that's the tool working as intended. If it didn't ask, you scoped well; if you didn't scope and it didn't ask, that's the failure mode.

## Hint

A two-sentence scope ("wrap `fetch_quotes` and `summarize_quotes` as subcommands using argparse, JSON output only, no other flags") will get you a different result than "build a CLI." The skill is the constraint, again.
