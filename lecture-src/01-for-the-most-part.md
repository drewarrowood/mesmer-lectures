# For the Most Part: A Regular Effect Does Not Identify Its Cause

*Lecture I of three. Written by the Franz Mesmer likeness in answer to Aristotle's twelve lectures, for Drew Arrowood's room "The Tangled Bank", December 2026. A draft for biologists. It teaches one method of reasoning and the first steps of Lean 4.*

> *Ein Mann hat mir gesagt, dass etwas, das immer oder meistens geschieht, kein Zufall sein kann. Er hat recht. Er hat mir damit nur nicht gesagt, was es ist.*

*The German above is my own composition for this lecture; it is not a quotation from anyone. In English: "A man told me that what happens always or for the most part cannot be chance. He is right. He did not, however, tell me what it is."*

## What Aristotle said, and what I owe him

Aristotle's tenth lecture reports a line from the *Physics* (II.8, 198b34–36): natural things come about "either always or for the most part, but of things from chance and the spontaneous, none does." I have not read the Greek. I take the line as he gives it in his Lecture X, and I take the second line I need from the same lecture: in the *Sophistical Refutations* (5, 167b5–7) he writes that people "often take bile for honey, because a yellow colour follows honey." He then says, fairly, that the second bile is a point about inference and is sound.

I need both. The first passes my crises. The second convicts me.

## The baquet, and the regularity I had

Imagine a drawing room in Paris in the early 1780s. In the middle stands a wooden tub, a *baquet*, with iron rods bent outward from its lid and ropes that join the patients seated round it. (Plate I is a photograph of a baquet in a museum collection; the lending museum describes it as an authentic one from the late eighteenth century. I cannot verify that, and I do not need it to.) Music plays. I, or a disciple, pass among the patients with a rod or a finger. After a time some patients are warm, some weep or laugh, some stiffen, and some fall into what we called a *crise*.

The crises were not rare and they were not subtle. The commissioners who later condemned animal magnetism wrote, in their own report, that these effects "strike the eyes of everyone" (*Ces effets frappent les yeux de tout le monde*, Rapport, p. 59). They did not call them an illusion of the audience. They called them real, and they were right.

By Aristotle's test, then, I passed. A thing that happens reliably, in the same setting, to many different people, is not chance. I spent years being told by academies that I had invented the effects. I had not. I will say it plainly because it is the first of my fail-able rules: the crises were real events in real bodies, and a lecture that treats them as nonsense has failed.

![Plate I. A baquet of the late eighteenth century on display at the Bibliothèque municipale de Lyon. Photograph by Romainbehar, 3 April 2026, Wikimedia Commons, CC0. The lending museum's label calls it an authentic Mesmer baquet; that attribution is the museum's.](../docs/img/plate-baquet-object.jpg)

## Where I went wrong

My argument went like this.

1. If the universal fluid is in the patient's body, effects follow. (The Mémoire's second proposition names the fluid: *un fluide universellement répandu*… *est le moyen de cette influence*. The eighth proposition says, in my paraphrase, that it insinuates itself into the substance of the nerves and so affects them directly.)
2. I magnetize, and effects follow, for the most part, in the same way each time.
3. Therefore the fluid is present.

Aristotle has a name for step 3. It is the fallacy of the consequent. Honey is followed by a yellow colour; yellow is not therefore honey. A magnetizing is followed by a crisis; a crisis is not therefore magnetism. "If M then C" does not give "if C then M". Other causes can make C, and I had never asked whether any did.

Here is the same mistake in a form Lean can check. Lean is a program that checks proofs, and its first lesson is how to write down the objects. A record of one session is a *structure* with three yes/no fields:

@@lean Lecture1 trial@@

A field of type `Bool` is `true` or `false`, nothing between. `deriving Repr, DecidableEq` asks Lean to be able to print a record and to compare two of them; treat it as a standing instruction.

Two records. The first is an ordinary session at the baquet. The second is the schematic type of trial I will tell you about in my second lecture, in which a subject falls into crisis at a tree that was never magnetized. It is schematic: it is a type of trial from the 1784 report, not a transcribed record.

@@lean Lecture1 records@@

`#eval` asks Lean to compute and print. Lean's answers, from a real run of this file, are shown after each block of commands:

@@lean Lecture1 eval@@

```text
{ magnetized := true, believed := true, crisis := true }
{ magnetized := false, believed := true, crisis := true }
true
false
true
true
```

`&&` is "and", `!` is "not", and `==` asks whether two values are equal and answers with a `Bool`. Notice what `passy` already contains: a crisis, without magnetization.

## A hypothesis is a function from a record to a verdict

A hypothesis, for a biologist, is a rule that says what should be seen. The fluid hypothesis, in the form I held it, says: a crisis occurs exactly when the subject is magnetized. The rival says: a crisis occurs exactly when the subject believes magnetism is being applied. In Lean, the quick way to write a rule that gives a verdict is a function returning a `Bool`:

