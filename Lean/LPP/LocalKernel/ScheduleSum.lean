module

public import LPP.LocalKernel.ScheduleSize
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Summing first-success costs and the final failure term, p. 95 -/

@[expose] public section
noncomputable section

namespace LPP.LocalKernel.Schedule

variable {s t T : ℤ} {K R : ℝ} {J i : ℕ}

theorem ratio (hT : 0 < T) (hst : s ≤ t) (ht : t-s ≤ T) (i : ℕ) :
    0 ≤ (length s t i:ℝ)/T ∧ (length s t i:ℝ)/T ≤ 1/(2:ℝ)^(i+1) := by
  have hp : (0:ℝ) < T := Int.cast_pos.mpr hT
  have hs := sub_nonneg.mpr (Int.cast_le.mpr hst : (s:ℝ) ≤ t)
  have hl : 0 ≤ length s t i := Int.floor_nonneg.mpr (by positivity)
  refine ⟨div_nonneg (Int.cast_nonneg hl) hp.le,?_⟩
  rw [div_le_div_iff₀ hp (by positivity),one_mul]
  exact ((le_div_iff₀ (by positivity)).mp (length_upper s t i)).trans
    (by exact_mod_cast ht)

private theorem cancel_powers {b y : ℝ} (hb : 0 < b) (hy : 1 ≤ y) (K : ℝ) :
    (b*y)^K*(1/y)^(K+10) ≤ b^K*(1/y) := by
  have hy' := zero_lt_one.trans_le hy
  rw [Real.mul_rpow hb.le hy'.le,one_div,Real.inv_rpow hy'.le,mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  rw [← div_eq_mul_inv,← one_div,div_le_div_iff₀ (by positivity) hy',one_mul,
    ← Real.rpow_add_one hy'.ne']
  exact Real.rpow_le_rpow_of_exponent_le hy (by linarith)

theorem term (hK : 1 ≤ K) (hR : 2 ≤ R) (hT : 0 < T) (hst : s ≤ t)
    (ht : t-s ≤ T) (i : ℕ) :
    (radius R i)^K*(if i = 0 then 1 else ((length s t (i-1):ℝ)/T)^(K+10)) ≤
      (4*R)^K*(1/(2:ℝ)^i) := by
  have hr : 0 < R := by linarith
  refine le_trans ?_ (cancel_powers (by positivity : 0 < 4*R) (one_le_pow₀ (by norm_num)) K)
  unfold radius
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  cases i with
  | zero => simp
  | succ i =>
    simp only [Nat.succ_ne_zero,ite_false,Nat.add_sub_cancel]
    exact Real.rpow_le_rpow (ratio hT hst ht i).1 (ratio hT hst ht i).2 (by linarith)

private theorem geometric (J : ℕ) :
    (∑ i ∈ Finset.range J, 1/(2:ℝ)^i) ≤ 2 := by
  have he : (∑ i ∈ Finset.range J, 1/(2:ℝ)^i) + 2/(2:ℝ)^J = 2 := by
    induction J with
    | zero => norm_num
    | succ J ih =>
      rw [Finset.sum_range_succ,pow_succ,← div_div]
      rw [add_assoc,show 1/(2:ℝ)^J + 2/(2:ℝ)^J/2 = 2/(2:ℝ)^J by ring]
      exact ih
  exact (le_add_of_nonneg_right (by positivity)).trans_eq he

theorem first_sum (hK : 1 ≤ K) (hR : 2 ≤ R) (hT : 0 < T) (hst : s ≤ t)
    (ht : t-s ≤ T) (J : ℕ) :
    (∑ i ∈ Finset.range J, (radius R i)^K*
      (if i = 0 then 1 else ((length s t (i-1):ℝ)/T)^(K+10))) ≤ (4*R)^K*2 := by
  have hr : 0 < R := by linarith
  refine (Finset.sum_le_sum (fun i _ => term hK hR hT hst ht i)).trans ?_
  rw [← Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left (geometric J) (by positivity)

theorem last_bound (hK : 1 ≤ K) (hT : 0 < T) (hst : s ≤ t)
    (ht : t-s ≤ T) (hJ : 2 ≤ J) (hlarge : (T:ℝ) < 4*((2:ℝ)^J)^2) :
    (T:ℝ)^2*((length s t (J-1):ℝ)/T)^(K+10) ≤ 16 := by
  have hp : (0:ℝ) < T := Int.cast_pos.mpr hT
  obtain ⟨hl,hu⟩ := ratio hT hst ht (J-1)
  rw [Nat.sub_add_cancel (by omega : 1 ≤ J)] at hu
  refine (mul_le_mul (pow_le_pow_left₀ hp.le hlarge.le 2)
    (Real.rpow_le_rpow hl hu (by linarith : 0 ≤ K+10)) (by positivity) (by positivity)).trans ?_
  have hx := one_le_pow₀ (show (1:ℝ) ≤ 2 by norm_num) (n := J)
  have hh := Real.rpow_le_rpow_of_exponent_le hx (by linarith : (4:ℝ) ≤ K+10)
  rw [Real.rpow_ofNat] at hh
  rw [one_div,Real.inv_rpow (by positivity),← div_eq_mul_inv,div_le_iff₀ (by positivity)]
  exact le_trans (le_of_eq (by ring)) (mul_le_mul_of_nonneg_left hh (by norm_num : (0:ℝ) ≤ 16))

end LPP.LocalKernel.Schedule
