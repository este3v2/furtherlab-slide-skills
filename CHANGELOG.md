# Changelog

## 0.3.0 (2026-12-07)

- Added a sixth title test, Content, that fails titles naming a category without the finding
- Added a group size limit and an opening-facts check to `slide-flow`
- The Situation may now state only facts the audience already accepts
- `slide-ghost` offers to resume when a `deck/` folder already exists

## 0.2.1 (2026-12-07)

- Rewrote the README note on sources and the bad news step, so it claims only what we could support
- Removed the Credits section

## 0.2.0 (2026-12-07)

- Added a Question step to the storyline (Situation, Complication, Question, Resolution)
- Added a good news or bad news question that changes the opening slide
- Added a number check to `slide-ghost` and `slide-stress`
- Added one tag vocabulary that carries through every step: `(to test)`, `[assumed]`, `[UNVERIFIED]`
- Added "go" mode, which accepts every default and skips every question
- Added a save check and a fallback if a save fails
- Added a shared header line and the appendix questions, carried through every file
- Added a "Needed from you" list and an `[UNVERIFIED]` recap at the end of `slide-bullets`
- Added a "How these skills are built" section to the README
- Tested in three fresh Claude Code sessions on fictional drafts

## 0.1.0 (2026-12-07)

- First release with `slide-ghost`, `slide-stress`, `slide-flow` and `slide-bullets`
- README, install script, MIT licence and one worked example
