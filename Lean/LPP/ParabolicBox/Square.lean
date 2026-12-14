module

public import LPP.ParabolicBox.Chain
public import LPP.ParabolicBox.Probability
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Simultaneous parabolic estimate on the unit square -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h p b x y z s t u a A C c : ℝ}

def passed (M : Landscape.Field) (a A : ℝ) : Prop :=
  checks M 0 a A ∧ checks M (-1) a A ∧ checks M 1 a A ∧
    test M (by norm_num : (-1:ℝ) < 2) 0 0 a

theorem PointTail.fail_passed {F : Landscape.Field → Landscape.Field}
    (ht : PointTail ν F C c) (hC : 0 < C) (hc : 0 < c) (ha : 1 ≤ a) :
    (ν : Measure Landscape.Field).real {M | ¬ passed (F M) a (growth c)} ≤
      100*C*Real.exp (-c*a) := by
  refine le_trans ?_ ((measureReal_union_le _ _).trans
    ((add_le_add (ht.fail_checks hC hc 0 ha) ((measureReal_union_le _ _).trans
    (add_le_add (ht.fail_checks hC hc (-1) ha) ((measureReal_union_le _ _).trans
    (add_le_add (ht.fail_checks hC hc 1 ha)
      (ht.failure (by norm_num : (-1:ℝ) < 2) 0 0 ha)))))).trans_eq (by ring)))
  refine measureReal_mono ?_ (measure_ne_top _ _)
  intro M h
  by_contra hn
  simp only [mem_union,mem_ofPred_eq,not_or,not_not] at hn
  exact h hn

theorem passed.exterior (h : passed M a A) (ha : 1 ≤ a) :
    M (atTimes (by norm_num : (-1:ℝ) < 2) (0,0)) ≤ 3*a := by
  have hh := (abs_le.mp h.2.2.2).2
  have hpow : (3:ℝ)^(1/3:ℝ) ≤ 3 := by
    simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le
      (by norm_num : (1:ℝ) ≤ 3) (by norm_num : (1:ℝ)/3 ≤ 1)
  norm_num at hh
  exact hh.trans ((mul_le_mul_of_nonneg_left hpow (zero_le_one.trans ha)).trans_eq (mul_comm ..))

def multiplier (A : ℝ) := 4+2*factor A

theorem multiplier_one (hA : 0 ≤ A) : 1 ≤ multiplier A := by
  unfold multiplier factor
  linarith

theorem passed.square (h : passed M a A) (ha : 1 ≤ a) (hA : 0 ≤ A)
    (hj : Joins M) (hx : x ∈ Icc (0:ℝ) 1) (hy : y ∈ Icc (0:ℝ) 1) :
    |M (atTimes zero_lt_one (x,y)) + (x-y)^2| ≤ multiplier A*a := by
  have h₀ : (0:ℝ) ∈ Icc (0:ℝ) 1 := ⟨le_rfl,zero_le_one⟩
  have mid := h.1.lower ha hA hj hx hy
  have l := h.2.1.lower ha hA hj h₀ hx
  have r := h.2.2.1.lower ha hA hj hy h₀
  norm_num at mid l r
  have up := h.exterior ha
  have h₁ := hj (by norm_num : (-1:ℝ) < 0) zero_lt_one 0 x y
  have h₂ := hj (by norm_num : (-1:ℝ) < 1) one_lt_two 0 y 0
  have hf : 0 ≤ factor A*a := by
    have ha' := zero_le_one.trans ha
    unfold factor
    positivity
  have hs : (x-y)^2 ≤ 1 := by
    have hab : |x-y| ≤ 1 := abs_le.mpr ⟨by linarith [hx.1,hy.2],by linarith [hx.2,hy.1]⟩
    simpa using pow_le_pow_left₀ (abs_nonneg _) hab 2
  rw [multiplier,abs_le]
  constructor
  · linarith only [mid,hf,ha,sq_nonneg (x-y)]
  · linarith only [l,r,up,h₁,h₂,hs,ha]

end LPP.ParabolicBox
