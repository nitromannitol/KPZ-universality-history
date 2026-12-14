module

public import LPP.Slab.ScaleHeight
public import LPP.Density.Scales
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The square-root bounds in (6.2), p. 71 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

private theorem log_bound {n C m : ℝ} (hC : 1 ≤ C) (hn : 1 ≤ n) (hm : 0 < m)
    (h : m ≤ C * n^2) :
    Real.log (2 + m) ≤ (Real.log C / Real.log 2 + 2) * Real.log (2 + n) := by
  have hn' := zero_lt_one.trans_le hn
  have hC' := zero_lt_one.trans_le hC
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl' := Real.log_nonneg hC
  have hs : Real.log 2 ≤ Real.log (2+n) := Real.log_le_log (by norm_num) (by linarith)
  have hu := mul_le_mul_of_nonneg_left hs (div_nonneg hl' hl.le)
  rw [div_mul_cancel₀ _ hl.ne'] at hu
  have hg : 2 + m ≤ C * (2+n)^2 := by
    nlinarith only [h,hC,mul_pos hC' hn']
  refine (Real.log_le_log (by positivity) hg).trans ?_
  rw [Real.log_mul hC'.ne' (by positivity), Real.log_pow, Nat.cast_ofNat, add_mul]
  linarith only [hu]

/-- The right-hand pair of estimates in (6.2). -/
theorem Λ_bounds (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ n : ℝ, 1 ≤ n →
      c * Real.sqrt n / Real.log (2+n)^27 ≤ Λ μ p n ∧ Λ μ p n ≤ C * Real.sqrt n := by
  obtain ⟨c,C,hc,hC,hh⟩ := Density.width_scale_bounds hμ hp₀ hI
  obtain ⟨B,hB,h⟩ := height_bounds hμ hp₀ hI
  let D := Real.log B / Real.log 2 + 2
  have hB' := zero_lt_one.trans_le hB
  have hD : 0 < D := add_pos_of_nonneg_of_pos
    (div_nonneg (Real.log_nonneg hB) (Real.log_pos (by norm_num)).le) (by norm_num)
  refine ⟨c/D^27,C * Real.sqrt B,by positivity,by positivity,?_⟩
  intro p hp n hn
  obtain ⟨hm,hl,hu⟩ := h p hp n hn
  obtain ⟨hl',hu'⟩ := hh p hp (height_pos μ p n)
  have hpos : (0:ℝ) < height μ p n := Int.cast_pos.mpr (height_pos μ p n)
  have hlog : 0 < Real.log (2+(height μ p n:ℝ)) := Real.log_pos (by linarith)
  constructor
  · refine le_trans ?_ hl'
    rw [div_mul_eq_mul_div, ← div_mul_eq_div_div]
    have hb := pow_le_pow_left₀ hlog.le (log_bound hB hn hpos hm) 27
    rw [mul_pow] at hb
    exact div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hl) hc.le)
      (by positivity) hb
  · rw [mul_assoc, ← Real.sqrt_mul hB'.le]
    exact hu'.trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hu) hC.le)

end LPP.Slab
