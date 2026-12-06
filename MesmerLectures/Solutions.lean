import MesmerLectures.Lecture1
import MesmerLectures.Lecture2
import MesmerLectures.Lecture3

/-!
# Solutions to the exercises in Lectures I–III
Try the exercises first (statements are in `exercises/Exercises.lean` with `sorry`).
-/

namespace Solutions

/-! ## Lecture I -/
namespace L1
open Lecture1

-- BEGIN s1_1
def blindfoldedMagnetized : Trial :=
  { magnetized := true, believed := false, crisis := false }

#eval fluidOk blindfoldedMagnetized   -- false: magnetized but no crisis, so the fluid hypothesis fails here too
#eval imagOk blindfoldedMagnetized    -- true: unaware, and no crisis
-- END s1_1

-- BEGIN s1_2
def bothOk (t : Trial) : Bool := fluidOk t && imagOk t

#eval bothOk baquet                 -- true
#eval bothOk passy                  -- false
#eval bothOk blindfoldedMagnetized  -- false
-- END s1_2

-- BEGIN s1_3
example : ∃ t : Trial, ¬ FluidHyp t ∧ ImaginationHyp t :=
  ⟨passy, by decide, by decide⟩
-- END s1_3
end L1

/-! ## Lecture II -/
namespace L2
open Lecture2

-- BEGIN s2_1
theorem imagination_ignores_magnetization (t t' : Trial)
    (h : t.believed = t'.believed)
    (hi : ImaginationHyp t) (hi' : ImaginationHyp t') :
    t.crisis = t'.crisis := by
  unfold ImaginationHyp at hi hi'
  rw [hi, hi', h]
-- END s2_1

-- BEGIN s2_2
theorem fluid_ignores_belief (t t' : Trial)
    (h : t.magnetized = t'.magnetized)
    (hf : FluidHyp t) (hf' : FluidHyp t') :
    t.crisis = t'.crisis := by
  rcases t with ⟨m, b, c⟩
  rcases t' with ⟨m', b', c'⟩
  simp only at h
  subst h
  cases m <;> cases c <;> cases c' <;> simp_all [FluidHyp]
-- END s2_2

-- BEGIN s2_3
#print axioms imagination_ignores_magnetization
#print axioms fluid_ignores_belief
-- END s2_3
end L2

/-! ## Lecture III -/
namespace L3
open Lecture3

-- BEGIN s3_1
/-- The baseline cell: not magnetized, not believed, no crisis. -/
def baseline : Trial :=
  { magnetized := false, believed := false, crisis := false }

def recorded4 : List Trial :=
  [ { magnetized := false, believed := true,  crisis := true  },
    { magnetized := true,  believed := false, crisis := false },
    baseline ]

theorem fluid_still_refuted4 : ¬ (∀ t ∈ recorded4, FluidHyp t) := by decide
theorem imagination_consistent4 : ∀ t ∈ recorded4, ImaginationHyp t := by decide
-- END s3_1

-- BEGIN s3_2
def shamTree : ArmTrial :=
  { arm := Arm.sham, believed := true, operatorKnew := false, crisis := true }

theorem shamTree_refutes_fluid : ¬ FluidHyp' shamTree :=
  sham_crisis_refutes_fluid shamTree rfl rfl
-- END s3_2

-- BEGIN s3_3
/-- A hypothetical sham-arm trial in which the operator knew and leaked: it fits the cue
    hypothesis and refutes the fluid one. -/
def leakedSham : ArmTrial :=
  { arm := Arm.sham, believed := true, operatorKnew := true, crisis := true }

example : ∃ t : ArmTrial, CueHyp t ∧ ¬ FluidHyp' t :=
  ⟨leakedSham, by decide, sham_crisis_refutes_fluid leakedSham rfl rfl⟩
-- END s3_3
end L3

end Solutions
