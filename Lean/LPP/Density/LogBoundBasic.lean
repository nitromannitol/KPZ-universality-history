module

public import LPP.Variance.Rate
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Balancing the two errors in the proof of (5.1), p. 62

For an auxiliary integer N ≥ k, take the time horizon T = N^P. The radius
is the ceiling of ((2P+1)/c) log N, which leaves a factor 1/N after
multiplying the exponential error by T². The upper bound on this radius
retains exactly the eighteenth power of the logarithm.
-/

@[expose] public section
noncomputable section
open Filter

namespace LPP.Density

variable {N k P R : ℕ} {C c D : ℝ}

theorem time_error_le (hC : 0 < C) (hN : 0 < N) (hk : k ≤ N) (P : ℕ) (γ : ℝ) :
    C*k*(((N^P : ℕ):ℝ)^(-γ)) ≤ C*(N:ℝ)^(-((P:ℝ)*γ-1)) := by
  have hn : 0 < (N:ℝ) := Nat.cast_pos.mpr hN
  rw [Nat.cast_pow,← Real.rpow_natCast_mul hn.le]
  refine (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hk) hC.le) (by positivity)).trans_eq ?_
  rw [mul_assoc]
  rw [show -((P:ℝ)*γ-1) = 1 + P*(-γ) by ring, Real.rpow_add hn,Real.rpow_one]

theorem exponential_error_le (hc : 0 < c) (hN : 0 < N)
    (hCN : 8*C ≤ N) (hR : ((2*(P:ℝ)+1)/c) * Real.log N ≤ R) :
    C*((N^P : ℕ):ℝ)^2 * Real.exp (-c*R) ≤ 1/8 := by
  have hn : 0 < (N:ℝ) := Nat.cast_pos.mpr hN
  have h : (2*(P:ℝ)+1)*Real.log N ≤ c*R := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hR hc.le)
    rw [← mul_assoc,mul_div_cancel₀ _ hc.ne']
  have he : (N:ℝ)*((N:ℝ)^P)^2 ≤ Real.exp (c*R) := by
    refine le_trans ?_ (Real.exp_le_exp.mpr h)
    rw [show (2*(P:ℝ)+1)*Real.log N = Real.log N +
      (P:ℝ)*Real.log N + (P:ℝ)*Real.log N by ring,
      Real.exp_add,Real.exp_add,Real.exp_nat_mul,Real.exp_log hn,sq,mul_assoc]
  rw [Nat.cast_pow,neg_mul,Real.exp_neg,← div_eq_mul_inv,
    div_le_div_iff₀ (Real.exp_pos _) (by norm_num : (0:ℝ) < 8),one_mul]
  refine le_trans ?_ he
  rw [mul_comm _ (8:ℝ),← mul_assoc]
  exact mul_le_mul_of_nonneg_right hCN (sq_nonneg _)

theorem boost_lower (hC : 0 < C) (hD : 0 < D) (hR : 0 < R)
    (hb : (R:ℝ) ≤ D * Real.log (2+(N:ℝ))) (c₀ : ℝ) :
    8*C * (((c₀/8)^2 / (8*C*D^18)) / Real.log (2+(N:ℝ))^18) ≤
      ((c₀/8)*(R:ℝ)^(-9:ℝ))^2 := by
  have hl : 0 < Real.log (2+(N:ℝ)) :=
    Real.log_pos (by linarith only [Nat.cast_nonneg (α := ℝ) N])
  have hr : 0 < (R:ℝ) := Nat.cast_pos.mpr hR
  rw [mul_pow, ← Real.rpow_mul_natCast hr.le,
    show (-9:ℝ)*((2:ℕ):ℝ) = -((18:ℕ):ℝ) by norm_num,
    Real.rpow_neg hr.le,Real.rpow_natCast, ← div_eq_mul_inv]
  refine le_trans ?_ (div_le_div_of_nonneg_left (sq_nonneg (c₀/8))
    (pow_pos hr 18) (pow_le_pow_left₀ hr.le hb 18))
  rw [mul_pow]
  apply le_of_eq
  field_simp

theorem absorb_log_errors {q b B t e : ℝ} (hC : 0 < C)
    (h : B^2/2 ≤ C*q + t + C*B^2*e)
    (ht : t ≤ C*b) (he : C*e ≤ 1/8) (hb : 8*C*b ≤ B^2) : b ≤ q := by
  have h' := mul_le_mul_of_nonneg_left he (sq_nonneg B)
  exact le_of_mul_le_mul_left (by linarith only [h,h',ht,hb,sq_nonneg B] : C*b ≤ C*q) hC

end LPP.Density
