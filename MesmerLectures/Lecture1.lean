/-!
# Lecture I — "For the Most Part"
Lean 4 from zero, on one trial record: structures, `Bool`, a hypothesis as a predicate, `#eval`.
Nothing here asserts that a magnetic fluid exists.
-/

namespace Lecture1

-- BEGIN trial
/-- One observation: was the subject really magnetized, did the subject believe it,
    and did a crisis follow? Each field is a `Bool`: `true` or `false`. -/
structure Trial where
  magnetized : Bool
  believed   : Bool
  crisis     : Bool
  deriving Repr, DecidableEq
-- END trial

-- BEGIN records
/-- An ordinary session at the baquet: magnetized, believing, and a crisis follows. -/
def baquet : Trial := { magnetized := true, believed := true, crisis := true }

/-- The apricot tree at Passy, schematically: NOT magnetized, but the subject believed
    it was, and a crisis followed. (A schematic type of trial, not a numbered record.) -/
def passy : Trial := { magnetized := false, believed := true, crisis := true }
-- END records

-- BEGIN eval
#eval baquet
#eval passy
#eval passy.crisis
#eval passy.magnetized && passy.crisis
#eval !passy.magnetized
#eval (passy.crisis == baquet.crisis)
-- END eval

-- BEGIN fluidOk
/-- Bool version of the fluid hypothesis: a crisis happens exactly when the subject was
    magnetized. `==` asks "are these two Bools equal?" and answers with a `Bool`. -/
def fluidOk (t : Trial) : Bool := t.crisis == t.magnetized

/-- Bool version of the imagination hypothesis: a crisis happens exactly when the
    subject believed magnetism was being applied. -/
def imagOk (t : Trial) : Bool := t.crisis == t.believed

#eval fluidOk baquet
#eval imagOk baquet
#eval fluidOk passy
#eval imagOk passy
-- END fluidOk

-- BEGIN hyp
/-- The same fluid hypothesis, now as a proposition (`Prop`): a statement that may be
    true or false, which Lean can later be asked to prove. -/
def FluidHyp (t : Trial) : Prop :=
  (t.crisis = true → t.magnetized = true) ∧ (t.magnetized = true → t.crisis = true)

/-- The imagination hypothesis as a proposition. -/
def ImaginationHyp (t : Trial) : Prop :=
  t.crisis = t.believed

/-- Tell Lean how to decide `FluidHyp` by checking cases, so `decide` and `#eval` work. -/
instance : DecidablePred FluidHyp := fun t => by unfold FluidHyp; infer_instance
instance : DecidablePred ImaginationHyp := fun t => by unfold ImaginationHyp; infer_instance

#eval decide (FluidHyp baquet)
#eval decide (FluidHyp passy)
#eval decide (ImaginationHyp passy)
-- END hyp

-- BEGIN first_proofs
/-- Lean checks this: the Passy-type trial does not fit the fluid hypothesis. -/
example : ¬ FluidHyp passy := by decide

/-- ... and does fit the imagination hypothesis. -/
example : ImaginationHyp passy := by decide
-- END first_proofs

-- BEGIN consequent
/-- Aristotle's fallacy of the consequent, as a theorem about trials.
    "If magnetized then crisis" (premise) does NOT give "if crisis then magnetized".
    The proof is a counterexample: the Passy-type trial. -/
theorem consequent_is_not_valid :
    ¬ (∀ t : Trial, (t.magnetized = true → t.crisis = true) →
                    (t.crisis = true → t.magnetized = true)) := by
  intro h
  have := h passy (by decide) (by decide)
  -- `this : passy.magnetized = true`, which is false
  revert this
  decide
-- END consequent

-- BEGIN confound
/-- An unblinded record: everybody who was magnetized knew it, and everybody who was
    not, knew that too. Belief and magnetization travel together (they are confounded). -/
def unblinded : List Trial :=
  [ { magnetized := true,  believed := true,  crisis := true  },
    { magnetized := false, believed := false, crisis := false } ]

#eval unblinded.all fluidOk   -- every record fits the fluid hypothesis
#eval unblinded.all imagOk    -- every record fits the imagination hypothesis too
-- END confound

-- BEGIN two_origins
/-- A "world" says what happens to the crisis, given whether the subject is really magnetized
    (first Bool) and whether the subject believes it (second Bool). -/
def fluidWorld (magnetized _believed : Bool) : Bool := magnetized
def beliefWorld (_magnetized believed : Bool) : Bool := believed

/-- Same regularity, two origins. Wherever belief and magnetization go together (an unblinded
    session), the two worlds produce exactly the same crisis. -/
theorem same_regularity_on_diagonal : ∀ m : Bool, fluidWorld m m = beliefWorld m m := by
  decide

/-- ...but they are different worlds: magnetized yet unaware, they disagree. Only a record
    off the diagonal can tell them apart. -/
theorem worlds_differ_off_diagonal : fluidWorld true false ≠ beliefWorld true false := by
  decide
-- END two_origins

end Lecture1