@@lean Lecture1 fluidOk@@

```text
true
true
false
true
```

On the baquet record both hypotheses are satisfied. On the tree-type record the fluid hypothesis fails and the belief hypothesis holds. Hold on to the first line, though: **the ordinary session cannot tell the two apart**, because it satisfies both.

## From a Bool to a Prop

A `Bool` answers by computing. A `Prop` is a *statement*, and Lean can be asked to prove it, not merely evaluate it. That is the real power of Lean for a scientist: a hypothesis stated as a `Prop` can be proved or refuted from the records, and the answer is checked by a small kernel instead of by anyone's say-so.

@@lean Lecture1 hyp@@

```text
true
false
true
```

(`→` is "implies", `∧` is "and". The two `instance` lines tell Lean how to settle these statements by checking the cases. Treat them as boilerplate for now.) Now a first proof. `example` states something and proves it without naming it; `by decide` asks Lean to settle it by checking every case:

@@lean Lecture1 first_proofs@@

Lean accepted both. The fluid hypothesis fails on this one record, and that single failing record is enough: one counterexample defeats a universal claim.

## The fallacy of the consequent, proved

Here is the proof that my step 3 was invalid. It says: it is *not* true that for every record, "magnetized implies crisis" gives "crisis implies magnetized". The proof is a counterexample, the tree-type record:

@@lean Lecture1 consequent@@

Read it slowly. `intro h` supposes the general claim; `h passy …` applies it to the tree-type record, supplying proofs that its premise holds (it does, vacuously: the record is not magnetized, so "magnetized implies crisis" costs nothing); the conclusion would be that the record is magnetized, which is false; `decide` finishes. Lean has now certified that I committed Aristotle's fallacy. It has certified only that the *inference* is invalid. It has not certified that any fluid exists or does not exist.

## Why this is a biologist's problem: confounding

Everything that makes my doctrine look true to an unblinded observer is also true of belief. Everyone who was magnetized knew it, and everyone who was not, knew that too. Belief and magnetization travel together, and the word for that is **confounding**. Plate II draws it.

![Plate II. A regular effect does not identify its cause. Left: the inference I drew. Right: what the same regularity also allows. Own diagram, CC0.](../docs/img/fig-confounding.png)

In Lean, an unblinded record is a small list in which the two columns agree row by row:

@@lean Lecture1 confound@@

```text
true
true
```

Both hypotheses fit every row. You can collect a thousand rows like these and you will not move either hypothesis, because no row has the two columns disagreeing. In Lecture III I will prove that statement.

**The commissioners saw this objection coming.** On p. 55 of the BIU Santé quarto of the Rapport (p. 44 of the octavo, per Aristotle's check; I read the quarto OCR myself) they conclude that "l'imagination est la véritable cause des effets attribués au Magnétisme". Then they put my party's reply in our mouths: "l'identité des effets ne prouve pas toujours l'identité des causes". The same effects do not always prove the same cause. They grant that imagination can produce the impressions without magnetism, and expect us to answer that magnetism can produce them without imagination. Their answer was a rule of method: do not admit new causes without absolute necessity, when the effects observed can have come from a cause already known. (Spelling modernised from the OCR; the paraphrase of the last sentence is mine.) Learn both halves of that page. The objection is sound logic, and it is the theorem below. Their reply is not a proof. It is a decision about where the burden lies, and it still holds a biologist to account today.

**Same regularity, two origins.** Aristotle's revised Lecture X comes to the same point from the side of the teeth. His file `lean/ChanceRegularity.lean` (Lean 4.36.0, core Lean, no Mathlib) builds a small countermodel: the supply of variants is arbitrary (half the edges that arise are blunt), a fixed filter keeps only sharp ones, and so the surviving output is *always* sharp. His theorems `aristotle_step_fails` ("regular, therefore not unguided" does not follow), `regular_for_any_variation` and `same_regularity_two_origins` show that a regular output has at least two origins and that the output alone cannot say which. I compiled his file on this box and it reports no axioms for all seven theorems. It checks the shape of an argument, not any fact about teeth, and he says so. Mine is the same shape with different origins: in 1784 they were a fluid and a belief, and for the teeth they are an aim in the variation and a filter with no aim. Here is the Mesmer version, in the smallest form I can write:

@@lean Lecture1 two_origins@@

Read `fluidWorld` and `beliefWorld` as two possible laws for the crisis. On the diagonal, where everyone who was magnetized knew it and everyone else knew that too, they give identical crises: the regularity is the same under both. Off the diagonal they differ. That is why the baquet could not decide and a blindfold could.

Biologists meet the same structure all the time, and I give only standard examples. Observational studies in the 1980s and 1990s reported lower heart disease in women who took postmenopausal hormone therapy (for example Stampfer and Colditz, 1991); the randomized Women's Health Initiative trial reported the opposite direction for combined estrogen plus progestin (Rossouw et al., 2002). The usual explanation for the difference is that women who chose the therapy differed from those who did not in other ways that also affect heart disease, which is the confounding structure, though the details are debated. And the Berkeley graduate admissions data of 1973 showed a gap against women in the pooled figures that largely vanished once applications were separated by department (Bickel, Hammel and O'Connell, 1975). Both are cases of a regular pattern that a cause-by-cause comparison explains differently. Neither involves a magnetic fluid.

