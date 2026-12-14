module

public import LPP.HighPaths.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Absorbing the number of output intervals into the exponential tail -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.HighPaths
open Real

variable {b K : ℝ}

/-- Rounding the pigeonhole occupancy down to an integer and summing
over at most √k tests loses a constant and halves the rate. -/
theorem sqrt_exp (hb : 0 < b) (k : ℕ) :
    √(k:ℝ) * exp (-b*⌊√(k:ℝ)⌋₊) ≤
    (exp b / (b/2))*exp (-(b/2)*√(k:ℝ)) := by
  let x := √(k:ℝ)
  have h₁ : x ≤ exp (b/2*x)/(b/2) :=
    (le_div_iff₀' (half_pos hb)).mpr
      ((le_add_of_nonneg_right zero_le_one).trans (add_one_le_exp _))
  have h₂ : exp (-b*⌊x⌋₊) ≤ exp (b-b*x) :=
    exp_le_exp.mpr (by linarith only [mul_lt_mul_of_pos_left (Nat.lt_floor_add_one x) hb])
  refine (mul_le_mul h₁ h₂ (exp_pos _).le (by positivity)).trans ?_
  rw [div_mul_eq_mul_div (exp b),div_mul_eq_mul_div (exp (b/2*x)),← exp_add,← exp_add]
  exact le_of_eq (by unfold x; ring_nf)

theorem extend_tail (hb : 0 < b) (K : ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ k : ℕ, ∀ a : ℝ, a ≤ 1 →
      (K ≤ k → a ≤ √(k:ℝ) * exp (-b*⌊√(k:ℝ)⌋₊)) →
        a ≤ C*exp (-(b/2)*√(k:ℝ)) := by
  refine ⟨max (exp b/(b/2)) (exp (b/2*√K)),by positivity,?_⟩
  intro k a ha h
  rcases le_total K (k:ℝ) with hk|hk
  · exact (h hk).trans ((sqrt_exp hb k).trans
      (mul_le_mul_of_nonneg_right (le_max_left ..) (exp_pos _).le))
  refine ha.trans (le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right ..) (exp_pos _).le))
  rw [← exp_add,one_le_exp_iff]
  linarith only [mul_le_mul_of_nonneg_left (sqrt_le_sqrt hk) (half_pos hb).le]

end LPP.HighPaths
