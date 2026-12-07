---
name: slide-stress
description: Stress-test every slide title against six tests and rewrite the weak ones. Use when someone wants action titles checked, weak presentation titles rewritten, or a ghost deck sharpened. Step 2 of 4 in the slide skills.
---

# slide-stress (step 2 of 4)

Input `deck/ghost-deck.md` (or titles pasted in chat). Output `deck/stress-test.md`.

## How every step talks to you

1. Read what you already have. Ask only for what is missing.
2. One question at a time, always with a default the user can accept by saying "ok".
3. Before writing any file, show the result and ask one checkpoint question.
4. Finish by naming the next command.
5. No file access? Print the result in the chat instead.
6. After every save, check the file exists. If the save failed, use your file-writing tool instead of the shell, or print the file in the chat, and say so.
7. If the user says "go", accept every default, skip every question and checkpoint, and show only the final result.
8. Tags carry through every step. `(to test)` is a claim waiting for evidence. `[assumed]` is something added that the draft never said. `[UNVERIFIED]` is a number with no source.

## The six tests

| Test | Question | Fail example |
|---|---|---|
| Conclusion | Does it state a finding, not a subject? | Churn analysis |
| Specific | Does it make a concrete claim? | Partner performance |
| Standalone | Does it make sense out of context? | Cost reduction |
| Audience | Does it matter to this audience? | Sales update |
| Decision link | Does it move them toward Need, Want, Belief or the decision? | Our company at a glance |
| Content | Does it say the actual finding, not just a category? | We have three problems |

## Steps

1. Read `deck/ghost-deck.md`. If missing, ask the user to paste their titles, or to run /slide-ghost first.
2. Mark each title PASS, or REWRITE with the failed test and a new title. Rewrite only when a test fails, and change as little as possible. If a rewrite adds a claim the draft never made, tag it `[assumed]`.
3. **Number check.** Look for sums that do not add up, percentages of small samples, mixed units and figures that do not fit the context. List each one.
4. Read the titles in order, top to bottom. Do they tell the whole story alone? Say so in one line.
5. Show the results, then ask: "Happy with the rewrites? Name any slide to change."
6. Save to `deck/stress-test.md`. Keep each original in a comment `<!-- Original: ... -->`. Do not change the number of slides.
7. Keep the header line and the appendix questions from the ghost deck in the saved file.
8. Say: "Saved. Next, run /slide-flow."
