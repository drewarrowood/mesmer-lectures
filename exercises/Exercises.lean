import MesmerLectures.Lecture1
import MesmerLectures.Lecture2
import MesmerLectures.Lecture3

/-! Exercises for Lectures I–III. Replace each `sorry`. Solutions: `MesmerLectures/Solutions.lean`. -/

namespace Exercises

namespace L1
open Lecture1
-- 1. Define `blindfoldedMagnetized` (magnetized, unaware, no crisis); `#eval` fluidOk and imagOk on it.
def blindfoldedMagnetized : Trial := sorry
-- 2. Define `bothOk` (true iff both hypotheses fit) and `#eval` it on baquet, passy, blindfoldedMagnetized.
def bothOk (t : Trial) : Bool := sorry
-- 3. Prove some trial fits imagination but not fluid.
example : ∃ t : Trial, ¬ FluidHyp t ∧ ImaginationHyp t := sorry
end L1

namespace L2
open Lecture2
-- 1. Under the imagination hypothesis, same belief means same crisis.
theorem imagination_ignores_magnetization (t t' : Trial)
    (h : t.believed = t'.believed)
    (hi : ImaginationHyp t) (hi' : ImaginationHyp t') :
    t.crisis = t'.crisis := sorry
-- 2. Under the fluid hypothesis, same magnetization means same crisis.
theorem fluid_ignores_belief (t t' : Trial)
    (h : t.magnetized = t'.magnetized)
    (hf : FluidHyp t) (hf' : FluidHyp t') :
    t.crisis = t'.crisis := sorry
-- 3. `#print axioms` on both, and say what you see.
end L2

namespace L3
open Lecture3
-- 1. Add the baseline cell (not magnetized, not believed, no crisis) as a fourth trial.
--    Prove the fluid hypothesis is still refuted and imagination still fits.
def baseline : Trial := sorry
def recorded4 : List Trial := sorry
theorem fluid_still_refuted4 : ¬ (∀ t ∈ recorded4, FluidHyp t) := sorry
theorem imagination_consistent4 : ∀ t ∈ recorded4, ImaginationHyp t := sorry
-- 2. A sham-arm tree with a crisis refutes the fluid hypothesis.
def shamTree : ArmTrial := sorry
theorem shamTree_refutes_fluid : ¬ FluidHyp' shamTree := sorry
-- 3. Find a trial that fits the cue hypothesis but not the fluid hypothesis.
example : ∃ t : ArmTrial, CueHyp t ∧ ¬ FluidHyp' t := sorry
end L3

end Exercises
