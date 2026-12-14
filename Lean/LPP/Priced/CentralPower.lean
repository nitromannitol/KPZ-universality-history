module

public import LPP.Priced.Lower
public import LPP.Layer.Prescribed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Polynomial upper bound for the CDF increments on the central range, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail Shape Directional Contact Layer Slab
open scoped Classical


open Real

variable {P Q C N R V c a b T : ℝ}

theorem central_size (hP : 1 ≤ P) (hC : 1 ≤ C) (hR : 2 ≤ R)
    (ht : C*R^P ≤ T) (hu : (C*2^P)^2 ≤ T) (ha : -(T^(1/(2*P))) ≤ a) :
    C*(max R (1-a))^P ≤ T := by
  have hp := zero_lt_one.trans_le hP
  have hc := zero_lt_one.trans_le hC
  have hr := one_le_two.trans hR
  have ht' := (one_le_mul_of_one_le_of_one_le hC (one_le_rpow hr hp.le)).trans ht
  have h₁ := zero_lt_one.trans_le ht'
  have h₂ := one_le_rpow ht' (by positivity : 0 ≤ 1/(2*P))
  rcases le_total (1-a) R with h | h
  · rwa [max_eq_left h]
  rw [max_eq_right h]
  refine le_trans (mul_le_mul_of_nonneg_left (rpow_le_rpow
    ((zero_le_one.trans hr).trans h) (show 1-a ≤ 2*T^(1/(2*P)) by linarith) hp.le)
    hc.le) ?_
  rw [mul_rpow (by norm_num : (0:ℝ) ≤ 2) (by positivity),← mul_assoc,
    ← rpow_mul h₁.le,show 1/(2*P)*P = 1/2 by field_simp,← sqrt_eq_rpow]
  have hs : C*2^P ≤ √T := (le_sqrt (by positivity) h₁.le).mpr hu
  exact (mul_le_mul_of_nonneg_right hs (sqrt_nonneg _)).trans (mul_self_sqrt h₁.le).le

/-- The CDF has an exponential upper bound at scales V*y. The polynomial
loss in the secant estimate can therefore be absorbed at cost O(V^P). -/
theorem absorb_secant (hP : 1 ≤ P) (hc : 0 < c) (hN : 1 ≤ N) :
    ∃ F : ℝ, 1 ≤ F ∧ ∀ R V a b z : ℝ, 2 ≤ R → R ≤ V → b ≤ a+1 →
    0 ≤ z → z ≤ 1 →
    (∀ y : ℝ, 1 ≤ y → b < -(V*y) → z ≤ N*exp (-c*y)) →
      z * (max R (1-a))^P ≤ F * V^P := by
  have hp := zero_lt_one.trans_le hP
  have hn := zero_lt_one.trans_le hN
  have ht := tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero P c hc
  obtain ⟨M,hM⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds zero_lt_one))
  let B := max 1 M
  have hb : 1 ≤ B := le_max_left ..
  have hb' := zero_lt_one.trans_le hb
  refine ⟨max ((4*B)^P) (N*4^P),
    (one_le_rpow (one_le_mul_of_one_le_of_one_le (by norm_num) hb) hp.le).trans
      (le_max_left ..),?_⟩
  intro R V a b z hr hv hab _hz hz' htail
  have hv' : 0 < V := by linarith
  let S := max R (1-a)
  have hs : R ≤ S := le_max_left ..
  have hs' : 0 < S := by linarith
  let y := S/(4*V)
  have hy : 0 < y := by unfold y; positivity
  have hy' : S = 4*V*y := (mul_div_cancel₀ S (by positivity : 4*V ≠ 0)).symm
  change z * S^P ≤ _
  rcases le_or_gt y B with h | h
  · have hS : S ≤ 4*B*V := by
      rw [hy',mul_right_comm 4 B]
      exact mul_le_mul_of_nonneg_left h (by positivity)
    refine (mul_le_of_le_one_left (by positivity) hz').trans
      ((rpow_le_rpow hs'.le hS hp.le).trans ?_)
    rw [mul_rpow (by positivity) hv'.le]
    exact mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity)
  have h₁ := hb.trans h.le
  have h₂ := le_mul_of_one_le_right hv'.le h₁
  have h₃ : 1-a = S := by
    have : R ≤ 1-a := by
      by_contra! hh
      have he : S = R := max_eq_left hh.le
      linarith only [he,hy',hr,hv,h₂]
    exact (max_eq_right this).symm
  have h₄ := htail y h₁ (by linarith only [hab,hy',h₃,h₂,hv,hr])
  have h₅ : y^P*exp (-c*y) ≤ 1 := (hM y ((le_max_right 1 M).trans h.le)).le
  refine (mul_le_mul_of_nonneg_right h₄ (by positivity : 0 ≤ S^P)).trans ?_
  rw [hy',mul_rpow (by positivity) hy.le,mul_rpow (by norm_num : (0:ℝ) ≤ 4) hv'.le]
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity))
  linarith only [mul_le_mul_of_nonneg_left h₅ (by positivity : 0 ≤ N*4^P*V^P)]

end LPP.Priced
