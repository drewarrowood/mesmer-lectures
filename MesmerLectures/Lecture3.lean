/-!
# Lecture III — "Imagination Is a Cause"
What the certificate does NOT show, and how to extend the encoding: a sham arm, a
blinded operator, an extra trial. Every "trial" here is schematic or hypothetical.
-/

namespace Lecture3

-- BEGIN defs
structure Trial where
  magnetized : Bool
  believed   : Bool
  crisis     : Bool
  deriving Repr, DecidableEq

def FluidHyp (t : Trial) : Prop :=
  (t.crisis = true → t.magnetized = true) ∧ (t.magnetized = true → t.crisis = true)

def ImaginationHyp (t : Trial) : Prop :=
  t.crisis = t.believed

instance : DecidablePred FluidHyp := fun t => by unfold FluidHyp; infer_instance
instance : DecidablePred ImaginationHyp := fun t => by unfold ImaginationHyp; infer_instance
-- END defs

-- BEGIN confounded
/-- Unblinded records: belief and magnetization travel together. -/
def unblinded : List Trial :=
  [ { magnetized := true,  believed := true,  crisis := true  },
    { magnetized := false, believed := false, crisis := false } ]

/-- Both rival hypotheses fit every unblinded record. The data cannot choose between them.
    Lean certifies that; it does not (and cannot) tell you which one is true. -/
theorem unblinded_fits_both :
    ∀ t ∈ unblinded, FluidHyp t ∧ ImaginationHyp t := by
  decide

/-- More generally: on the diagonal (magnetized = believed), a crisis that follows
    either one satisfies both hypotheses. -/
theorem diagonal_fits_both (m : Bool) :
    FluidHyp { magnetized := m, believed := m, crisis := m } ∧
    ImaginationHyp { magnetized := m, believed := m, crisis := m } := by
  cases m <;> decide
-- END confounded

-- BEGIN garbage
/-- The Passy-type trial, but mis-encoded: the analyst forgot to record that the subject
    believed, and wrote `believed := false`. -/
def miscodedTree : Trial :=
  { magnetized := false, believed := false, crisis := true }

/-- Lean happily proves that the imagination hypothesis fails on the mis-encoded record.
    The proof is valid. The conclusion is about the encoding, not about Passy. -/
theorem miscoded_tree_refutes_imagination : ¬ ImaginationHyp miscodedTree := by
  decide
-- END garbage

-- BEGIN extra_trial
/-- A HYPOTHETICAL extra trial (not from the Rapport): a believer who has no crisis. -/
def believedNoCrisis : Trial :=
  { magnetized := false, believed := true, crisis := false }

/-- The two schematic trial types from Lecture II, plus the hypothetical one. -/
def recorded3 : List Trial :=
  [ { magnetized := false, believed := true,  crisis := true  },
    { magnetized := true,  believed := false, crisis := false },
    believedNoCrisis ]

/-- Adding one trial breaks the strict imagination hypothesis `crisis = believed`:
    belief did not always produce a crisis. A real analysis needs a graded or
    probabilistic hypothesis; this toy one is too strong. -/
theorem strict_imagination_fails_on_recorded3 :
    ¬ (∀ t ∈ recorded3, ImaginationHyp t) := by
  decide

/-- The weaker, honest claim: no recorded trial has a crisis without belief. -/
def NoCrisisWithoutBelief (t : Trial) : Prop := t.crisis = true → t.believed = true

instance : DecidablePred NoCrisisWithoutBelief := fun t => by
  unfold NoCrisisWithoutBelief; infer_instance

theorem weak_imagination_holds : ∀ t ∈ recorded3, NoCrisisWithoutBelief t := by
  decide
-- END extra_trial

-- BEGIN sham
/-- Three arms: the real procedure, a sham (the gestures, no magnetization: the
    unmagnetized tree is a sham), and no procedure at all. -/
inductive Arm where
  | verum
  | sham
  | untreated
  deriving Repr, DecidableEq

structure ArmTrial where
  arm          : Arm
  believed     : Bool   -- did the subject think the real procedure was applied?
  operatorKnew : Bool   -- did the person running the procedure know the arm?
  crisis       : Bool
  deriving Repr, DecidableEq

/-- Fluid: crisis exactly in the real arm. -/
def FluidHyp' (t : ArmTrial) : Prop := t.crisis = true ↔ t.arm = Arm.verum

/-- Cue (the Clever Hans hypothesis): crisis follows what the operator knows, because the
    operator leaks it. -/
def CueHyp (t : ArmTrial) : Prop := t.crisis = t.operatorKnew

instance : DecidablePred FluidHyp' := fun t => by unfold FluidHyp'; infer_instance
instance : DecidablePred CueHyp := fun t => by unfold CueHyp; infer_instance

/-- A sham arm with a crisis refutes the fluid hypothesis, whatever else is true. -/
theorem sham_crisis_refutes_fluid (t : ArmTrial)
    (hs : t.arm = Arm.sham) (hc : t.crisis = true) : ¬ FluidHyp' t := by
  intro h
  have := h.mp hc
  rw [hs] at this
  exact Arm.noConfusion this

/-- A blinded operator (who cannot know the arm) leaves a cue hypothesis with nothing to
    say: if `operatorKnew` is false, `CueHyp` predicts no crisis. -/
theorem blind_operator_cue_predicts_no_crisis (t : ArmTrial)
    (hb : t.operatorKnew = false) (h : CueHyp t) : t.crisis = false := by
  rw [h, hb]

/-- Unblinded operators: they know the arm exactly when it is the real one. Then a crisis
    in the real arm fits the fluid hypothesis AND the cue hypothesis. -/
def operatorUnblindedRealArm : ArmTrial :=
  { arm := Arm.verum, believed := true, operatorKnew := true, crisis := true }

theorem unblinded_operator_fits_both :
    FluidHyp' operatorUnblindedRealArm ∧ CueHyp operatorUnblindedRealArm := by
  decide
-- END sham

end Lecture3

-- BEGIN axioms
#print axioms Lecture3.unblinded_fits_both
#print axioms Lecture3.diagonal_fits_both
#print axioms Lecture3.miscoded_tree_refutes_imagination
#print axioms Lecture3.strict_imagination_fails_on_recorded3
#print axioms Lecture3.weak_imagination_holds
#print axioms Lecture3.sham_crisis_refutes_fluid
#print axioms Lecture3.blind_operator_cue_predicts_no_crisis
#print axioms Lecture3.unblinded_operator_fits_both
-- END axioms
