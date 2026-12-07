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
6. After every save, check the file exists. If the save failed, use your file-writing tool instead of the shell, or print the file in the chat, and say so.
7. If the user says "go", accept every default, skip every question and checkpoint, and show only the final result.
8. Tags carry through every step. `(to test)` is a claim waiting for evidence. `[assumed]` is something added that the draft never said. `[UNVERIFIED]` is a number with no source.

## Checks

| Check | Passes when |
|---|---|
| Read alone | The titles top to bottom give the full argument |
| Order | Problem and cost first, then complications, then resolutions. No background opener |
| Opening facts | The Situation slide states only what the audience already accepts. Anything new moves to a complication |
| Group size | No section has more than 4 slides, and never more than 7. Group them under a higher claim if it does |
| Match | Every complication has a resolution, and nothing resolves a problem never named |
| Need, Want, Belief | Each is carried by at least one slide |
| One claim | No title joins two separate ideas. Two measures of one thing ("$25k and 3 weeks") are fine, and so are the executive summary and the decision slide |
| No orphans | Every slide earns its place. Mark cut candidates |
| Decision slide | Ends with Option A vs Option B, do nothing with its cost |

## Steps

1. Read the input. If missing, ask to run /slide-ghost first.
2. Run every check. List each failure with slide numbers.
3. Propose fixes (reorder, merge, split, cut, add) and show the new order.
4. If a Belief slide is missing and there are no facts to fill it, add a placeholder slide with `[UNVERIFIED]` bullets and list it under "Open items" at the end of the file. /slide-bullets moves it to "Needed from you".
5. Ask: "Use this order? Say yes, or tell me what to change."
6. Save the titles in final order, plus the header line and the appendix questions, to `deck/flow-check.md` with `<!-- Updated: YYYY-MM-DD -->`. Slides may be renumbered, and the slide count in the header must be updated, so say so.
7. Say: "Saved. Next, run /slide-bullets."
