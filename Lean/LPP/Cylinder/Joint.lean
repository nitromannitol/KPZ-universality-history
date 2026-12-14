module

public import LPP.Cylinder.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Finite mass on the exhaustion and support of the joint law, p. 170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Cylinder
open Landscape Evolution ProfileMeasure
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}


theorem finite_cover (hW : TwoSided.IsBrownian W) (hT : ParabolicBox.T2 ν)
    (hh : 0 < h) (hi : Integrable (Drift.atZero hh 0)
      ((W : Measure Curve).prod (ν : Measure Landscape.Field))) (n : ℕ) :
    joint W ν h (cover n) ≠ ∞ := by
  have hm : MeasurableSet (cover n) := measurable_event _ _
  rw [← lintegral_indicator_one hm,lintegral_joint_pinned hT hW hh (measurable_one.indicator hm)]
  let d := fun z => (n:ℝ) - Drift.atZero hh 0 z - (-(n:ℝ))
  have hd : Integrable d ((W : Measure Curve).prod (ν : Measure Landscape.Field)) :=
    ((integrable_const _).sub hi).sub (integrable_const _)
  refine ne_of_lt (lt_of_le_of_lt (lintegral_mono_ae ?_) hd.hasFiniteIntegral)
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae (brownian_zero hW)] with z hz
  let I := Ioo (-(n:ℝ)) ((n:ℝ) - Drift.atZero hh 0 z)
  have he : (fun c : ℝ => (cover n).indicator (1 : Pair → ℝ≥0∞) (lifts (pinned h z,c))) =
      I.indicator 1 := by
    funext c
    have hc : lifts (pinned h z,c) ∈ cover n ↔ c ∈ I := by
      simp only [cover,event,mem_ofPred_eq,singleton_iff,lifts,pinned,pair,add_apply,
        ContinuousMap.neg_apply,evolve_of_pos hh,I,mem_Ioo,Drift.atZero]
      simp only [input_apply,hz,mul_zero,zero_add,add_zero]
      constructor
      · rintro ⟨ha,hb⟩
        exact ⟨ha,by linarith⟩
      rintro ⟨ha,hb⟩
      exact ⟨ha,by linarith⟩
    simp only [Set.indicator,hc,Pi.one_apply]
  rw [he,lintegral_indicator_one measurableSet_Ioo,Real.volume_Ioo,← ofReal_norm,
    Real.norm_eq_abs]
  exact ENNReal.ofReal_le_ofReal (le_abs_self (d z))

theorem sublinear_joint (hW : TwoSided.IsBrownian W) (hT : ParabolicBox.T2 ν) (h : ℝ) :
    ∀ᵐ z ∂joint W ν h, Sublinear z.1 ∧ Sublinear z.2 := by
  have hm : MeasurableSet {z : Pair | Sublinear z.1 ∧ Sublinear z.2} :=
    (measurableSet_sublinear.preimage measurable_fst).inter
      (measurableSet_sublinear.preimage measurable_snd)
  let _ := ProfileMeasure.sigmaFinite hW
  refine (ae_map_iff (measurable_pair h).aemeasurable hm).mpr ?_
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae (ae_sublinear_profile hW),
    Measure.quasiMeasurePreserving_snd.ae (ae_evolve_sublinear hT h)] with z hf hg
  exact ⟨hf,(hg _ hf).1⟩

theorem joint_eq (hW : TwoSided.IsBrownian W) (hT : ParabolicBox.T2 ν)
    (hS : T3 ν) (hh : 0 < h)
    (hc : ∀ A B, joint W ν h (event A B) = joint W reference h (event A B)) :
    joint W ν h = joint W reference h :=
  ext (finite_cover hW hT hh (hS.forward hW hh 0).integrable) hc

end LPP.Cylinder
