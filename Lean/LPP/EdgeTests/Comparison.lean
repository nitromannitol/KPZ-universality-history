module

public import LPP.EdgeTests.Measurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The uniform comparison for finite windows in Lemma 14.2 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

/-- The cost Δ is per observed coordinate. -/
def Comparison (W : ProbabilityMeasure Curve) (Q Q' : ProbabilityMeasure (Family S))
    (hh : 0 < h) (r Δ : ℝ) : Prop :=
  ∀ {O : Finset ↥S} {x a b y : S}, Window r O x a b y →
    ∀ {G : Set (Data O)}, MeasurableSet G →
      |(joint W Q).real (observe hh r O x a b y false ⁻¹' G) -
        (joint W Q').real (observe hh r O x a b y false ⁻¹' G)| ≤ O.card * Δ

end LPP.EdgeTests
