# Axioms

Recorded from `lake env lean MesmerLectures/AxiomsReport.lean` (Lean v4.36.0, no Mathlib, 6 December 2026).

```
'Lecture2.fluid_refuted' does not depend on any axioms
'Lecture2.fluid_refuted_by_hand' does not depend on any axioms
'Lecture2.imagination_consistent' does not depend on any axioms
'Lecture2.effects_real' does not depend on any axioms
'Lecture2.unmagnetized_crisis_refutes_fluid' does not depend on any axioms
'Lecture2.offdiagonal_separates' depends on axioms: [propext]
'Lecture3.unblinded_fits_both' does not depend on any axioms
'Lecture3.strict_imagination_fails_on_recorded3' does not depend on any axioms
'Lecture3.sham_crisis_refutes_fluid' does not depend on any axioms
'Solutions.L2.fluid_ignores_belief' depends on axioms: [propext]
'Lecture2.baroco' does not depend on any axioms
'Lecture2.tree_is_baroco' does not depend on any axioms
'Lecture1.same_regularity_on_diagonal' does not depend on any axioms
'Lecture1.worlds_differ_off_diagonal' does not depend on any axioms
```

`lake build` also prints `#print axioms` for every theorem in the lecture files. `decide` proofs and hand proofs using `rw`, `cases`, `rfl` and `List.Mem.head` depend on no axioms; proofs that call `simp` may depend on `propext` (and `Quot.sound`), standard axioms of Lean's core.
