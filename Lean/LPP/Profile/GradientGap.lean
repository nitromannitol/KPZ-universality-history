module

public import LPP.Profile.Common
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Unconditional moments of the two comparison gradients, p. 57 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Profile
open Stationary Shape Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {p C D e e₁ e₂ : ℝ}

theorem eLpNorm_J_le (hmax : MaxBound μ p ν C) (hC : 0 ≤ C)
    (hd : |Shape.slope μ p| ≤ D) (i : ℤ) :
    eLpNorm (J i) 4 (ν : Measure State) ≤ ENNReal.ofReal (C*4+D) := by
  let u : Site := (1,-1)
  let x := -(site i 0)
  let R := centeredMax p (price μ p) x u 1
  have hD := (abs_nonneg _).trans hd
  have hR : eLpNorm R 4 (ν : Measure State) ≤ ENNReal.ofReal (C*4) := by
    simpa [R] using hmax x u (Or.inr (Or.inr rfl)) 4 (by norm_num) 1
  refine (eLpNorm_mono_real (g := R + fun _ => D)
    (measurable_J i).aestronglyMeasurable ?_).trans ?_
  · intro σ
    have h := pinned_sub_le_centeredMax p (price μ p) 0 i (k := 1)
      (i := i+1) (by simp) σ
    simp only [pinned_layer_zero, Int.cast_add, Int.cast_one, add_sub_cancel_left, mul_one] at h
    change |J i σ - Shape.slope μ p| ≤ R σ at h
    rw [Real.norm_eq_abs, Pi.add_apply]
    have h' := abs_sub_le (J i σ) (Shape.slope μ p) 0
    rw [sub_zero, sub_zero] at h'
    exact h'.trans (add_le_add h hd)
  · refine (eLpNorm_add_le (by norm_num : (1:ℝ≥0∞) ≤ 4)).trans ?_
    rw [eLpNorm_const D (by norm_num : (4:ℝ≥0∞) ≠ 0)
      (IsProbabilityMeasure.ne_zero (ν : Measure State)), Real.eNorm_eq_ofReal_abs,
      abs_of_nonneg hD, measure_univ, ENNReal.one_rpow, mul_one,
      ENNReal.ofReal_add (by positivity) hD]
    exact add_le_add_left hR _

namespace SlopeField
variable (lo : SlopeField μ C e₁) (up : SlopeField μ C e₂)

def gap (i : ℤ) (σ : State) : ℝ := J i (up.pull σ) - J i (lo.pull σ)

theorem measurable_gap (i : ℤ) : Measurable (lo.gap up i) :=
  ((measurable_J i).comp (up.measurable_state.comp continuous_weights.measurable)).sub
    ((measurable_J i).comp (lo.measurable_state.comp continuous_weights.measurable))

theorem gap_moments (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hC : 0 ≤ C) (h₁ : |e₁| ≤ D) (h₂ : |e₂| ≤ D) (i : ℤ) :
    Integrable (lo.gap up i) (ν : Measure State) ∧
    (∫ σ, lo.gap up i σ ∂(ν : Measure State)) = e₂ - e₁ ∧
    Integrable (fun σ => (lo.gap up i σ)^4) (ν : Measure State) ∧
    (∫ σ, (lo.gap up i σ)^4 ∂(ν : Measure State)) ≤ (2*(C*4+D))^4 := by
  have hD := (abs_nonneg _).trans h₁
  have h {a : ℝ} (f : SlopeField μ C a) (ha : |a| ≤ D) :
      eLpNorm (J i ∘ f.pull) 4 (ν : Measure State) ≤ ENNReal.ofReal (C*4+D) := by
    rw [eLpNorm_comp_measurePreserving (measurable_J i).aestronglyMeasurable (f.pull_preserving hν)]
    exact eLpNorm_J_le f.maximal hC (by rwa [slope_label hμ]) i

  have hi {a : ℝ} (f : SlopeField μ C a) (ha : |a| ≤ D) :
      Integrable (fun σ => J i (f.pull σ)) (ν : Measure State) := by
    have ht : MemLp (J i ∘ f.pull) 4 (ν : Measure State) :=
      lt_of_le_of_lt (h f ha) ENNReal.ofReal_lt_top
    exact ht.integrable (by norm_num)
  refine ⟨(hi up h₂).sub (hi lo h₁), ?_, ?_⟩
  · unfold gap
    rw [integral_sub (hi up h₂) (hi lo h₁), up.integral_pull_J hμ hν, lo.integral_pull_J hμ hν]
  have hb : eLpNorm (fun s => ‖lo.gap up i s‖) (ENNReal.ofReal 4) (ν : Measure State) ≤
      ENNReal.ofReal (2*(C*4+D)) := by
    rw [eLpNorm_norm _ (lo.measurable_gap up i).aestronglyMeasurable, two_mul,
      ENNReal.ofReal_add (by positivity) (by positivity)]
    norm_num
    exact (eLpNorm_sub_le (by norm_num : (1:ℝ≥0∞) ≤ 4)).trans (add_le_add (h up h₂) (h lo h₁))
  have he := integral_rpow_of_bound (by norm_num : (1:ℝ) ≤ 4) (by positivity) (fun s => norm_nonneg _) hb
  norm_cast at he
  simpa [Real.norm_eq_abs, show ∀ t : ℝ, |t|^4 = t^4 from fun t => by
    rw [show (4:ℕ) = 2*2 by decide, pow_mul, sq_abs, pow_mul]] using he

end SlopeField
end LPP.Profile
