# Spec: [your task title]

Fill this in **before** you open the agent. Ten minutes here saves twenty minutes of back-and-forth.

## Done means

One sentence. If you can't write it in one sentence, the task isn't scoped yet.

> Example: "A CLI command `report --month 2026-04` writes a CSV to `out/` with one row per active customer and these columns: id, name, total_spent."

## Out of scope

What the agent must NOT touch or change. Be specific.

- File or directory:
- Behavior or feature:
- Anything that requires (creds, network, prod):

## Context the agent needs

What the agent can't infer from the code alone.

- Conventions:
- Existing patterns to mimic:
- Tacit knowledge (the thing you'd tell a new colleague on day one):
- External docs or links:

## Constraints

What the agent might violate without knowing.

- Performance budget:
- Dependencies allowed / not allowed:
- Compatibility (Python version, OS, framework):
- Output format:

## Verification

How will you know it's done? List the checks.

- [ ] `./validate.sh 99-open-station` passes
- [ ] Manual check: ...
- [ ] Edge case: ...

## Open questions for the agent

Things you want the agent to ask back about, not silently decide.

-
-
