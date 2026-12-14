module

public import LPP.Slab.TreeTail
public import LPP.Slab.TreeScaleCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A common endpoint for a dyadic interval, Lemma 6.6, pp. 78–79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α B : ℝ} {J : ℕ}

/-- Each of the two child trees costs a quarter of the failure budget.
The two new edges together cost the remaining half. -/
theorem treeTrial_failure (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (J d : ℕ) (u : ℤ) :
    (iid μ).real (treeTrial μ p J d u)ᶜ ≤ (1/2)*(1/4)^d := by
  induction J generalizing d u with
  | zero =>
    have he : treeTrial μ p 0 d u = univ := by ext; simp [treeTrial]
    rw [he,compl_univ,measureReal_empty]
    positivity
  | succ J ih =>
    obtain ⟨hr,hl⟩ := tree_mem_costBand hμ hp J
    have h₁ := (measureReal_union_le _ _).trans
      (add_le_add (ih (d+1) u) (ih (d+1) (u+2^J)))
    have h₂ := (measureReal_union_le _ _).trans (add_le_add
      (treeEdge_failure hμ hp hl d u) (treeEdge_failure hμ hp hr d (u+2^J)))
    refine (measureReal_mono ?_).trans (((measureReal_union_le _ _).trans
      (add_le_add h₁ h₂)).trans_eq ?_)
    · intro ω hω
      by_contra h
      simp only [mem_union,mem_compl_iff,not_or,not_not] at h
      exact hω (tree_join h.1.1 h.1.2 h.2.1 h.2.2)
    · rw [pow_succ]
      ring

/-- All 2^J starts can be connected to the same point, with the cost
bound summed along the J levels of each path. -/
theorem tree_connections (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hJ : 0 < J) (u : ℤ) :
    1/2 ≤ (iid μ).real (treeConnections p (price μ p) u (treeRows μ p J)
      (treeTarget μ p J) J (-(512 * treeBudget μ p J))) := by
  have he : treeTrial μ p J 0 u = treeConnections p (price μ p) u (treeRows μ p J)
      (treeTarget μ p J) J (-(512 * treeBudget μ p J)) := by
    ext
    simp only [treeTrial,treeCharge,treeBudget,mem_ofPred_eq,hJ,true_implies,
      Nat.cast_zero,zero_add]
  have h := treeTrial_failure hμ hp J 0 u
  rw [he,probReal_compl_eq_one_sub (measurableSet_treeConnections ..),pow_zero] at h
  linarith only [h]

/-- At a record the common cost bound can be expressed in units of A. -/
theorem record_tree_connections (hμ : ConditionB μ) (hα : 0 < α) (hB : 1 ≤ B) :
    ∃ C : ℝ, 0 < C ∧ ∀ p : ℝ, (∫ x, x ∂μ) < p → ∀ {H : ℤ} (hH : 0 < H),
      IsRecord μ p hH α B → ∀ {J : ℕ}, 0 < J → (2:ℝ)^J ≤ width μ p hH → ∀ u : ℤ,
        1/2 ≤ (iid μ).real (treeConnections p (price μ p) u (treeRows μ p J)
          (treeTarget μ p J) J (-C * costScale μ p hH)) := by
  obtain ⟨C,hC,h⟩ := tree_cost_sum hμ hα hB
  refine ⟨512*C,by positivity,?_⟩
  intro p hp H hH hr J hJ hw u
  refine (tree_connections hμ hp hJ u).trans (measureReal_mono ?_)
  intro ω hω i hi
  obtain ⟨a,ha⟩ := hω i hi
  exact ⟨a,le_trans (by linarith only [h p hp hH hr J hw]) ha⟩

end LPP.Slab
