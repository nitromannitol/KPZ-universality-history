module

public import LPP.Frequency.RecordPowerBasic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # A common exponent for three of the dyadic estimates in (6.20) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

theorem dyadic_decay_mono {m j : ℕ} (hmj : m ≤ j) {d e : ℝ} (h : d ≤ e) :
    (2:ℝ)^(-e*((j:ℝ)-m)) ≤ (2:ℝ)^(-d*((j:ℝ)-m)) :=
  Real.rpow_le_rpow_of_exponent_le (by norm_num)
    (mul_le_mul_of_nonneg_right (neg_le_neg h) (sub_nonneg.mpr (Nat.cast_le.mpr hmj)))

/-- Both cost bounds and the upper width bound in (6.20).
The lower width bound uses the sublevel growth argument on p. 84. -/
theorem record_power (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ κ c C : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ}, IsRecord μ p (dyadic_pos j) α B →
        ∀ m : ℕ, m ≤ j →
          c * (2:ℝ)^(-(1-κ)*((j:ℝ)-m)) ≤ F μ p m / F μ p j ∧
          F μ p m / F μ p j ≤ C * (2:ℝ)^(-κ*((j:ℝ)-m)) ∧
          W μ p m / W μ p j ≤ C * (2:ℝ)^(-κ*((j:ℝ)-m)) := by
  obtain ⟨η,c,hη,hc,hl⟩ := dyadic_cost_lower hμ hp₀ hI
  obtain ⟨d,C,hd,hC,hu⟩ := dyadic_record_upper hμ hp₀ hI hα hB
  let κ := min (1/8:ℝ) (min η (d*α))
  have hκ : κ ∈ Ioo (0:ℝ) (1/4) := by
    have he := hη.1
    have ha := hα.1
    exact ⟨by unfold κ; positivity, lt_of_le_of_lt (min_le_left ..) (by norm_num)⟩
  have hκη : κ ≤ η := (min_le_right ..).trans (min_le_left ..)
  have hκα : κ ≤ d*α := (min_le_right ..).trans (min_le_right ..)
  have hκd : κ ≤ d := hκα.trans (mul_le_of_le_one_right hd.le hα.2.le)
  refine ⟨κ,c,C,hκ,hc,hC,?_⟩
  intro p hp j hrec m hm
  obtain ⟨hf,hw⟩ := hu p hp hrec m hm
  exact ⟨(mul_le_mul_of_nonneg_left (dyadic_decay_mono hm (sub_le_sub_left hκη 1))
    hc.le).trans (hl p hp m j hm), hf.trans (mul_le_mul_of_nonneg_left
      (dyadic_decay_mono hm hκα) hC.le), hw.trans (mul_le_mul_of_nonneg_left
      (dyadic_decay_mono hm hκd) hC.le)⟩

end LPP.Frequency
