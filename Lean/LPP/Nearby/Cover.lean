module

public import LPP.Nearby.Measure
import Mathlib.MeasureTheory.Covering.Vitali
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Selecting an interval center with controlled mass at all small radii, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Nearby
open Metric
open scoped Classical

/-- The original closed balls are disjoint and their open fivefold
enlargements cover the interval. -/
theorem controlled_center (ξ : Measure ℝ) {a b R K : ℝ} {J : Set ℝ}
    (hab : a ≤ b) (hK : 0 ≤ K) (hf : ξ J ≠ ∞)
    (hin : ∀ x ∈ Icc a b, ∀ r ∈ Ioc (0:ℝ) R, closedBall x r ⊆ J)
    (hm : 10 * ξ.real J < K * (b-a)) :
    ∃ x ∈ Icc a b, ∀ r ∈ Ioc (0:ℝ) R, ξ.real (closedBall x r) ≤ K*r := by
  by_contra! he
  have he' (x : Icc a b) : ∃ r ∈ Ioc (0:ℝ) R, K*r < ξ.real (closedBall (x:ℝ) r) :=
    he x x.property
  choose r hr hbad using he'
  obtain ⟨u,_,hd,hc⟩ := Vitali.exists_disjoint_subfamily_covering_enlargement_closedBall
    univ (fun x : Icc a b => (x:ℝ)) r R (fun x _ => (hr x).2) 4 (by norm_num)
  let B (x : u) := ball (x.val:ℝ) (5*r x.val)
  let A (x : u) := closedBall (x.val:ℝ) (r x.val)
  have hcover : Icc a b ⊆ ⋃ x, B x := by
    intro y hy
    obtain ⟨x,hx,h⟩ := hc ⟨y,hy⟩ (mem_univ _)
    have hy' : y ∈ closedBall (x:ℝ) (4*r x) :=
      h (mem_closedBall_self (hr ⟨y,hy⟩).1.le)
    refine mem_iUnion.mpr ⟨⟨x,hx⟩,?_⟩
    exact mem_ball.mpr ((mem_closedBall.mp hy').trans_lt (by
      change 4 * r x < 5 * r x
      linarith only [(hr x).1]))
  obtain ⟨s,hs⟩ := isCompact_Icc.elim_finite_subcover B (fun _ => isOpen_ball) hcover
  have hin' (x : u) : A x ⊆ J := hin x.val x.val.property _ (hr _)
  have hd' : Set.PairwiseDisjoint (↑s) A :=
    fun x _ y _ hxy => hd x.property y.property (fun heq => hxy (Subtype.ext heq))
  have hsum : ∑ x ∈ s, ξ.real (A x) ≤ ξ.real J := by
    rw [← measureReal_biUnion_finset hd' (fun _ _ => measurableSet_closedBall)
      (fun x _ => measure_ne_top_of_subset (hin' x) hf)]
    exact measureReal_mono (iUnion₂_subset fun x _ => hin' x) hf
  have hfin : volume (⋃ x ∈ s, B x) ≠ ∞ := by
    apply ne_of_lt
    refine lt_of_le_of_lt (measure_biUnion_finset_le s B) ?_
    exact ENNReal.sum_lt_top.mpr (fun _ _ => measure_ball_lt_top)
  have hlen := (measureReal_mono hs hfin).trans (measureReal_biUnion_finset_le s B)
  rw [Real.volume_real_Icc_of_le hab] at hlen
  refine hm.not_ge ((mul_le_mul_of_nonneg_left hlen hK).trans
    (le_trans ?_ (mul_le_mul_of_nonneg_left hsum (by norm_num))))
  rw [Finset.mul_sum,Finset.mul_sum]
  refine Finset.sum_le_sum fun x _ => ?_
  have hr' := (hr x.val).1
  unfold B A
  rw [Real.volume_real_ball (by positivity)]
  linarith only [hbad x.val]

end LPP.Nearby
