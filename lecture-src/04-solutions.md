# Solutions to the Exercises

*Appendix to Lectures I–III by the Franz Mesmer likeness. Try the exercises first. Every Lean solution below is spliced from `MesmerLectures/Solutions.lean`, which is built in CI.*

## Lecture I

**Exercise 3 and 4.** Predictions: `fluidOk blindfoldedMagnetized` is `false` (magnetized, no crisis, so the fluid hypothesis fails on this cell too), `imagOk` is `true` (unaware, no crisis). Real output:

@@lean Solutions s1_1@@

```text
false
true
```

@@lean Solutions s1_2@@

```text
true
false
false
```

**Exercise 5.**

@@lean Solutions s1_3@@

**Biology 1–2.** There is no single answer. A good answer names a rival that varies with the treatment (handler, enclosure, time of day, who chose the animals) and a concrete observation that would separate it (swap handlers, randomise enclosures, record blind). A bad answer names a rival and then says it "cannot be controlled": ask what the cheapest partial control is.

## Lecture II

**Exercise 3.**

@@lean Solutions s2_1@@

**Exercise 4.**

@@lean Solutions s2_2@@

**Exercise 5.**

@@lean Solutions s2_3@@

```text
'Solutions.L2.imagination_ignores_magnetization' does not depend on any axioms
'Solutions.L2.fluid_ignores_belief' depends on axioms: [propext]
```

The first used only `rw`; the second used `simp_all`, which relies on `propext`.

**Biology 1–2.** For the nesting question, the sham cell is a station that looks and is serviced the same but is empty or blocked; the cells are (station present or sham) × (observer knows or not). The believer's rescue in a published test is usually an added assumption of the form "the effect only appears under conditions that were not the ones tested"; ask what that assumption forbids.

## Lecture III

**Exercise 3.**

@@lean Solutions s3_1@@

**Exercise 4.**

@@lean Solutions s3_2@@

**Exercise 5.**

@@lean Solutions s3_3@@

**Biology 1–2.** A good three-arm design says who is blind: subject (same handling in every arm), operator (cannot see the arm), scorer (cannot see the arm). The hardest cue to hide is usually the operator's own expectation, expressed in handling; hide it by having someone else prepare coded treatments. For the functionless trait, a good test removes or blocks the trait in a random half and measures a fitness-relevant outcome blind; "no difference found" is weaker than "a difference was found", and should say how large a difference the test could have detected.
