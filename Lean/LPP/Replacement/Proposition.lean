module

public import LPP.Replacement.Sum
public import LPP.DV.Limits
public import LPP.DVStrip.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The conclusion of the replacement argument, p. 168 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Replacement
open Landscape Evolution ProfileMeasure Cylinder
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}

variable {F G : Curve → ℝ≥0∞} {u v δ t : ℝ}


/-- The estimate in §14.6 before telescoping. All split times are
nonnegative and the three pieces have total duration t. -/
def Estimate (W : ProbabilityMeasure Curve) (ν reference : ProbabilityMeasure Landscape.Field)
    (F G : Curve → ℝ≥0∞) (t : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ δ in 𝓝[>] (0:ℝ),
    ∀ u v : ℝ, 0 ≤ u → 0 ≤ v → u + δ + v = t →
      Close (middle W ν reference ν F G u v δ)
        (middle W ν reference reference F G u v δ) (ENNReal.ofReal (ε*δ))

theorem Estimate.small (he : Estimate W ν reference F G t)
    (hW : TwoSided.IsBrownian W) (ht : T1 ν) (hT : ParabolicBox.T2 ν)
    (hr : T1 reference) (hR : ParabolicBox.T2 reference)
    (hs : ∀ {h : ℝ}, 0 < h → Symmetric W reference h)
    (hF : Measurable F) (hG : Measurable G) :
    Small (mixed W ν reference F G) t := by
  intro ε hε
  filter_upwards [self_mem_nhdsWithin,he ε hε] with δ hδ hb
  intro u v hu hv h
  have hd : 0 < δ := hδ
  specialize hb u v hu hv h
  rw [left_step hW ht hT hG hd.le hv,right_step hW hr hR hs hF hG hd.le hu] at hb
  exact hb

theorem compare (hW : TwoSided.IsBrownian W) (ht : T1 ν) (hT : ParabolicBox.T2 ν)
    (hr : T1 reference) (hR : ParabolicBox.T2 reference)
    (hs : ∀ {h : ℝ}, 0 < h → Symmetric W reference h) (hd : 0 < t)
    (he : ∀ P Q : ProbabilityMeasure Curve, Admissible W P → Admissible W Q →
      Estimate W ν reference (test P) (R (test Q)) t) :
    Comparison W ν reference t := by
  intro P Q hp hq
  have hF := measurable_test P
  have hG := measurable_R (measurable_test Q)
  have heq := ((he P Q hp hq).small hW ht hT hr hR hs hF hG).eq hd
  rw [mixed_zero,mixed_end hW hs hF hG hd.le] at heq
  exact heq

theorem reference_t4 (hb : LandscapeBounds.Bounds reference)
    (hi : DV.Input reference) : StripLaw.T4 reference :=
  hi.t4_of_good (DVStrip.good hb hi)

variable {airy : ProbabilityMeasure Sheet}

/-- Conditional reduction of Theorem 1.1. The two remaining internal
inputs are reversal of the integrated reference pair and the one-step
comparison. Neither is part of the literature assumptions. -/
theorem main_of_estimate {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {GUE : ProbabilityMeasure ℝ} (hμ : ConditionB μ)
    (hDOV : DOVInput airy) (hb : LandscapeBounds.Bounds hDOV.reference)
    (hDV : DVOnePoint hDOV.reference GUE) (hi : DV.Input hDOV.reference) (hDZ : DZInput hDOV)
    (hs : ∀ {h : ℝ}, 0 < h → Symmetric TwoSided.law hDOV.reference h)
    (he : ∀ ν, LimitProperties ν → ∀ t : ℝ, 0 < t →
      ∀ P Q : ProbabilityMeasure Curve, Admissible TwoSided.law P → Admissible TwoSided.law Q →
      Estimate TwoSided.law ν hDOV.reference (test P) (R (test Q)) t) :
    MainConclusion μ hDOV.reference GUE :=
  main_of_comparison hμ hDOV hDV hDZ hb.t2 fun ν hν t ht =>
    compare TwoSided.isBrownian_law hν.t1 hν.t2 (hi.t1 hDOV.spec hb)
      hb.t2 hs ht (he ν hν t ht)

end LPP.Replacement
