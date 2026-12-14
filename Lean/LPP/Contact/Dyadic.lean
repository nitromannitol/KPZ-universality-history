module

public import LPP.Frequency.Gap
public import LPP.Contact.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Sublinear width growth at dyadic heights, (6.22), p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Contact
open Frequency Slab LowerTail

/-- The lower width estimate in (6.20) on dyadic records. -/
def RecordLower (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ : ℝ) : Prop :=
  ∀ {α B : ℝ}, α ∈ Ioo (0:ℝ) 1 → 1 ≤ B →
    ∃ κ c : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ}, IsRecord μ p (dyadic_pos j) α B →
        ∀ m : ℕ, m ≤ j → c * (2:ℝ)^(-(1-κ)*((j:ℝ)-m)) ≤ W μ p m / W μ p j

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- The additive constant allows us to keep the small indices. -/
private theorem last_lower (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) {a : ℝ} (ha : a ∈ Ioo (0:ℝ) (1/3)) :
    ∃ L : ℝ, ∀ p ∈ Icc p₀ p₁, ∀ m : ℕ,
      (m:ℝ)/2 ≤ (lastIndex μ p a m:ℝ) + L := by
  obtain ⟨D,hD,h⟩ := gap_log hμ hp₀ hI ha
  refine ⟨D*Real.log (2*D) + 1,?_⟩
  intro p hp m
  have h₁ := h p hp m
  rw [gap_cast] at h₁
  have h₂ := Real.log_le_sub_one_of_pos (show 0 < (2+(m:ℝ))/(2*D) by positivity)
  rw [Real.log_div (by positivity) (by positivity)] at h₂
  have h₃ := mul_le_mul_of_nonneg_left h₂ hD.le
  have he : D*((2+(m:ℝ))/(2*D)) = (2+(m:ℝ))/2 := by field_simp
  linarith only [hD,h₁,h₃,he]

private theorem combine_width {w f C c D L κ : ℝ} {j m : ℕ} (hc : 0 < c)
    (hC : 0 < C) (hD : 0 < D) (hκ : 0 < κ) (hj : (m:ℝ)/2 ≤ j+L)
    (hw : 0 < w) (hl : c * (2:ℝ)^(-(1-κ)*j) ≤ D / w)
    (hf : f ≤ C * (2:ℝ)^((m:ℝ)-j) * w) :
    f ≤ (C * (D/c) * (2:ℝ)^(κ*L)) * ((2:ℝ)^m)^(1-κ/2) := by
  have hu : w ≤ (D/c) * (2:ℝ)^((1-κ)*j) := by
    rw [neg_mul,Real.rpow_neg (by norm_num),← div_eq_mul_inv,
      div_le_div_iff₀ (by positivity) hw] at hl
    rw [div_mul_eq_mul_div, le_div_iff₀' hc]
    exact hl
  refine hf.trans ((mul_le_mul_of_nonneg_left hu (by positivity)).trans ?_)
  calc
    _ = C * (D/c) * (2:ℝ)^(((m:ℝ)-j) + (1-κ)*j) := by
      rw [Real.rpow_add (by norm_num : (0:ℝ) < 2)]
      ring
    _ ≤ C * (D/c) * (2:ℝ)^(κ*L + (m:ℝ)*(1-κ/2)) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      apply Real.rpow_le_rpow_of_exponent_le (by norm_num)
      linarith only [mul_le_mul_of_nonneg_left hj hκ.le]
    _ = _ := by rw [Real.rpow_add (by norm_num : (0:ℝ) < 2),
      Real.rpow_natCast_mul (by norm_num),← mul_assoc]

/-- At fixed a = 1/4 use (6.20) between zero and the last record, then
use (5.4) from that record through m. -/
theorem width_dyadic (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hrec : RecordLower μ p₀ p₁) :
    ∃ ω K : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < K ∧
      ∀ p ∈ Icc p₀ p₁, ∀ m : ℕ, W μ p m ≤ K * ((2:ℝ)^m)^(1-ω) := by
  let a : ℝ := 1/4
  have ha : a ∈ Ioo (0:ℝ) 1 := by unfold a; constructor <;> norm_num
  obtain ⟨L,hL⟩ := last_lower hμ hp₀ hI (a := a) (by unfold a; constructor <;> norm_num)
  obtain ⟨B,hB,hb⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨κ,c,hκ,hc,h⟩ := hrec ha hB
  obtain ⟨D,hD,hd⟩ := scales_linear hμ hp₀
  obtain ⟨C,hC,hu⟩ := Growth.width_linear_growth hμ hp₀ hI
  refine ⟨κ/2,C * (D/c) * (2:ℝ)^(κ*L),⟨half_pos hκ.1,by linarith only [hκ.2]⟩,
    by positivity,?_⟩
  intro p hp m
  let j := lastIndex μ p a m
  have h₀ : W μ p 0 ≤ D := by
    have h' := (hd p hp.1 (dyadic_pos 0)).2
    conv_rhs at h' => rw [pow_zero, Int.cast_one,mul_one]
    exact h'
  have hw := W_pos hμ (hp₀.trans_le hp.1) j
  have hr := hb p hp ⟨ha.1.le,ha.2.le⟩ (lastIndex_mem μ p a m)
  have hl := h p hp hr 0 (Nat.zero_le _)
  rw [Nat.cast_zero,sub_zero] at hl
  have hf := hu p hp (dyadic_pos j) (dyadic_pos m)
    (pow_le_pow_right₀ (by norm_num) (lastIndex_le μ p a m))
  rw [dyadic_ratio_eq] at hf
  exact combine_width hc hC hD hκ.1 (hL p hp m) hw
    (hl.trans (div_le_div_of_nonneg_right h₀ hw.le)) hf

end LPP.Contact
