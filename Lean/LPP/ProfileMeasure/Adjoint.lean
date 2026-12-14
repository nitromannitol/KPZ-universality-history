module

public import LPP.ProfileMeasure.Neg
public import LPP.ProfileMeasure.Joint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Reversal of the integrated joint law gives the adjoint identity (14.1) -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

def reverse (p : Pair) : Pair := (-p.2,-p.1)

@[fun_prop] theorem continuous_reverse : Continuous reverse :=
  continuous_snd.neg.prodMk continuous_fst.neg

@[simp] theorem reverse_reverse (p : Pair) : reverse (reverse p) = p := by
  simp [reverse]

def Symmetric (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (h : ℝ) : Prop :=
  MeasurePreserving reverse (joint W ν h) (joint W ν h)

theorem symmetric_zero (hW : IsBrownian W) (ν : ProbabilityMeasure Landscape.Field) :
    Symmetric W ν 0 := by
  refine ⟨continuous_reverse.measurable,Measure.ext_of_lintegral _ fun G hG => ?_⟩
  have hm : Measurable (fun p => G (reverse p)) := hG.comp continuous_reverse.measurable
  rw [lintegral_map hG continuous_reverse.measurable,lintegral_joint _ _ _ hm,
    lintegral_joint _ _ _ hG]
  have hg : Measurable (fun f : Curve => G (f,f)) :=
    hG.comp (measurable_id.prodMk measurable_id)
  simpa [reverse] using (neg_preserving hW).lintegral_comp hg

theorem Symmetric.adjoint (hrev : Symmetric W ν h) (hW : IsBrownian W)
    (hF : Measurable F) (hG : Measurable G) :
    (∫⁻ f, F f * transition ν h G f ∂μ W) =
      ∫⁻ f, R (transition ν h (R F)) f * G f ∂μ W := by
  have hm : Measurable (fun p : Pair => F p.1 * G p.2) :=
    (hF.comp measurable_fst).mul (hG.comp measurable_snd)
  have hr := (show MeasurePreserving reverse (joint W ν h) (joint W ν h) from
    hrev).lintegral_comp hm
  have hk := measurable_transition ν h (measurable_R hF)
  have hM : Measurable (fun f => R (transition ν h (R F)) f * G f) :=
    (measurable_R hk).mul hG
  rw [← lintegral_joint_mul W ν h hF hG,← hr,← lintegral_R hW hM]
  calc
    _ = ∫⁻ p, R G p.1 * R F p.2 ∂joint W ν h := by
      refine lintegral_congr fun p => ?_
      exact mul_comm ..
    _ = _ := by
      rw [lintegral_joint_mul W ν h (measurable_R hG) (measurable_R hF)]
      refine lintegral_congr fun f => ?_
      simp only [R,neg_neg]
      exact mul_comm ..

theorem adjoint_of_symmetric (hW : IsBrownian W)
    (hs : ∀ {h : ℝ}, 0 < h → Symmetric W ν h)
    (hh : 0 ≤ h) (hF : Measurable F) (hG : Measurable G) :
    (∫⁻ f, F f * transition ν h G f ∂μ W) =
      ∫⁻ f, R (transition ν h (R F)) f * G f ∂μ W := by
  rcases hh.eq_or_lt with he|hp
  · rw [← he,transition_zero,transition_zero]
    simp only [R,neg_neg]
  exact (hs hp).adjoint hW hF hG

end LPP.ProfileMeasure
