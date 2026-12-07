# Slide skills by Furtherlab

**Turn any rough idea into a deck that people act on. Four free skills for Claude Code.**

Most decks inform. Then the audience nods and does nothing. These skills build the deck around the decision you want, so a busy reader can say yes.

Made by [Furtherlab](https://cal.com/esteban-pinto-y6wpix/30min), practical AI for small teams.

## Who it is for

- Anyone with an idea in their head, a messy note or a half-written doc and a meeting to win
- Founders, managers, consultants and analysts who present to people that decide
- No design skill needed. No slide software needed until the last step

## What is inside

| Skill | What it does | You get |
|---|---|---|
| `/slide-ghost` | Reads your draft and writes the deck outline. Every title is a conclusion. The deck ends on a clear decision | `deck/ghost-deck.md` |
| `/slide-stress` | Tests each title five ways and rewrites the weak ones | `deck/stress-test.md` |
| `/slide-flow` | Reads the titles in order, finds gaps and slides that do not belong, fixes the order | `deck/flow-check.md` |
| `/slide-bullets` | Writes the proof under each title, tags every number with its source and prepares the tough questions | `deck/bullets-check.md` |

```
your idea -> /slide-ghost -> /slide-stress -> /slide-flow -> /slide-bullets -> your slide tool
              outline         sharper titles   one story      proof + sources     PowerPoint, Slides,
                                                                                   Keynote, Canva
```

## How it works

You do not fill in a form. Each skill reads what you already have and asks only what is missing, one question at a time, with a default you can accept by saying "ok". Before it saves anything, it shows you the result and asks one question. You stay in control of every step.

## Quick start

1. Install the skills

```bash
git clone https://github.com/este3v2/furtherlab-slide-skills.git
cd furtherlab-slide-skills && ./install.sh
```

2. Open Claude Code in any folder and type `/slide-ghost`, then paste your idea
3. Answer the short questions. Run the next command when each step tells you to

The skills save to a `deck/` folder in your project. If your tool has no file access, they print the result in the chat.

## The idea behind it

People act when three things are true.

| | What the audience needs to feel |
|---|---|
| **Need** | Something is broken and leaving it costs something |
| **Want** | The outcome helps them |
| **Belief** | This choice will get them there |

The deck follows a simple story. **Situation** is the problem and its cost. **Complication** is what stands in the way. **Resolution** answers each complication. The last slide offers two real options, your idea or doing nothing, so you move the business forward whichever they pick.

## What the skills enforce

- Every title says a conclusion, never a topic
- Reading only the titles gives the whole argument
- Every complication has an answer, and no slide is an orphan
- One claim per slide
- Every number carries a source, or is marked `[UNVERIFIED]`. The skills never invent figures
- The deck ends on a decision with the cost of doing nothing
- Three to five tough questions are prepared in an appendix

## See it work

[examples/msp-ai-pilot](examples/msp-ai-pilot) shows a rough paragraph turned into an 8-slide deck. The company and figures are made up for the example.

| Before | After |
|---|---|
| Opens with company background | Opens with the problem and what it costs |
| Ends with "next steps" | Ends with Option A vs Option B |
| Numbers with no source | Numbers sourced or flagged |

## Honest limits

- It builds the storyline and the words. It does not design slides or draw charts
- It checks logic, not facts. Check every `[UNVERIFIED]` number before you present
- Built and used in Claude Code. The files are plain Markdown, so other tools that read `SKILL.md` files may work, but that is untested
- The story method comes from consulting practice. This project is not affiliated with any consulting firm

## Credits

The decision idea (Need, Want, Belief) and the Situation, Complication, Resolution story are adapted from [Josh Brindley's video](https://youtu.be/JUrgXgN7Oso) and from the Pyramid Principle by Barbara Minto. Any mistakes are ours.

## About Furtherlab

Furtherlab helps small teams choose one valuable improvement, test it and make it part of everyday work, with a person approving what goes out. If you want help with your own AI workflows, [book a free 30-minute fit call](https://cal.com/esteban-pinto-y6wpix/30min).

## Licence

MIT. Free to use, copy and change.
