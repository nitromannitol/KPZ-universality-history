module

public import LPP.Slab.TreeBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The two child subtrees of a dyadic block, pp. 78–79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Shape

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)

/-- Extra tolerance for a subtree with d more levels still to be joined. -/
def treeCharge (J d : ℕ) : ℝ :=
  ∑ j ∈ Finset.range J, ((d:ℝ) + J - j) * treeCost μ p j

/-- A height-zero subtree needs no connecting edges. -/
def treeTrial (J d : ℕ) (u : ℤ) : Set (Site → ℝ) :=
  {ω | 0 < J → ω ∈ treeConnections p (price μ p) u (treeRows μ p J)
    (treeTarget μ p J) J (-(512 * treeCharge μ p J d))}

/-- The new connection from the common station of one child. -/
def treeEdge (J d : ℕ) (u : ℤ) (i : ℕ) : Set (Site → ℝ) :=
  treeLink p (price μ p) (u + treeTarget μ p J,treeRows μ p J)
    (u + treeTarget μ p J + i,treeRows μ p (J+1) - 1)
    (-(512 * (((d:ℝ)+1) * treeCost μ p J)))

theorem treeCharge_succ (J d : ℕ) : treeCharge μ p (J+1) d =
    treeCharge μ p J (d+1) + ((d:ℝ)+1) * treeCost μ p J := by
  unfold treeCharge
  rw [Finset.sum_range_succ,Nat.cast_succ,Nat.cast_succ]
  have h : (d:ℝ) + (J+1:ℝ) = d+1+(J:ℝ) := by ring
  rw [h,add_sub_cancel_right]

variable {μ p} {J d i : ℕ} {u : ℤ} {ω : Site → ℝ}

/-- Append the next slab. For a singleton the new edge is the full path. -/
theorem tree_child (ht : ω ∈ treeTrial μ p J (d+1) u)
    (he : ω ∈ treeEdge μ p J d u i) {k : ℤ} (hk : k ∈ Ico u (u+2^J)) :
    ω ∈ treeLink p (price μ p) (k,0)
      (u+treeTarget μ p J+i,treeRows μ p (J+1)-1) (-(512 * treeCharge μ p (J+1) d)) := by
  rw [treeCharge_succ]
  rcases J.eq_zero_or_pos with rfl | hJ
  · simp only [mem_Ico,pow_zero] at hk
    have heq : k = u := by omega
    simpa [treeCharge,treeEdge,treeRows,treeTarget,heq] using he
  · refine treeLink_append ?_ (ht hJ k hk) he ?_
    · simp [north]
    · exact le_of_eq (by ring)

/-- The parent's left displacement exceeds the right one by the distance
between the two child stations. -/
theorem tree_join (hl : ω ∈ treeTrial μ p J (d+1) u)
    (hr : ω ∈ treeTrial μ p J (d+1) (u+2^J))
    (he : ω ∈ treeEdge μ p J d u (treeLeft μ p J + 2^J))
    (hf : ω ∈ treeEdge μ p J d (u+2^J) (treeLeft μ p J)) :
    ω ∈ treeTrial μ p (J+1) d u := by
  intro _ k hk
  rw [show treeTarget μ p (J+1) = treeTarget μ p J + ((treeLeft μ p J:ℤ) + 2^J) by
    rw [treeTarget,Finset.sum_range_succ]; rfl]
  rw [mem_Ico,pow_succ] at hk
  rcases lt_or_ge k (u+2^J) with h | h
  · have hc := tree_child hl he (k := k) (mem_Ico.mpr ⟨hk.1,h⟩)
    rw [Nat.cast_add,Nat.cast_pow,Nat.cast_ofNat,add_assoc] at hc
    exact hc
  · have hc := tree_child hr hf (k := k) (mem_Ico.mpr ⟨h,by omega⟩)
    rw [show u+2^J+treeTarget μ p J+(treeLeft μ p J:ℤ) =
      u+(treeTarget μ p J+((treeLeft μ p J:ℤ)+2^J)) by ring] at hc
    exact hc

end LPP.Slab
