/-
  ChanceRegularity.lean
  Companion to Lecture X, "Causes, Chance and Sufficient Reason".

  WHAT THIS FILE MODELS
  Aristotle, Physics II.8 198b34-36 (the Greek is in the lecture): what happens
  "always or for the most part" is not from chance.  Empedocles' account, as
  Aristotle reports it, lets parts arise by chance and lets the fit ones survive.

  The step checked here is the shape of the inference:
      the outcome is regular  ==>  the variation behind it was not unguided.
  The file proves that step does not follow, by building a small countermodel
  in which the variation is arbitrary and a FIXED survival filter makes the
  surviving output always have the trait.

  WHAT THIS FILE DOES NOT DO
  * It does not model heredity, populations, fitness or any real biology.
    It checks the shape of an argument, not the facts about teeth.
  * "Unguided" means only: nothing is assumed about which variant arises.
    That is Darwin's sense (Origin 1859, ch. V: "a wholly incorrect expression,
    but it serves to acknowledge plainly our ignorance of the cause of each
    particular variation").  It is not Aristotle's technical τύχη, which is
    coincidence relative to an end (Phys. II.5).
  * The main countermodel is for "always".  "For the most part" gets a small
    finite example at the end (checked by `decide`).
  * Whether a formal statement matches the Greek is a judgment, not a machine check.

  Core Lean only; no Mathlib.  Every theorem is fully proved; no new axioms.
-/

namespace ChanceRegularity

/-- A trial process: what variant arises in trial `n` (the variation), and a fixed
    survival filter (the same for every trial). -/
structure Process (V : Type) where
  variant : Nat → V
  filter  : V → Prop

/-- Trial `n` has a surviving output. -/
def Output {V : Type} (p : Process V) (n : Nat) : Prop := p.filter (p.variant n)

/-- Regular outcome (the "always" reading): something survives, and every survivor has
    trait `T`.  Non-emptiness is required so the claim is not vacuous. -/
def Regular {V : Type} (p : Process V) (T : V → Prop) : Prop :=
  (∃ n, Output p n) ∧ ∀ n, Output p n → T (p.variant n)

/-- Unguided variation: the variation does not itself guarantee the trait;
    some variant that arises lacks it. -/
def Unguided {V : Type} (p : Process V) (T : V → Prop) : Prop :=
  ∃ n, ¬ T (p.variant n)

/-- Aristotle's step, as a schema over processes:
    regular outcome, therefore the variation was not unguided. -/
def AristotleStep : Prop :=
  ∀ (p : Process Bool) (T : Bool → Prop), Regular p T → ¬ Unguided p T

/-! ### The countermodel: edges of a front tooth.
    `true` = sharp (fit for cutting), `false` = blunt.  The variation alternates
    sharp, blunt, sharp, blunt, ...  and the filter keeps only sharp ones. -/

/-- Variation: alternating, so half of what arises is blunt.  Nothing aims at sharpness. -/
def alternating : Nat → Bool := fun n => n % 2 == 0

/-- The fixed filter: only sharp edges survive. -/
def keepSharp : Bool → Prop := fun b => b = true

def toothProcess : Process Bool := { variant := alternating, filter := keepSharp }

/-- Trait: sharp. -/
def Sharp : Bool → Prop := fun b => b = true

/-- The output is regular: something survives (trial 0) and every survivor is sharp. -/
theorem tooth_output_regular : Regular toothProcess Sharp :=
  ⟨⟨0, rfl⟩, fun _ h => h⟩

/-- The variation is unguided: trial 1 produces a blunt edge. -/
theorem tooth_variation_unguided : Unguided toothProcess Sharp :=
  ⟨1, fun h => Bool.noConfusion h⟩

/-- Regular outcome and unguided variation hold together, so Aristotle's step fails. -/
theorem aristotle_step_fails : ¬ AristotleStep :=
  fun step => step toothProcess Sharp tooth_output_regular tooth_variation_unguided

/-- Stronger: the regularity does not depend on the variation at all.
    For ANY sequence of variants whatever, the surviving output is always sharp. -/
theorem regular_for_any_variation (draw : Nat → Bool) :
    ∀ n, Output { variant := draw, filter := keepSharp } n → Sharp (draw n) :=
  fun _ h => h

/-- Regularity of the output has at least two routes, and the output alone cannot say which:
    guided variation gives it with no filter doing any work. -/
theorem guided_route (p : Process Bool) (T : Bool → Prop)
    (hn : ∃ n, Output p n) (hg : ∀ n, T (p.variant n)) : Regular p T :=
  ⟨hn, fun n _ => hg n⟩

/-- Two processes, same regular output, different origin: one unguided, one guided. -/
theorem same_regularity_two_origins :
    ∃ (p q : Process Bool),
      Regular p Sharp ∧ Unguided p Sharp ∧ Regular q Sharp ∧ ¬ Unguided q Sharp :=
  ⟨toothProcess, { variant := fun _ => true, filter := fun _ => True },
   tooth_output_regular, tooth_variation_unguided,
   ⟨⟨0, trivial⟩, fun _ _ => rfl⟩, fun ⟨_, h⟩ => h rfl⟩

/-! ### "For the most part": a finite example, checked by computation.
    Ten trials; 3 of 10 variants are sharp; the filter is leaky (one blunt edge gets through). -/

/-- More than half of the entries are `true` (sharp). -/
def MostPart (xs : List Bool) : Bool := 2 * (xs.filter id).length > xs.length

def variants10 : List Bool := [true, false, false, true, false, false, true, false, false, false]

/-- Survivors: every sharp one, plus one blunt one that slips through the leaky filter. -/
def survivors10 : List Bool := variants10.filter id ++ [false]

/-- The variation is not mostly sharp, but the leaky filter's output is. -/
theorem most_part_countermodel : MostPart variants10 = false ∧ MostPart survivors10 = true := by
  decide

end ChanceRegularity

#print axioms ChanceRegularity.tooth_output_regular
#print axioms ChanceRegularity.tooth_variation_unguided
#print axioms ChanceRegularity.aristotle_step_fails
#print axioms ChanceRegularity.regular_for_any_variation
#print axioms ChanceRegularity.guided_route
#print axioms ChanceRegularity.same_regularity_two_origins
#print axioms ChanceRegularity.most_part_countermodel
