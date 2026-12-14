module

public import LPP.Cylinder.Proposition
public import LPP.ProfileMeasure.Adjoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Moving a single time step across the adjoint, pp. 165 and 168 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Replacement
open Landscape Evolution ProfileMeasure Cylinder
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}

variable {F G : Curve → ℝ≥0∞} {u v δ t : ℝ}


/-- The integral with a first part of duration u in Q and a final
part of duration v in P, after applying the adjoint to Q. -/
def mixed (W : ProbabilityMeasure Curve) (ν reference : ProbabilityMeasure Landscape.Field)
    (F G : Curve → ℝ≥0∞) (u v : ℝ) :=
  ∫⁻ f, R (transition reference u (R F)) f * transition ν v G f ∂μ W

/-- The integral in (14.5) with a single middle transition from A. -/
def middle (W : ProbabilityMeasure Curve) (ν reference A : ProbabilityMeasure Landscape.Field)
    (F G : Curve → ℝ≥0∞) (u v δ : ℝ) :=
  ∫⁻ f, R (transition reference u (R F)) f *
    transition A δ (transition ν v G) f ∂μ W

theorem left_step (hW : TwoSided.IsBrownian W) (ht : T1 ν) (hT : ParabolicBox.T2 ν)
    (hG : Measurable G) (hδ : 0 ≤ δ) (hv : 0 ≤ v) :
    middle W ν reference ν F G u v δ = mixed W ν reference F G u (δ+v) := by
  unfold middle mixed
  refine lintegral_congr_ae ?_
  filter_upwards [transition_add_ae ht hT hW hδ hv hG] with f hf
  rw [hf]

theorem right_step (hW : TwoSided.IsBrownian W)
    (ht : T1 reference) (hT : ParabolicBox.T2 reference)
    (hs : ∀ {h : ℝ}, 0 < h → Symmetric W reference h)
    (hF : Measurable F) (hG : Measurable G) (hδ : 0 ≤ δ) (hu : 0 ≤ u) :
    middle W ν reference reference F G u v δ = mixed W ν reference F G (u+δ) v := by
  have hg := measurable_transition ν v hG
  unfold middle mixed
  rw [← adjoint_of_symmetric hW hs hu hF (measurable_transition reference δ hg),
    ← adjoint_of_symmetric hW hs (add_nonneg hu hδ) hF hg]
  refine lintegral_congr_ae ?_
  filter_upwards [transition_add_ae ht hT hW hu hδ hg] with f hf
  rw [hf]

theorem mixed_zero (W : ProbabilityMeasure Curve) (ν reference : ProbabilityMeasure Landscape.Field)
    (F G : Curve → ℝ≥0∞) (v : ℝ) :
    mixed W ν reference F G 0 v =
      ∫⁻ f, F f * transition ν v G f ∂μ W := by
  simp only [mixed,transition_zero,R,neg_neg]

theorem mixed_end (hW : TwoSided.IsBrownian W)
    (hs : ∀ {h : ℝ}, 0 < h → Symmetric W reference h)
    (hF : Measurable F) (hG : Measurable G) (hu : 0 ≤ u) :
    mixed W ν reference F G u 0 =
      ∫⁻ f, F f * transition reference u G f ∂μ W := by
  rw [mixed,transition_zero,adjoint_of_symmetric hW hs hu hF hG]

end LPP.Replacement
