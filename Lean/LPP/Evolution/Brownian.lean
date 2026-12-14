module

public import LPP.Evolution.Walk
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.Analysis.PSeries
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! # Almost sure sublinear growth of the initial profile -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open TwoSided
open scoped ENNReal

theorem bound_sublinear (hW : IsBrownian W) (hε : 0 < ε) :
    ∀ᵐ w ∂(W : Measure Curve), ∃ C : ℝ, 0 ≤ C ∧ ∀ x : ℝ, |w x| ≤ C + ε*|x| := by
  obtain ⟨C,hC,h⟩ := brownian_tail hW
  let E (n : ℕ) := excess ((n:ℝ)+1) (ε*((n:ℝ)+1))
  have hs : Summable (fun n : ℕ => 1 / ((n:ℝ)+1)^4) := by
    simpa using (summable_nat_add_iff 1).mpr
      (Real.summable_one_div_nat_pow (p:=4) |>.mpr (by norm_num))
  have ht : (∑' n, (W : Measure Curve) (E n)) ≠ ∞ := by
    refine ne_top_of_le_ne_top (hs.mul_left ((C/ε)^8)).tsum_ofReal_ne_top (tsum_le_tsum ?_)
    intro n
    refine (h _ _ (by positivity) (by positivity)).trans_eq ?_
    congr 1
    field_simp
  filter_upwards [ae_eventually_notMem ht] with w hw
  obtain ⟨N,hN⟩ := eventually_atTop.1 hw
  refine ⟨ε*((N:ℝ)+2),by positivity,?_⟩
  intro x
  have h₁ := Nat.le_ceil |x|
  have h₂ := Nat.ceil_lt_add_one (abs_nonneg x)
  have he : |w x| ≤ ε*(((N+⌈|x|⌉₊:ℕ):ℝ)+1) := by
    apply le_of_not_gt
    intro he
    exact hN _ (Nat.le_add_right N ⌈|x|⌉₊)
      ⟨x,by push_cast; linarith only [h₁,Nat.cast_nonneg (α:=ℝ) N],he⟩
  push_cast at he
  linarith only [he,mul_lt_mul_of_pos_left h₂ hε]

theorem ae_sublinear (hW : IsBrownian W) : ∀ᵐ w ∂(W : Measure Curve), Sublinear w := by
  filter_upwards [ae_all_iff.mpr fun n : ℕ =>
    bound_sublinear hW (show 0 < 1/((n:ℝ)+1) by positivity)] with w hw
  intro ε hε
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨C,hC,h⟩ := hw n
  exact ⟨C,hC,fun x => (h x).trans (add_le_add le_rfl
    (mul_le_mul_of_nonneg_right hn.le (abs_nonneg x)))⟩

end LPP.Evolution