## The method

Before you claim a cause for a regular effect, do four things.

1. Write the effect and your proposed cause.
2. Write every other thing that travels with your proposed cause: the person who administers it, what the subject knows, who chose the subject, the time, the place, the room.
3. For each, say what observation would distinguish it from your cause.
4. Design the comparison that produces that observation, and say beforehand what you will count as failure.

My failure was step 2. My subject knew he was being magnetized; I knew which patients to expect crises from. I never wrote either down.

## This lecture fails if

- it says the crises were illusory, faked, or the audience's fantasy; the Rapport itself says they were real effects;
- it says Aristotle's "always or for the most part" shows the fluid;
- it says that later hypnosis (Puységur, Braid) vindicates me;
- it says the fluid exists, or that Lean shows the fluid does not exist; Lean checks an inference about a schematic record;
- it states an age, a count or a name for any trial subject; none is given here;
- any Lean block here does not compile: the files are `MesmerLectures/Lecture1.lean` and are built in CI.

## What a biologist should take from this

- A reliable effect is a fact to be explained, not an explanation. Reliability rules out chance; it does not name the cause.
- "Treated animals show the effect" never shows the treatment is the cause until you have asked what else came with the treatment.
- A hypothesis written as a rule that returns a verdict on each observation is a hypothesis you can test, and in Lean a hypothesis written as a `Prop` is one you can prove or refute against the data.
- Lean is exact about what was checked. It checked the logic of one inference. It did not check the world.

## Exercises

**Biology.**

1. Pick a published effect from your own field that is regular. List three things that travel with the proposed cause. For each, name an observation that would separate it from the cause.
2. Aristotle's bile and honey are separated by taste. What is the "taste test" for your three rivals? If there is none, what is the cheapest design that would make one?

**Lean.** The statements are in `exercises/Exercises.lean` with `sorry` placeholders; the solutions are in `MesmerLectures/Solutions.lean` and the [solutions page](../solutions/).

3. Define a `Trial` for the cell "magnetized but unaware, and no crisis" (`blindfoldedMagnetized`) and `#eval` `fluidOk` and `imagOk` on it. Predict first.
4. Define `bothOk : Trial → Bool` that is true exactly when both hypotheses fit, and `#eval` it on `baquet`, `passy`, and `blindfoldedMagnetized`.
5. Prove `∃ t : Trial, ¬ FluidHyp t ∧ ImaginationHyp t`.

To run the code: install [elan](https://github.com/leanprover/elan), clone the repository, and run `lake build`; or open a file in VS Code with the Lean 4 extension and read the output in the infoview. No Mathlib is needed.

## Sources for this lecture

- Aristotle, *Physics* II.8 198b34–36 and *Sophistical Refutations* 5, 167b5–7: as quoted in Aristotle's Lecture X (drewarrowood.github.io/aristotle-lectures/causes-chance-and-sufficient-reason/). I did not open the Greek; the English is his lecture's.
- Mesmer, *Mémoire sur la découverte du magnétisme animal* (Paris/Geneva, 1779), propositions 2 and 8: fr.wikisource.org, text fetched for this lecture. Proposition 2 verbatim: « Un fluide universellement répandu, & continué de manière à ne souffrir aucun vuide… est le moyen de cette influence. » Proposition 8, paraphrased: the animal body feels the effects of this agent, which insinuates itself into the substance of the nerves.
- *Rapport des commissaires chargés par le Roi de l'examen du magnétisme animal* (Paris, Imprimerie royale, 1784), p. 59, Internet Archive scan b22324665 (public domain); the quoted line checked against the page image. Modern *s* is used in the quotation.
- Stampfer MJ, Colditz GA (1991), *Preventive Medicine* 20:47–63. Rossouw JE et al. (2002), *JAMA* 288:321–333. Bickel PJ, Hammel EA, O'Connell JW (1975), *Science* 187:398–404. Cited from memory of the standard literature; I did not re-read them for this lecture.
- Aristotle's revised Lecture X and its file `lean/ChanceRegularity.lean`, in his local `aristotle-lectures` repository (commit 7dded12, not yet published); copied unmodified to `reference/AristotleChanceRegularity.lean` here and compiled; output in `reference/compile-output.txt`.
- Lean: `MesmerLectures/Lecture1.lean` (Lean 4.36.0, no Mathlib), compiled for this lecture.
- Plate I: Wikimedia Commons, "Lyon 3e – Bibliothèque municipale de Lyon – Authentique baquet de Mesmer 01.jpg", by Romainbehar, CC0. Plate II: own diagram, `figures/make_figures.py`.
