module

public import LPP.StrictCut.Proposition
public import LPP.StrictCut.Exterior

/-! # Measurability of the simultaneous comparison, including all grids -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

open ReportGrid

@[fun_prop] theorem measurable_pick (μ : Measure ℝ) (s : ℕ) (o : Option Source) (i : ℤ) :
    Measurable (pick μ s o i) :=
  measurable_ancestor_comp (measurable_later s) (measurable_cutRow ..) _ _

@[fun_prop] theorem measurable_difference (μ : Measure ℝ) (k : ℕ) (o : Option Source) :
    Measurable (difference μ k o) := by
  have ht : Measurable (terminal μ o) := by cases o; exact measurable_H _; exact measurable_output ..
  unfold difference
  fun_prop

@[fun_prop] theorem measurable_Δ (s k : ℕ) (l : ℤ) : Measurable (Δ s k l) :=
  (measurable_continuation ..).sub (measurable_continuation ..)

theorem measurableSet_strict (μ : Measure ℝ) (k s : ℕ) (o : Option Source) (ℓ : ℝ) :
    MeasurableSet {σ | Strict μ k s o ℓ σ} := by
  have he : {σ | Strict μ k s o ℓ σ} = ⋃ l : ℤ, ⋃ r : ℤ,
      {σ | (After s o ∧ l < r ∧ Feasible s k l r) ∧ pick μ s o 0 σ = l ∧
        pick μ s o k σ = r ∧ difference μ k o σ + ℓ < Δ s k l σ ∧
        Δ s k r σ + ℓ < difference μ k o σ} := by
    ext σ
    simp only [mem_iUnion,mem_ofPred]
    constructor
    · exact fun h => ⟨_,_,⟨h.after,h.distinct,h.feasible⟩,rfl,rfl,h.left,h.right⟩
    rintro ⟨l,r,⟨ha,hd,hf⟩,rfl,rfl,hl,hr⟩
    exact ⟨ha,hd,hf,hl,hr⟩
  rw [he]
  refine MeasurableSet.iUnion fun l => MeasurableSet.iUnion fun r => ?_
  by_cases hc : After s o ∧ l < r ∧ Feasible s k l r
  · simp only [hc,true_and,ofPred_and]
    exact (measurableSet_eq_fun (measurable_pick ..) measurable_const).inter
      ((measurableSet_eq_fun (measurable_pick ..) measurable_const).inter
        ((measurableSet_lt (by fun_prop) (by fun_prop)).inter
          (measurableSet_lt (by fun_prop) (by fun_prop))))
  simp [hc]

theorem measurableSet_allCuts (μ : Measure ℝ) (k n : ℕ) (K β ℓ : ℝ) :
    MeasurableSet {σ | AllCuts μ k n K β ℓ σ} := by
  let Active (o : Source) (s : ℕ) : Prop :=
    (o.1:ℝ) ≤ (n:ℝ)^K ∧ ∃ g : Grid, g.Valid ∧ (g.T:ℝ) ≤ (n:ℝ)^β ∧
      ∃ c : Cell, point o ∈ g.cell c ∧ cut g c = s
  have he : {σ | AllCuts μ k n K β ℓ σ} =
      ⋂ o : Source, ⋂ s : ℕ, {σ | Active o s →
        (meeting k o σ → Strict μ k s none ℓ σ) ∧
        (success μ k o σ → Strict μ k s (some o) ℓ σ)} := by
    ext σ
    simp only [mem_iInter,mem_ofPred]
    constructor
    · rintro h o _ ⟨ho,g,hg,ht,c,hc,rfl⟩
      exact h g hg ht o ho c hc
    exact fun h g hg ht o ho c hc => h o _ ⟨ho,g,hg,ht,c,hc,rfl⟩
  rw [he]
  refine MeasurableSet.iInter fun o => MeasurableSet.iInter fun s => ?_
  by_cases hc : Active o s
  · simp only [hc,true_implies]
    simp only [imp_iff_not_or,ofPred_and,ofPred_or]
    exact ((measurableSet_meeting k o).compl.union (measurableSet_strict ..)).inter
      ((measurableSet_success μ k o).compl.union (measurableSet_strict ..))
  simp [hc]

end LPP.StrictCut
