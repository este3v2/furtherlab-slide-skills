---
name: slide-bullets
description: Write 2 to 4 proof bullets under each slide title, tag every number with its source, and answer the tough questions. Use when someone wants slide content, supporting evidence for titles, or bullets that prove the headline. Step 4 of 4 in the slide skills.
---

# slide-bullets (step 4 of 4)

Input `deck/flow-check.md`. If missing, fall back to `deck/stress-test.md`, then `deck/ghost-deck.md`, and say which one you used. Output `deck/bullets-check.md`.

## How every step talks to you

1. Read what you already have. Ask only for what is missing.
2. One question at a time, always with a default the user can accept by saying "ok".
3. Before writing any file, show the result and ask one checkpoint question.
4. Finish by naming the next command.
5. No file access? Print the result in the chat instead.
6. After every save, check the file exists. If the save failed, use your file-writing tool instead of the shell, or print the file in the chat, and say so.
7. If the user says "go", accept every default, skip every question and checkpoint, and show only the final result.
8. Tags carry through every step. `(to test)` is a claim waiting for evidence. `[assumed]` is something added that the draft never said. `[UNVERIFIED]` is a number with no source.

## The rule

Every bullet must prove its slide's title. Test each one. Keep it if it is evidence. Cut it if it is background or a different point. Move it if it belongs on another slide.

## Steps

1. Read the input. If none exists, ask to run /slide-ghost first.
2. Ask once: "Do you have data, notes or sources I should use?" (default: use only what is in the draft). Never invent figures.
3. Write bullets per slide
   - 3 by default, up to 4 if the slide needs it, 2 strong beat 3 weak
   - One line each, parallel in form, no sub-bullets
   - Recommendation title gets reasons. Finding title gets evidence. Problem title gets symptoms
   - Every number carries `[source: name, date]`. Use `undated` if the source has no date. A number from the user's own draft is `[source: your draft, undated]`, and an estimate stays `[UNVERIFIED]` until something backs it. If unsourced, mark `[UNVERIFIED]`
   - Decision slide. Option A shows cost, outcome and risk. Option B shows the real cost of doing nothing
   - Appendix. One-line answer per tough question, plus what you would check if you do not know
   - Divider or transition slides get `[Visual, no bullets]`
4. **Final check.** Every number appears in the draft or is tagged. Option B on the Decision slide names a cost. Every placeholder slide is listed in "Needed from you".
5. Show the deck, then ask: "Add, cut or rephrase anything? Use slide numbers. Also tell me which [UNVERIFIED] numbers you can source."
6. End the file with a **Needed from you** list. Name each missing fact, such as a figure or a source, that would close an `[UNVERIFIED]` tag or a gap in Want or Belief.
7. Save to `deck/bullets-check.md` with `<!-- Updated: YYYY-MM-DD -->`.
8. Say: "Done. Take deck/bullets-check.md into PowerPoint, Google Slides, Keynote or Canva, or ask your AI to build the slides from it." Then list every `[UNVERIFIED]` item in one short recap so the missing facts are the first thing the user sees.
