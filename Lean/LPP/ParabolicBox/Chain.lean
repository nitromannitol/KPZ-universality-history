module

public import LPP.ParabolicBox.Links
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Deterministic lower bound along both chains of parents -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h p b x y z s t u a A C c : ℝ}

def remaining (a A : ℝ) (j : ℕ) : ℝ := 4*(32+a+A*j+A)*(1/2:ℝ)^j

theorem remaining_step (a A : ℝ) (j : ℕ) :
    remaining a A j = 2*cost a A j + remaining a A (j+1) := by
  unfold remaining cost
  rw [pow_succ,Nat.cast_succ]
  ring

theorem checks.root (h : checks M s a A) (ha : 0 ≤ a) :
    -a ≤ M (atTimes (middle_lt s 0) (0,0)) := by
  have he := (abs_le.mp h.1).1
  norm_num at he
  have hl : right s 0-left s 0 ≤ 1 := by
    unfold right left
    linarith [mesh_pos 0]
  exact (neg_le_neg (mul_le_of_le_one_right ha (Real.rpow_le_one
    (sub_nonneg.mpr (middle_lt s 0).le) hl (by norm_num)))).trans he

theorem checks.chain (h : checks M s a A) (ha : 0 ≤ a) (hA : 0 ≤ A) (hc : Joins M)
    (hx : x ∈ Icc (0:ℝ) 1) (hy : y ∈ Icc (0:ℝ) 1) (j : ℕ) :
    -a-remaining a A 0+remaining a A j ≤
      M (atTimes (middle_lt s j) (approx j x,approx j y)) := by
  induction j with
  | zero =>
    rw [approx_zero hx,approx_zero hy,sub_add_cancel]
    exact h.root ha
  | succ j ih =>
    have hl := (h.links ha hA j hx).1
    have hr := (h.links ha hA j hy).2
    have hu := hc (left_lt s j) (middle_lt s j) (approx (j+1) x) (approx j x) (approx j y)
    have hv := hc ((left_lt s j).trans (middle_lt s j)) (right_lt s j)
      (approx (j+1) x) (approx j y) (approx (j+1) y)
    linarith only [ih,hl,hr,hu,hv,remaining_step a A j]

def factor (A : ℝ) := 133+4*A

theorem checks.lower (h : checks M s a A) (ha : 1 ≤ a) (hA : 0 ≤ A) (hc : Joins M)
    (hx : x ∈ Icc (0:ℝ) 1) (hy : y ∈ Icc (0:ℝ) 1) :
    -(factor A*a) ≤ M (atTimes (lt_add_one s) (x,y)) := by
  have hh : Tendsto (fun j => atTimes (middle_lt s j) (approx j x,approx j y))
      atTop (𝓝 (atTimes (lt_add_one s) (x,y))) := by
    rw [tendsto_subtype_rng]
    exact ((left_tendsto s).prodMk_nhds (approx_tendsto hx)).prodMk_nhds
      ((right_tendsto s).prodMk_nhds (approx_tendsto hy))
  apply ge_of_tendsto (M.continuous.continuousAt.tendsto.comp hh)
  refine Eventually.of_forall fun j => le_trans ?_ (h.chain (zero_le_one.trans ha) hA hc hx hy j)
  have ha' := zero_le_one.trans ha
  have hp : 0 ≤ remaining a A j := by unfold remaining; positivity
  simp only [factor,remaining,Nat.cast_zero,pow_zero,mul_zero,mul_one,add_zero]
  unfold remaining at hp
  linarith only [hp,ha,le_mul_of_one_le_right hA ha]

end LPP.ParabolicBox
