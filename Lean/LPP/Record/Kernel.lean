module

public import LPP.Record.Separated
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Summing a spatial covariance bound, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Real

/-- A bounded increasing primitive for a summable majorant. -/
private def primitive (w x : ℝ) : ℝ := x / (w+|x|)

private theorem primitive_bound {w : ℝ} (hw : 1 ≤ w) (x : ℝ) :
    |primitive w x| ≤ 1 := by
  have hp := zero_lt_one.trans_le hw
  unfold primitive
  rw [abs_div,abs_of_pos (show 0 < w+|x| by positivity),div_le_iff₀ (by positivity)]
  linarith only [hw]

private theorem primitive_step {w x : ℝ} (hw : 1 ≤ w) :
    1/(1+|x|/w)^2 ≤ 2*w*(primitive w (x+1) - primitive w x) := by
  have hp := zero_lt_one.trans_le hw
  have hd : primitive w (x+1) - primitive w x ≥ w / ((w+|x|)*(w+|x+1|)) := by
    unfold primitive
    have h : x*|x+1| ≤ (x+1)*|x| := by
      rcases le_total 0 x with hx | hx
      · rw [abs_of_nonneg hx, abs_of_nonneg (by linarith : 0 ≤ x+1)]
        exact le_of_eq (mul_comm ..)
      rcases le_total 0 (x+1) with hh | hh
      · exact (mul_nonpos_of_nonpos_of_nonneg hx (abs_nonneg _)).trans
          (mul_nonneg hh (abs_nonneg _))
      rw [abs_of_nonpos hx, abs_of_nonpos hh]
      exact le_of_eq (by ring)
    have h₁ : 0 < w+|x| := by positivity
    have h₂ : 0 < w+|x+1| := by positivity
    field_simp
    linarith only [h]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hd (by positivity))
  have h : w+|x+1| ≤ 2*(w+|x|) := by
    have ht := abs_add_le x 1
    rw [abs_one] at ht
    linarith only [ht,abs_nonneg x,hw]
  rw [show 1+|x|/w = (w+|x|)/w by field_simp]
  have h₁ : 0 < w+|x| := by positivity
  have h₂ : 0 < w+|x+1| := by positivity
  field_simp
  linarith only [h]

theorem kernel_sum {w : ℝ} (hw : 1 ≤ w) (x : ℝ) (M : ℕ) :
    (∑ n ∈ Finset.range M, 1/(1+|x-n|/w)^2) ≤ 4*w := by
  have hp := zero_lt_one.trans_le hw
  let f := fun n : ℕ => primitive w ((n:ℝ)-x)
  calc
    _ ≤ ∑ n ∈ Finset.range M, 2*w*(f (n+1)-f n) := by
      apply Finset.sum_le_sum
      intro n _
      unfold f
      rw [Nat.cast_succ,show (n:ℝ)+1-x = n-x+1 by ring,abs_sub_comm]
      exact primitive_step hw
    _ = 2*w*(f M - f 0) := by rw [← Finset.mul_sum,Finset.sum_range_sub]
    _ ≤ 4*w := by
      have hu : f M ≤ 1 := (abs_le.mp (primitive_bound hw _)).2
      have hl : -1 ≤ f 0 := (abs_le.mp (primitive_bound hw _)).1
      nlinarith only [hp,hu,hl]

/-- For large distances the square root of the bad-event probability
is at most a constant times the inverse square of the distance. -/
theorem eventually_small_tail {c χ : ℝ} (hc : 0 < c) (hχ : 0 < χ) :
    ∃ L₀ : ℝ, 1 ≤ L₀ ∧ ∀ L ≥ L₀, L^2 * √(exp (-c * L^χ)) ≤ 1 := by
  have ht := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (2/χ) (c/2) (half_pos hc)).comp
    (tendsto_rpow_atTop hχ)
  obtain ⟨u,hu⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds zero_lt_one))
  refine ⟨max 1 u,le_max_left ..,?_⟩
  intro L hL
  have hp := zero_lt_one.trans_le ((le_max_left ..).trans hL)
  have h := (hu L ((le_max_right ..).trans hL)).le
  simp only [Function.comp_apply,← Real.rpow_mul hp.le,mul_div_cancel₀ _ hχ.ne',Real.rpow_two] at h
  rw [Real.sqrt_eq_rpow,← Real.exp_mul,show -c*L^χ*(1/2) = -(c/2)*L^χ by ring]
  exact h

end LPP.Record
