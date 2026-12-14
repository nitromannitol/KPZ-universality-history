module

public import LPP.Layer.Grid
public import LPP.Layer.GridSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Counting grid cells and paying for the union bound, p. 88 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open LowerTail Slab Growth Frequency Real
open scoped Classical

variable {Ω : Type*} [MeasurableSpace Ω] {r q c C K z : ℝ}

theorem log_threshold (hc : 0 < c) (hz : 1 ≤ z) (hr : 1 ≤ r) (l : ℤ) :
    exp (-c * (4/c*z*log ((2+|(l:ℝ)|)^2*r))) ≤
      exp (-log 2*z) * stripWeight l / r^3 := by
  have hr' := zero_lt_one.trans_le hr
  have h₂ : (2:ℝ) ≤ (2+|(l:ℝ)|)^2 := by nlinarith [abs_nonneg (l:ℝ)]
  have h₁ := log_le_log (by norm_num : (0:ℝ) < 2) h₂
  have h₀ : 0 < log 2 := log_pos (by norm_num)
  have h₃ := log_nonneg hr
  have hz' := zero_lt_one.trans_le hz
  have ht := mul_le_mul_of_nonneg_right h₁ hz'.le
  have hu := le_mul_of_one_le_right (h₀.trans_le h₁).le hz
  have hv := le_mul_of_one_le_right h₃ hz
  unfold stripWeight
  rw [← log_le_log_iff (by positivity) (by positivity),log_exp,log_div (by positivity)
    (by positivity),log_mul (by positivity) hr'.ne',log_mul (by positivity) (by positivity),log_exp,log_div one_ne_zero
    (by positivity),log_one,log_pow r]
  rw [← mul_assoc,← mul_assoc,show -c*(4/c) = -4 by field_simp]
  push_cast
  linarith only [ht,hu,hv,h₀,h₁,h₃]

theorem cell_sum (ξ : Measure Ω) [IsProbabilityMeasure ξ]
    (hc : 0 < c) (hC : 0 < C) (hK : 0 < K) (hz : 1 ≤ z) (hr : 1 ≤ r)
    (hq : 0 ≤ q) (hqr : q ≤ K*r) (l : ℤ) (E : ℕ → ℕ → Set Ω)
    (hE : ∀ i j : ℕ, ξ.real (E i j) ≤ C * exp (-c * (4/c*z*log ((2+|(l:ℝ)|)^2*r)))) :
    ξ.real (⋃ i ∈ grid r, ⋃ j ∈ grid q, E i j) ≤
      2*(K+1)*C*exp (-log 2*z) * r⁻¹ * stripWeight l := by
  have hr' := zero_lt_one.trans_le hr
  let A := C * (exp (-log 2*z) * stripWeight l / r^3)
  have hA : 0 < A := mul_pos hC (div_pos
    (mul_pos (exp_pos _) (stripWeight_pos l)) (by positivity))
  have h₁ : ((grid r).card:ℝ) ≤ 2*r := (grid_card hr'.le).trans (by linarith)
  have h₂ : ((grid q).card:ℝ) ≤ (K+1)*r := (grid_card hq).trans (by linarith)
  have hcell (i j : ℕ) : ξ.real (E i j) ≤ A :=
    (hE i j).trans (mul_le_mul_of_nonneg_left (log_threshold hc hz hr l) hC.le)
  have hrow (i : ℕ) : ξ.real (⋃ j ∈ grid q, E i j) ≤ (K+1)*r * A := by
    refine (measureReal_biUnion_finset_le _ _).trans
      ((Finset.sum_le_sum (fun j _ => hcell i j)).trans ?_)
    rw [Finset.sum_const,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right h₂ hA.le
  refine (measureReal_biUnion_finset_le _ (fun i => ⋃ j ∈ grid q, E i j)).trans
    ((Finset.sum_le_sum fun i _ => hrow i).trans ?_)
  rw [Finset.sum_const,nsmul_eq_mul]
  refine (mul_le_mul_of_nonneg_right h₁ (by positivity : 0 ≤ (K+1)*r*A)).trans_eq ?_
  unfold A
  field_simp

end LPP.Layer
