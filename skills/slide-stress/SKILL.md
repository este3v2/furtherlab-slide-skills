---
name: slide-stress
description: Stress-test every slide title against five tests and rewrite the weak ones. Use when someone wants action titles checked, weak presentation titles rewritten, or a ghost deck sharpened. Step 2 of 4 in the slide skills.
---

# slide-stress (step 2 of 4)

Input `deck/ghost-deck.md` (or titles pasted in chat). Output `deck/stress-test.md`.

## How every step talks to you

1. Read what you already have. Ask only for what is missing.
2. One question at a time, always with a default the user can accept by saying "ok".
3. Before writing any file, show the result and ask one checkpoint question.
4. Finish by naming the next command.
5. No file access? Print the result in the chat instead.

## The five tests

| Test | Question | Fail example |
|---|---|---|
| Conclusion | Does it state a finding, not a subject? | Churn analysis |
| Specific | Does it make a concrete claim? | Partner performance |
| Standalone | Does it make sense out of context? | Cost reduction |
| Audience | Does it matter to this audience? | Sales update |
| Decision link | Does it move them toward Need, Want, Belief or the decision? | Our company at a glance |

## Steps

1. Read `deck/ghost-deck.md`. If missing, ask the user to paste their titles, or to run /slide-ghost first.
2. Mark each title PASS, or REWRITE with the failed test and a new title. If a title is borderline, rewrite it.
3. Read the titles in order, top to bottom. Do they tell the whole story alone? Say so in one line.
4. Show the results, then ask: "Happy with the rewrites? Name any slide to change."
5. Save to `deck/stress-test.md`. Keep each original in a comment `<!-- Original: ... -->`. Do not change the number of slides.
6. Say: "Saved. Next, run /slide-flow."
