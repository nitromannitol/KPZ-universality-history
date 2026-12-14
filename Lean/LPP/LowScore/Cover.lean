module

public import LPP.LowScore.Count
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Counting the covering rectangles and bounding their combined probability -/

@[expose] public section
noncomputable section

namespace LPP.LowScore
variable {w W q : ℕ} {C P R D M a : ℝ}

/-- The horizontal sections on each of q slabs can be covered by k
blocks, each with w consecutive possible starting columns. -/
theorem cover_size (hW : 0 < W) (hR : 1 ≤ R)
    (hM : 1 ≤ M) (hD : 0 < D) (hcomp : (W:ℝ) ≤ M*w) (hq : (q:ℝ) ≤ M) :
    ∃ N k : ℕ, 2*(D*R*W)+1 ≤ (N:ℝ) ∧ N < k*w ∧ (↑(k*q):ℝ) ≤ (2*D+4)*R*M^2 := by
  let N := ⌈2*(D*R*W)+1⌉₊
  let k := ⌈(2*D+3)*R*M⌉₊
  have hr := zero_lt_one.trans_le hR
  have hm := zero_lt_one.trans_le hM
  have hrm := one_le_mul_of_one_le_of_one_le hR hM
  have hrw := one_le_mul_of_one_le_of_one_le hR
    (show (1:ℝ) ≤ W by exact_mod_cast hW)
  have hn : (N:ℝ) < 2*(D*R*W)+1+1 := Nat.ceil_lt_add_one (by positivity)
  have hk : (2*D+3)*R*M ≤ (k:ℝ) := Nat.le_ceil _
  have hk' : (k:ℝ) < (2*D+3)*R*M+1 := Nat.ceil_lt_add_one (by positivity)
  refine ⟨N,k,Nat.le_ceil _,?_,?_⟩
  · have h₁ := mul_le_mul_of_nonneg_left hcomp (show 0 ≤ (2*D+3)*R by positivity)
    have h₂ := mul_le_mul_of_nonneg_right hk (Nat.cast_nonneg w)
    have h₃ : (N:ℝ) < (k:ℝ)*w := by linarith only [hn,h₁,h₂,hrw]
    exact_mod_cast h₃
  · have h₁ : (k:ℝ) ≤ (2*D+4)*R*M := by linarith only [hk',hrm]
    rw [Nat.cast_mul]
    exact (mul_le_mul h₁ hq (Nat.cast_nonneg _) (by positivity)).trans_eq (by ring)

theorem cover_probability (hR : 1 ≤ R) (hP : 1 ≤ P) (ha : 0 < a)
    {n : ℕ} (hn : (n:ℝ) ≤ (2*D+4)*R*(C*R^P)^2) :
    Real.exp (-(Real.log 2 + (2*D+4)*C^2*|Real.log a|)*R^(1+2*P)) ≤ 1/2 * a^n := by
  have hr := zero_lt_one.trans_le hR
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hpow := Real.one_le_rpow hR (by linarith only [hP] : 0 ≤ 1+2*P)
  have hp : R^(1+2*P) = R*(R^P)^2 := by
    rw [Real.rpow_add hr,Real.rpow_one,mul_comm (2:ℝ) P,Real.rpow_mul hr.le,Real.rpow_two]
  rw [← Real.log_le_log_iff (by positivity) (by positivity), Real.log_exp,
    Real.log_mul (by norm_num) (by positivity),Real.log_div (by norm_num) (by norm_num),
    Real.log_one,Real.log_pow]
  have h₁ := le_mul_of_one_le_right hlog.le hpow
  have h₂ := mul_le_mul_of_nonneg_right hn (abs_nonneg (Real.log a))
  have h₃ := mul_le_mul_of_nonneg_left (neg_le_abs (Real.log a)) (Nat.cast_nonneg n)
  rw [hp] at h₁ ⊢
  linarith only [h₁,h₂,h₃]

end LPP.LowScore
