module

public import LPP.RewardScale.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Absorbing the initial coordinate in the shorter-scale logarithm -/

@[expose] public section
noncomputable section
open Set Real

namespace LPP.RewardScale

private theorem log_aux {N Q L C X γ t : ℝ} (hN : 1 ≤ N)
    (hQ : 0 ≤ Q) (hq : Q ≤ C*N) (hL : 0 < L) (hl : L ≤ C*X)
    (hC : 1 ≤ C) (hX : 1 ≤ X) (hγ : γ ∈ Ioc (0:ℝ) 1) (ht : 0 ≤ t) :
    log (2+Q*t) ≤ (2+C^2)*(X+1+log N+|log γ|) + γ*t/L := by
  have hN' := zero_lt_one.trans_le hN
  have hX' := zero_lt_one.trans_le hX
  have hC' := zero_lt_one.trans_le hC
  have hγ' := hγ.1
  have hl' := mul_le_mul hq hl hL.le (by positivity)
  have hnx := one_le_mul_of_one_le_of_one_le hN hX
  have hb : 2+Q*L/γ ≤ (2+C^2)*N*X/γ := by
    rw [show 2+Q*L/γ = (2*γ+Q*L)/γ by field_simp, div_le_div_iff_of_pos_right hγ']
    nlinarith only [hl',hγ.2,hnx]
  have he : 2 + Q*t ≤ (2+Q*L/γ)*(1+γ*t/L) := by
    rw [mul_add,mul_one,add_mul,show Q*L/γ*(γ*t/L) = Q*t by field_simp]
    linarith only [show 0 ≤ Q*L/γ by positivity,show 0 ≤ 2*(γ*t/L) by positivity]
  refine (log_le_log (by positivity) (he.trans
    (mul_le_mul_of_nonneg_right hb (by positivity)))).trans ?_
  rw [log_mul (by positivity) (by positivity),log_div (by positivity) hγ'.ne',
    log_mul (by positivity) hX'.ne',log_mul (by positivity) hN'.ne']
  have hw := log_le_sub_one_of_pos (by positivity : 0 < 1+γ*t/L)
  refine add_le_add ?_ (by linarith only [hw])
  have hy : 1 ≤ X+1+log N+|log γ| := by
    linarith only [hX,log_nonneg hN,abs_nonneg (log γ)]
  have hsq := le_mul_of_one_le_right (sq_nonneg C) hy
  linarith only [hX,log_nonneg hN,abs_nonneg (log γ),neg_le_abs (log γ),hsq,
    log_le_sub_one_of_pos hX',log_le_sub_one_of_pos (by positivity : 0 < 2+C^2)]

/-- The same multiplier X works for all penalties γ.  Put the parameter
rX inside the logarithmic majorant and use log(1+x) ≤ x. -/
theorem log_change {N Q r C X γ t : ℝ} (hN : 1 ≤ N)
    (hQ : 0 ≤ Q) (hq : Q ≤ C*N) (hr : 0 < r) (hl : r ≤ C)
    (hC : 1 ≤ C) (hX : 1 ≤ X) (hγ : γ ∈ Ioc (0:ℝ) 1) (ht : 0 ≤ t) :
    r*X*log (2+Q*t) ≤ (2+C^2)*r*(X+1+log N+|log γ|)^2 + γ*t := by
  have hX' := zero_lt_one.trans_le hX
  have hL := mul_pos hr hX'
  have h := log_aux hN hQ hq hL (mul_le_mul_of_nonneg_right hl hX'.le) hC hX hγ ht
  let Y := X+1+log N+|log γ|
  have hy : X ≤ Y := by dsimp [Y]; linarith only [log_nonneg hN,abs_nonneg (log γ)]
  refine (mul_le_mul_of_nonneg_left h hL.le).trans ?_
  rw [mul_add,mul_div_cancel₀ _ hL.ne']
  refine add_le_add_left ?_ _
  calc
    _ = (2+C^2)*r*(X*Y) := by unfold Y; ring
    _ ≤ (2+C^2)*r*Y^2 := mul_le_mul_of_nonneg_left
      (by rw [sq]; exact mul_le_mul_of_nonneg_right hy (hX'.le.trans hy)) (by positivity)

end LPP.RewardScale
