---
name: slide-ghost
description: Turn any rough idea, notes, transcript or draft into a ghost deck, a numbered list of action titles that tell one story and end in a decision. Use when someone wants a deck outline, a storyline, slide titles from notes, or to start a presentation from a draft idea. Step 1 of 4 in the slide skills.
argument-hint: "[path to draft or paste your idea]"
---

# slide-ghost (step 1 of 4)

Takes any draft (a paragraph, bullet dump, transcript, doc path) and returns a ghost deck. Titles and one-line rationales only. No bullets yet.

## How every step talks to you

1. Read what you already have. Ask only for what is missing.
2. One question at a time, always with a default the user can accept by saying "ok".
3. Before writing any file, show the result and ask one checkpoint question.
4. Finish by naming the next command.
5. No file access? Print the result in the chat instead.

## Why decks fail, and the rule here

People act only when three things are true. **Need** (something is broken and ignoring it costs something), **Want** (the outcome helps them), **Belief** (this choice will get them there). A deck that only informs can be read, agreed with and ignored. Build for the decision.

## Steps

1. **Get the draft.** If none was given, ask: "Paste your idea or give me a file path. Rough is fine."
2. **Ask only what is missing, in this order**
   - "Who will see this?" (default: a senior decision maker in your organisation)
   - "What decision do you want from them?" (default: approval to go ahead). If there is no decision, say it is an update and keep the deck short.
   - "Roughly how many slides?" (default: 8)
3. **Write the spine in three lines**
   - **S** Situation. The problem plus the cost of leaving it. Never background the audience already knows.
   - **C** Complications. What stands between them and the outcome. Name segments, numbers, constraints.
   - **R** Resolution. How the idea resolves each complication named in C.
4. **Draft the deck**
   - Slide 1 is the executive summary, one sentence that ends with the decision asked.
   - Slides 2 onward follow S, C, R. One claim per slide. Same-level slides must not overlap and must cover the argument.
   - Last slide is the **Decision slide**. Option A is your idea with its cost. Option B is doing nothing, framed as a real choice with its cost.
   - Appendix. List 3 to 5 tough questions this audience will ask (questions only).
   - Every title is a conclusion, not a topic. "SMB churn doubled in Q4", not "Churn analysis".
5. **Decision test, before showing anything.** Answer in one line each from the deck alone. What is the Need? The Want? Why would they Believe it? What are we asking them to decide? If an answer is missing, fix the deck first.
6. **Show it** in this format, then ask: "Keep, change or cut any slide? Say the numbers."

```
## Ghost deck | Audience: [x] | Decision: [x] | [N] slides
1. [Title]  Why: [one sentence]
2. ...
Appendix questions: ...
```

7. **Save** to `deck/ghost-deck.md` with `<!-- Updated: YYYY-MM-DD -->` on top. Create `deck/` if needed.
8. **Say:** "Saved. Next, run /slide-stress."
