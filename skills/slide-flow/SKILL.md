---
name: slide-flow
description: Check that slide titles read as one story from problem to decision, find gaps, orphans and missing resolutions, and fix the order. Use when someone wants to audit the logic of a deck or test whether a storyline holds together. Step 3 of 4 in the slide skills.
---

# slide-flow (step 3 of 4)

Input `deck/stress-test.md` (fallback `deck/ghost-deck.md`). Output `deck/flow-check.md`.

## How every step talks to you

1. Read what you already have. Ask only for what is missing.
2. One question at a time, always with a default the user can accept by saying "ok".
3. Before writing any file, show the result and ask one checkpoint question.
4. Finish by naming the next command.
5. No file access? Print the result in the chat instead.

## Checks

| Check | Passes when |
|---|---|
| Read alone | The titles top to bottom give the full argument |
| Order | Problem and cost first, then complications, then resolutions. No background opener |
| Match | Every complication has a resolution, and nothing resolves a problem never named |
| Need, Want, Belief | Each is carried by at least one slide |
| One claim | No title joins two ideas with "and" |
| No orphans | Every slide earns its place. Mark cut candidates |
| Decision slide | Ends with Option A vs Option B, do nothing with its cost |

## Steps

1. Read the input. If missing, ask to run /slide-ghost first.
2. Run every check. List each failure with slide numbers.
3. Propose fixes (reorder, merge, split, cut, add) and show the new order.
4. Ask: "Use this order? Say yes, or tell me what to change."
5. Save titles only, in final order, to `deck/flow-check.md` with `<!-- Updated: YYYY-MM-DD -->`.
6. Say: "Saved. Next, run /slide-bullets."
