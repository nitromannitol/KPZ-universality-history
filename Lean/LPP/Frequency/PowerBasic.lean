module

public import LPP.Frequency.Rounding
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transporting the power inequalities to arbitrary heights, (6.20) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Frequency

private theorem ratio_le_rounded {x y a b K : ℝ}
    (hy : 0 < y) (ha : 0 < a) (hb : 0 < b)
    (h₁ : a ≤ K*x) (h₂ : y ≤ K*b) :
    a/b ≤ K^2 * (x/y) := by
  rw [← mul_div_assoc,div_le_div_iff₀ hb hy]
  exact (mul_le_mul h₁ h₂ hy.le (ha.le.trans h₁)).trans_eq (by ring)

private theorem power_le_twice {u v e : ℝ} (hu : 0 < u) (hv : 0 < v)
    (h : u ≤ 2*v) (he : e ∈ Icc (0:ℝ) 1) :
    u^e ≤ 2*v^e := by
  refine (rpow_le_rpow hu.le h he.1).trans ?_
  rw [mul_rpow (by norm_num) hv.le]
  exact mul_le_mul_of_nonneg_right ((rpow_le_rpow_of_exponent_le
    (by norm_num : 1 ≤ (2:ℝ)) he.2).trans_eq (rpow_one _)) (by positivity)

/-- Rounding each of the two heights changes each cost or width by at
most a factor K and the height ratio by at most a factor two. -/
theorem rounded_power {a b x y K t u c C κ : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hx : 0 < x) (hy : 0 < y)
    (hK : 0 < K) (hc : 0 < c) (hC : 0 < C) (hκ : κ ∈ Ioo (0:ℝ) (1/4))
    (ht : 0 < t) (hu : 0 < u) (hr : t ≤ 2*u ∧ u ≤ 2*t)
    (ha' : a ≤ K*x) (hb' : b ≤ K*y) (hx' : x ≤ K*a) (hy' : y ≤ K*b)
    (hl : c * t^(1-κ) ≤ x/y) (hh : x/y ≤ C*t^κ) :
    c / (2*K^2) * u^(1-κ) ≤ a/b ∧ a/b ≤ K^2*C*2 * u^κ := by
  have he : κ ∈ Icc (0:ℝ) 1 := ⟨hκ.1.le,by linarith only [hκ.2]⟩
  have he' : 1-κ ∈ Icc (0:ℝ) 1 := ⟨sub_nonneg.mpr he.2,sub_le_self _ he.1⟩
  constructor
  · rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
    calc
      _ ≤ c * (2 * t^(1-κ)) := mul_le_mul_of_nonneg_left (power_le_twice hu ht hr.2 he') hc.le
      _ = 2 * (c * t^(1-κ)) := by ring
      _ ≤ 2 * (K^2 * (a/b)) := mul_le_mul_of_nonneg_left
        (hl.trans (ratio_le_rounded hb hx hy hx' hb')) (by norm_num)
      _ = _ := by ring
  · refine (ratio_le_rounded hy ha hb ha' hy').trans ?_
    have hw := hh.trans (mul_le_mul_of_nonneg_left (power_le_twice ht hu hr.1 he) hC.le)
    exact (mul_le_mul_of_nonneg_left hw (sq_nonneg K)).trans_eq (by ring)

end LPP.Frequency
