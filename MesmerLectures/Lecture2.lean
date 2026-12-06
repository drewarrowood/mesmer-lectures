/-!
# Lecture II — "The Tree at Passy"
Stating and proving `fluid_refuted` and `imagination_consistent`, with `decide`, `simp`
and `cases`, then `#print axioms`; plus the 2×2 table of the blinded design.
This mirrors `MesmerCommission/Basic.lean` in drewarrowood/mesmer-lean-commission.
-/

namespace Lecture2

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

-- BEGIN recorded
/-- Believed, NOT magnetized, crisis (the tree at Passy, as a type of trial). -/
def believedUnmagnetizedCrisis : Trial :=
  { magnetized := false, believed := true, crisis := true }

/-- Magnetized without knowing it (blindfolded), no crisis. -/
def magnetizedUnawareNoCrisis : Trial :=
  { magnetized := true, believed := false, crisis := false }

/-- The two kinds of trial. A schematic encoding, not a transcription of the Rapport. -/
def recorded : List Trial :=
  [believedUnmagnetizedCrisis, magnetizedUnawareNoCrisis]
-- END recorded

-- BEGIN fluid_refuted
/-- Stated: it is NOT the case that every recorded trial fits the fluid hypothesis.
    Proof 1: let Lean decide it by brute force over the (two-element) list. -/
theorem fluid_refuted : ¬ (∀ t ∈ recorded, FluidHyp t) := by
  decide
-- END fluid_refuted

-- BEGIN fluid_refuted_simp
/-- Proof 2: `simp` unfolds the definitions and simplifies; we hand it the names to unfold. -/
theorem fluid_refuted_simp : ¬ (∀ t ∈ recorded, FluidHyp t) := by
  simp [recorded, believedUnmagnetizedCrisis, magnetizedUnawareNoCrisis, FluidHyp]
-- END fluid_refuted_simp

-- BEGIN general_lemma
/-- Proof 3, by hand, and more general: ANY trial with a crisis but no real magnetization
    refutes the fluid hypothesis. `intro` assumes the hypothesis; `obtain` splits the
    "and"; `rw` rewrites using an equation; `cases` would split a Bool into its two values. -/
theorem unmagnetized_crisis_refutes_fluid
    (t : Trial) (hMag : t.magnetized = false) (hCrisis : t.crisis = true) :
    ¬ FluidHyp t := by
  intro h
  obtain ⟨hforward, _⟩ := h
  have hMagTrue : t.magnetized = true := hforward hCrisis
  rw [hMag] at hMagTrue
  -- `hMagTrue : false = true`, which Lean knows is absurd
  exact Bool.false_ne_true hMagTrue

theorem fluid_refuted_by_hand : ¬ (∀ t ∈ recorded, FluidHyp t) := by
  intro h
  exact unmagnetized_crisis_refutes_fluid believedUnmagnetizedCrisis rfl rfl
    (h believedUnmagnetizedCrisis (by unfold recorded; exact List.Mem.head _))
-- END general_lemma

-- BEGIN imagination
/-- Every recorded trial fits the imagination hypothesis. -/
theorem imagination_consistent : ∀ t ∈ recorded, ImaginationHyp t := by
  decide

/-- Same statement, proved by splitting into cases: `simp` turns "t is in the list" into
    "t is the first or the second trial"; `rcases` splits that "or"; each case is `rfl`
    (both sides are literally the same Bool). -/
theorem imagination_consistent_cases : ∀ t ∈ recorded, ImaginationHyp t := by
  intro t ht
  simp only [recorded, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl <;> rfl

/-- The crises in the record are real: some recorded trial has `crisis = true`.
    `⟨_, _, _⟩` supplies a witness, a proof it is in the list, and a proof it has the property.
    `List.Mem.head _` says "it is the first element", so no `simp` and no axioms are needed. -/
theorem effects_real : ∃ t ∈ recorded, t.crisis = true :=
  ⟨believedUnmagnetizedCrisis, by unfold recorded; exact List.Mem.head _, rfl⟩
-- END imagination

-- BEGIN table
/-- The four cells of the 2×2 design: (really magnetized?) × (believed?). -/
def cells : List (Bool × Bool) :=
  [(true, true), (true, false), (false, true), (false, false)]

/-- What each hypothesis predicts for a cell. -/
def fluidPredicts (m _b : Bool) : Bool := m
def imagPredicts  (_m b : Bool) : Bool := b

#eval cells.map (fun (m, b) => (m, b, fluidPredicts m b, imagPredicts m b))

/-- The two hypotheses disagree in exactly the off-diagonal cells (magnetized ≠ believed). -/
theorem disagree_iff_offdiagonal :
    ∀ m b : Bool, fluidPredicts m b ≠ imagPredicts m b ↔ m ≠ b := by
  decide

/-- So only a trial in an off-diagonal cell can separate them: on such a trial, the
    fluid hypothesis and the imagination hypothesis cannot both hold. -/
theorem offdiagonal_separates (t : Trial) (h : t.magnetized ≠ t.believed) :
    ¬ (FluidHyp t ∧ ImaginationHyp t) := by
  rintro ⟨hf, hi⟩
  rcases t with ⟨m, b, c⟩
  cases m <;> cases b <;> cases c <;>
    simp_all [FluidHyp, ImaginationHyp]
-- END table


-- BEGIN baroco
/-- Baroco (All P are M; some S are not M; therefore some S are not P), as in
    Russell's worked example, /workspace/russell-lean-check/Baroco.lean. -/
theorem baroco {α : Type} (P M S : α → Prop)
    (h1 : ∀ x, P x → M x) (h2 : ∃ x, S x ∧ ¬ M x) : ∃ x, S x ∧ ¬ P x :=
  match h2 with
  | ⟨x, hs, hnm⟩ => ⟨x, hs, fun hp => hnm (h1 x hp)⟩

/-- The tree at Passy is a Baroco. P: crises the fluid hypothesis accounts for.
    M: crises of really magnetized subjects. S: crises. Every fluid-accounted crisis is a
    crisis of a magnetized subject (that is what the fluid hypothesis says); some crisis is
    not (the tree); therefore some crisis is not fluid-accounted. -/
theorem tree_is_baroco : ∃ t : Trial, t.crisis = true ∧ ¬ (FluidHyp t ∧ t.crisis = true) :=
  baroco (fun t : Trial => FluidHyp t ∧ t.crisis = true)
         (fun t : Trial => t.magnetized = true)
         (fun t : Trial => t.crisis = true)
         (fun _ h => h.1.1 h.2)
         ⟨believedUnmagnetizedCrisis, rfl, by decide⟩
-- END baroco

end Lecture2

-- BEGIN axioms
#print axioms Lecture2.fluid_refuted
#print axioms Lecture2.fluid_refuted_simp
#print axioms Lecture2.fluid_refuted_by_hand
#print axioms Lecture2.imagination_consistent
#print axioms Lecture2.imagination_consistent_cases
#print axioms Lecture2.effects_real
#print axioms Lecture2.offdiagonal_separates
#print axioms Lecture2.baroco
#print axioms Lecture2.tree_is_baroco
-- END axioms
