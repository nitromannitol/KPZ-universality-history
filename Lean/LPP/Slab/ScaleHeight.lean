module

public import LPP.Slab.ScaleBasic
public import LPP.Growth.WidthRatioGrowth
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Height and width bounds at the first dyadic crossing, pp. 70–71 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- The crossing height is at most quadratic in the target width, and
the width at the crossing is comparable to its target. -/
theorem height_bounds (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ p ∈ Icc p₀ p₁, ∀ n : ℝ, 1 ≤ n →
      (height μ p n : ℝ) ≤ C * n^2 ∧ n ≤ (width μ p (height_pos μ p n) : ℝ) ∧
      (width μ p (height_pos μ p n) : ℝ) ≤ C * n := by
  obtain ⟨c,_,hc,_,hl⟩ := Directional.scale_estimates hμ hp₀ hI
  obtain ⟨_,B,_,hB,hb⟩ := LowerTail.scale_bounds hμ hp₀ hI
  obtain ⟨D,hD,hd⟩ := Growth.width_linear_growth hμ hp₀ hI
  let C := max (max 1 B) (max (2/c^2) (D*2))
  have hC : 1 ≤ C := (le_max_left ..).trans (le_max_left ..)
  refine ⟨C,hC,?_⟩
  intro p hp n hn
  have hn' := zero_lt_one.trans_le hn
  refine ⟨?_,le_width_height hμ (hp₀.trans_le hp.1) n,?_⟩
  · unfold height
    cases he : exponent μ p n with
    | zero => simpa using one_le_mul_of_one_le_of_one_le hC (one_le_pow₀ hn (n := 2))
    | succ j =>
      have hw : (width μ p (dyadic_pos j) : ℝ) < n :=
        width_lt_of_lt_exponent (by omega)
      have hs := pow_le_pow_left₀ (by positivity)
        ((hl p hp (dyadic_pos j)).2.trans hw.le) 2
      rw [mul_pow, Real.sq_sqrt (Int.cast_pos.mpr (dyadic_pos j)).le] at hs
      rw [pow_succ, Int.cast_mul, Int.cast_ofNat]
      refine le_trans ?_ (mul_le_mul_of_nonneg_right
        (show 2/c^2 ≤ C from (le_max_left ..).trans (le_max_right ..)) (sq_nonneg n))
      rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
      linarith only [hs]
  · change (width μ p (dyadic_pos (exponent μ p n)) : ℝ) ≤ C * n
    cases he : exponent μ p n with
    | zero =>
      have hw := (hb p hp (dyadic_pos 0) (dyadic_pos 0) le_rfl).2.2.2.1
      conv_rhs at hw => rw [pow_zero, Int.cast_one, mul_one]
      refine hw.trans ?_
      exact (show B ≤ C from (le_max_right ..).trans (le_max_left ..)).trans
        (le_mul_of_one_le_right (zero_lt_one.trans_le hC).le hn)
    | succ j =>
      have hw : (width μ p (dyadic_pos j) : ℝ) < n :=
        width_lt_of_lt_exponent (by omega)
      have hg := hd p hp (dyadic_pos j) (dyadic_pos (j+1))
        (pow_le_pow_right₀ (by norm_num) (by omega))
      have he' : (((2:ℤ)^(j+1) : ℤ) : ℝ) / ((2:ℤ)^j : ℤ) = 2 := by
        rw [pow_succ, Int.cast_mul, Int.cast_ofNat]
        field_simp
      rw [he'] at hg
      exact hg.trans (mul_le_mul (show D*2 ≤ C from (le_max_right ..).trans (le_max_right ..))
        hw.le (Nat.cast_nonneg _) (zero_lt_one.trans_le hC).le)

end LPP.Slab
