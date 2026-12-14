module

public import LPP.Frequency.IndexBasic
public import LPP.Growth.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # Slope and cost per unit width at ordered heights, (6.16), p. 82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Growth LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- The ratio Δ(h) from (6.16). -/
def costPerWidth (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {h : ℤ} (hh : 0 < h) : ℝ :=
  costScale μ p hh / width μ p hh

private theorem scale_power_ratio {A a X x C r : ℝ} (hX : 0 < X) (hx : 0 < x)
    (h : A / a ≤ C * (X/x)^r) : A / X / (a / x) ≤ C * (x/X)^(1-r) := by
  have ht := div_pos hX hx
  rw [div_div_div_comm]
  refine (div_le_div_of_nonneg_right h ht.le).trans_eq ?_
  rw [mul_div_assoc,← Real.rpow_sub_one ht.ne',show r-1 = -(1-r) by linarith,
    Real.rpow_neg ht.le,← Real.inv_rpow ht.le,inv_div]

/-- Equation (6.16), with both exponents taken from (5.4). -/
theorem scale_ratios (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C D η β : ℝ, 0 < C ∧ 0 < D ∧ η ∈ Ioo (0:ℝ) 1 ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {h H : ℤ} (hh : 0 < h) (hH : 0 < H), h ≤ H →
        scaleSlope μ p hH / scaleSlope μ p hh ≤ C * ((h:ℝ)/H)^η ∧
        costPerWidth μ p hH / costPerWidth μ p hh ≤
          C * ((width μ p hh:ℝ) / width μ p hH)^(1-β) ∧
        C * ((width μ p hh:ℝ) / width μ p hH)^(1-β) ≤ D := by
  obtain ⟨c,C,η,β,hc,hC,hη,hβ,h⟩ := proposition_5_2 hμ hp₀ hI
  refine ⟨C,C*(c⁻¹)^(1-β),η,β,hC,by positivity,hη,hβ,?_⟩
  intro p hp m H hm hH hle
  have hp' := hp₀.trans_le hp.1
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw : 0 < (width μ p hm:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  obtain ⟨hlo,_,_,ha⟩ := h p hp hm hH hle
  have hs := scale_power_ratio (show 0 < (H:ℝ) from Int.cast_pos.mpr hH) (Int.cast_pos.mpr hm)
    (ha.trans (mul_le_mul_of_nonneg_left (min_le_left ..) hC.le))
  rw [sub_sub_cancel] at hs
  refine ⟨hs,scale_power_ratio hW hw
    (ha.trans (mul_le_mul_of_nonneg_left (min_le_right ..) hC.le)),?_⟩
  have hu := inv_anti₀ hc hlo
  rw [inv_div] at hu
  exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (by positivity) hu
    (sub_nonneg.mpr hβ.2.le)) hC.le

/-- Dyadic indices separated by b steps give disjoint doubled slope
intervals, uniformly over labels. -/
theorem dyadic_separation (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ b : ℕ, 0 < b ∧ ∀ p ∈ Icc p₀ p₁, ∀ u v : ℕ, u+b ≤ v →
      scaleSlope μ p (dyadic_pos v) ≤ scaleSlope μ p (dyadic_pos u) / 3 := by
  obtain ⟨C,_,η,_,hC,_,hη,_,hs⟩ := scale_ratios hμ hp₀ hI
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (3*C)
    (Real.one_lt_rpow (by norm_num : (1:ℝ) < 2) hη.1)
  refine ⟨n+1,Nat.succ_pos _,?_⟩
  intro p hp u v huv
  have hp' := hp₀.trans_le hp.1
  have h := (hs p hp (dyadic_pos u) (dyadic_pos v)
    (pow_le_pow_right₀ (by norm_num) (by omega))).1
  push_cast at h
  have hr : (2:ℝ)^u / 2^v ≤ ((2:ℝ)^n)⁻¹ := by
    rw [← one_div,div_le_div_iff₀ (by positivity) (by positivity),one_mul,← pow_add]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  have hb : C * (((2:ℝ)^n)⁻¹)^η ≤ 1/3 := by
    rw [Real.inv_rpow (by positivity),← Real.rpow_natCast_mul (by norm_num),
      mul_comm (n:ℝ),Real.rpow_mul_natCast (by norm_num),mul_inv_le_iff₀ (by positivity)]
    linarith only [hn]
  have he := h.trans ((mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (by positivity) hr hη.1.le) hC.le).trans hb)
  have hx := (div_le_iff₀ (scaleSlope_pos hμ hp' (dyadic_pos u))).mp he
  linarith only [hx]

end LPP.Frequency
