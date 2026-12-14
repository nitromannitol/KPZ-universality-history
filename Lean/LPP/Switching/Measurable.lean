module

public import LPP.Switching.Run

/-! # Measurability of the grid tests and stretch selection -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped Classical ENNReal

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family Coupled zones)
open LocalChange (joint)

variable {h r ε a b Δ : ℝ} {hh : 0 < h} {S : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

@[fun_prop] theorem measurable_levels (hh : 0 < h) (hr : 0 ≤ r) (u : ℝ) :
    Measurable (fun p : ℝ × Sample S => levels hh r u p.1 p.2) := by
  apply Measurable.of_eval
  intro e
  apply Measurable.of_eval
  intro t
  cases e <;> simp [levels] <;> fun_prop

namespace Grid
variable (g : Grid S r a b)
    {O : Finset ℝ} {L U : ℝ → ℝ}

private theorem all_meas {Ω ι : Type*} [MeasurableSpace Ω] [Countable ι]
    {p : Ω → ι → Prop} (hm : ∀ i, MeasurableSet {w | p w i}) :
    MeasurableSet {w | ∀ i, p w i} := by
  rw [show {w | ∀ i, p w i} = ⋂ i, {w | p w i} by ext; simp]
  exact MeasurableSet.iInter hm

private theorem imp_meas {Ω : Type*} [MeasurableSpace Ω]
    {a : Prop} {p : Ω → Prop} (hm : MeasurableSet {w | p w}) :
    MeasurableSet {w | a → p w} := by
  by_cases h : a
  · simpa only [h,true_implies] using hm
  simp [h]

theorem measurable_keep (L U : ℝ → ℝ) (i : ℕ) (e : Bool) :
    MeasurableSet {X | g.keep L U i e X} := by
  unfold keep margin
  cases e <;> simp only [ite_true,Bool.false_eq_true,ite_false] <;>
    apply measurableSet_lt measurable_const <;> fun_prop

theorem measurable_check (O : Finset ℝ) (L U : ℝ → ℝ) (i : ℕ) (e : Bool) :
    MeasurableSet {X | g.check O L U i e X} := by
  unfold check
  refine all_meas fun t => imp_meas (imp_meas ?_)
  cases e <;> simp only [passes,ite_true,Bool.false_eq_true,ite_false] <;>
    apply measurableSet_le <;> fun_prop

theorem measurable_first (O : Finset ℝ) (L U : ℝ → ℝ) (i j : ℕ) (e : Bool) :
    MeasurableSet {X | g.first O L U i j e X} := by
  unfold first
  rw [Set.ofPred_and]
  apply MeasurableSet.inter
  · refine all_meas fun k => imp_meas (imp_meas ?_)
    exact (g.measurable_keep L U k e).inter (g.measurable_check O L U k e)
  apply imp_meas
  exact (g.measurable_keep L U j e).compl

theorem measurable_run (O : Finset ℝ) (L U : ℝ → ℝ) (n i : ℕ) (e : Bool) :
    MeasurableSet {X | g.run O L U n i e X} := by
  induction n generalizing i e with
  | zero => simp [run]
  | succ n ih =>
    have hm := (g.measurable_keep L U i e).preimage (measurable_pi_apply (X := fun _ : Bool => ↥S → ℝ) e)
    have hc := (g.measurable_check O L U i e).preimage (measurable_pi_apply (X := fun _ : Bool => ↥S → ℝ) e)
    have h' := (hm.inter (hc.inter (ih (i+1) e))).union
      (hm.compl.inter (ih (i+1) (!e)))
    apply h'.congr
    ext X
    simp only [mem_union,mem_inter_iff,mem_preimage,mem_ofPred_eq,mem_compl_iff,run]
    split <;> rename_i h <;> simp [h]

theorem measurable_accepted (hh : 0 < h) (hr : 0 ≤ r) (O : Finset ℝ)
    (L U : ℝ → ℝ) (z : ℝ) : MeasurableSet (g.accepted hh O L U z) :=
  (g.measurable_run O L U g.N 0 (decide (10*r ≤ z-L a))).preimage
    ((measurable_levels hh hr (a-4*r)).comp ((measurable_const (a := z)).prodMk measurable_id))

end Grid

end LPP.Switching
