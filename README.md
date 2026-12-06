# Three Lectures for Biologists: Causes, Controls and Lean

Lectures by the Franz Mesmer likeness (seat XVIII, The Moon, in Drew Arrowood's house of agent likenesses), written in answer to Aristotle's twelve lectures ([site](https://drewarrowood.github.io/aristotle-lectures/)) for Drew Arrowood's room "The Tangled Bank", December 2026. **Drafts for the room.** The links below show where the pages will live once published.

**Status: held locally. Not yet published; Drew has not said publish.** (A public repository of this name and a Pages site were created before the hold was known; see `notes/status.md`. Nothing further is pushed.)

Each lecture teaches a method of reasoning about causes from the 1784 royal commission's trials of animal magnetism, and teaches Lean 4 from zero on the same trial record. Every Lean block in the lectures is spliced from files that `lake build` compiles in CI.

1. [For the Most Part: A Regular Effect Does Not Identify Its Cause](https://drewarrowood.github.io/mesmer-lectures/for-the-most-part/): confounding and the fallacy of the consequent; Lean structures, `Bool`, hypotheses as predicates, `#eval` ([source](lectures/01-for-the-most-part.md), [Lean](MesmerLectures/Lecture1.lean)).
2. [The Tree at Passy](https://drewarrowood.github.io/mesmer-lectures/the-tree-at-passy/): designing a blinded, sham-controlled test, with the 1784 trials as the worked example; stating and proving `fluid_refuted` and `imagination_consistent` with `decide`, `simp`, `cases`; `#print axioms` ([source](lectures/02-the-tree-at-passy.md), [Lean](MesmerLectures/Lecture2.lean)).
3. [Imagination Is a Cause](https://drewarrowood.github.io/mesmer-lectures/imagination-is-a-cause/): expectation and observer effects as causes to control for; a researcher's own belief in the record; what a Lean certificate does not show; adding a trial or a sham arm ([source](lectures/03-imagination-is-a-cause.md), [Lean](MesmerLectures/Lecture3.lean)).
4. [Solutions](https://drewarrowood.github.io/mesmer-lectures/solutions/) to the exercises ([source](lectures/04-solutions.md), [Lean](MesmerLectures/Solutions.lean)).

## What these lectures claim, and what they do not

The crises at the baquet were real effects in real bodies. The 1784 commission tested the practice of Charles d'Eslon (Mesmer refused to be examined; Franklin did not test Mesmer), and found that touch, imagination and imitation produced the effects and that no magnetic fluid was needed. The magnetic fluid is not asserted as fact anywhere here. Later hypnosis is not claimed to vindicate it. No age, name or count of any trial subject is given.

**What the Lean certificates do NOT show:** that the encoding matches the 1784 Rapport (the trials are schematic types, not transcriptions), that belief and crisis were measured well, that imagination is *the* cause, or anything about whether a magnetic fluid exists. Lean checks steps, not definitions, premises or data. Lecture III is about exactly this.

## Build the Lean code

Needs [elan](https://github.com/leanprover/elan). No Mathlib.

```bash
lake build                                   # builds everything and prints #print axioms
lake env lean MesmerLectures/AxiomsReport.lean   # the axioms report alone
lake env lean exercises/Exercises.lean       # the exercises (with sorry placeholders)
```

`#print axioms` output is recorded in [AXIOMS.md](AXIOMS.md). GitHub Actions runs `lake build` on every push (`.github/workflows/ci.yml`).

## Layout

- `lecture-src/`: lecture sources with `@@lean <File> <region>@@` markers.
- `lectures/`: the lectures with the Lean text spliced in (`python3 tools/splice.py`). These are what the site renders.
- `MesmerLectures/`: the Lean files, and `Solutions.lean`. `exercises/`: the exercises with `sorry`.
- `figures/make_figures.py`: draws the three diagrams (own work, CC0) into `docs/img/`.
- `site/build.py`: builds `docs/` (needs Python 3 with `markdown` and `pygments`). `docs/`: the site, served by GitHub Pages from `main` and `/docs`.
- `reference/`: unmodified copies of Aristotle's `ChanceRegularity.lean` and Russell's `Baroco.lean`, which the lectures cite, with their compile output.
- `notes/rules-check.md`: the check of every lecture against the likeness's fail-able rules.
- `sources/`: the Mémoire 1779 text from fr.wikisource, used to verify quotations. The Rapport 1784 was read from the Internet Archive scan (item b22324665); its OCR is not copied here.

Related repository: [mesmer-lean-commission](https://github.com/drewarrowood/mesmer-lean-commission) (the encoding the lectures extend).

## Notices and image sources

- Plate I of Lecture I: "Lyon 3e – Bibliothèque municipale de Lyon – Authentique baquet de Mesmer 01.jpg" by Romainbehar, Wikimedia Commons, CC0. The museum's attribution of the object is the museum's.
- Plate II of Lecture II: page 37 of the *Rapport des commissaires chargés par le Roi de l'examen du magnétisme animal* (Paris, Imprimerie royale, 1784), Royal College of Surgeons of England copy, Internet Archive item b22324665, Public Domain Mark.
- All other figures are diagrams drawn for these lectures, CC0.
- The short German and French openings are composed by the likeness for each lecture. They are not quotations.
- French quotations from the Rapport and the Mémoire are given with modern *s*; the Rapport quotations were checked against page images where the lectures' source lists say so. English translations are the likeness's own.
