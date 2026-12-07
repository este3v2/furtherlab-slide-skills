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
6. After every save, check the file exists. If the save failed, use your file-writing tool instead of the shell, or print the file in the chat, and say so.
7. If the user says "go", accept every default, skip every question and checkpoint, and show only the final result.
8. Tags carry through every step. `(to test)` is a claim waiting for evidence. `[assumed]` is something added that the draft never said. `[UNVERIFIED]` is a number with no source.

## Why decks fail, and the rule here

People act only when three things are true. **Need** (something is broken and ignoring it costs something), **Want** (the outcome helps them), **Belief** (this choice will get them there). A deck that only informs can be read, agreed with and ignored. Build for the decision.

## Steps

1. **Resume or start.** If a `deck/` folder already exists, say which files are in it and offer to continue at the next missing step. Otherwise get the draft. Tip for first-timers, say "go" at any point to accept every default. If no draft was given, ask: "Paste your idea or give me a file path. Rough is fine."
2. **Read the draft first.** If it already states the audience, decision or size, say "Found in your draft: X. Right?" instead of asking. Then ask only what is missing, in this order
   - "Who will see this?" (default: a senior decision maker in your organisation)
   - "What decision do you want from them?" (default: approval to go ahead). If there is no decision, say it is an update and keep the deck short.
   - "Roughly how many slides?" (default: 8)
   - "Is this good news or bad news for them?" (default: good). For bad news, slide 1 states what happened and what you are doing about it before the ask.
3. **Write the spine in four lines**
   - **S** Situation. The problem plus the cost of leaving it. State only facts the audience already accepts, and put anything new in C. Never background they already know.
   - **C** Complications. What stands between them and the outcome. Name segments, numbers, constraints.
   - **Q** Question. The one question that S and C raise in the audience's mind.
   - **R** Resolution. The answer to Q. It resolves each complication named in C.
   Treat the whole deck as a hypothesis. Mark claims the evidence must still confirm with `(to test)`.
4. **Draft the deck**
   - The slide count is a target. Later steps may add or cut up to two slides.
   - Slide 1 is the executive summary, one sentence that ends with the decision asked.
   - Slides 2 onward follow S, C, R. One claim per slide. Same-level slides must not overlap and must cover the argument.
   - Last slide is the **Decision slide**. Option A is your idea with its cost. Option B is doing nothing, framed as a real choice with its cost.
   - Appendix. List 3 to 5 tough questions this audience will ask (questions only).
   - Every title is a conclusion, not a topic. "SMB churn doubled in Q4", not "Churn analysis".
5. **Number check.** Flag any figure that does not fit its context, for example 15% of 10 clients is not a whole number. Ask the user how to treat it.
6. **Decision test, before showing anything.** Answer in one line each from the deck alone. What is the Need? The Want? Why would they Believe it? What are we asking them to decide? If an answer is missing, fix the deck first.
7. **Show it** in this format. The header line is the shared state, and the later skills read it instead of asking again. Then ask: "Keep, change or cut any slide? Say the numbers."

```
## Ghost deck | Audience: [x] | Decision: [x] | News: [good or bad] | [N] slides
1. [Title]  Why: [one sentence]
2. ...
Appendix questions: ...
```

8. **Save** to `deck/ghost-deck.md` with `<!-- Updated: YYYY-MM-DD -->` on top. Create `deck/` if needed.
9. **Say:** "Saved. Next, run /slide-stress."
