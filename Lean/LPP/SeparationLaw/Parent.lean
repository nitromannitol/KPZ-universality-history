module

public import LPP.SeparationLaw.Meeting

/-! # The common maximizing parent at a modified source -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary
open Layer

def parentStation (o : Source) (σ : State) : ℤ :=
  let h := pinned (-(o.1:ℤ)-1) σ
  if h (o.2+1) ≤ h o.2 then o.2 else o.2+1

def parent (o : Source) (σ : State) := site (parentStation o σ) (-(o.1:ℤ)-1)

@[simp] theorem layer_parent (o : Source) (σ : State) :
    layer (parent o σ) = -(o.1:ℤ)-1 := layer_site _ _

theorem measurable_parentStation (o : Source) : Measurable (parentStation o) := by
  have hm (i : ℤ) := (measurable_pi_apply i).comp (measurable_pinned (-(o.1:ℤ)-1))
  exact Measurable.ite (measurableSet_le (hm _) (hm _)) measurable_const measurable_const

theorem measurable_parent (o : Source) : Measurable (parent o) := by
  unfold parent site
  exact (measurable_parentStation o).prodMk
    (measurable_const.sub (measurable_parentStation o))

theorem parent_cases (o : Source) (σ : State) :
    parentStation o σ = o.2 ∨ parentStation o σ = o.2+1 := by
  simp only [parentStation]
  split <;> simp

theorem parent_base (o : Source) (σ : State) :
    pinned (-(o.1:ℤ)-1) σ (parentStation o σ) =
      base (pinned (-(o.1:ℤ)-1) σ) (o.2+1) := by
  simp only [parentStation,base,add_sub_cancel_right]
  split
  · exact (max_eq_left ‹_›).symm
  exact (max_eq_right (le_of_not_ge ‹_›)).symm

theorem common_parent (o : Source) (σ : State) (u w : ℝ) :
    let g := modified o.1 o.2 0 u w σ
    let y := pinned (-(o.1:ℤ)-1) σ (parentStation o σ)
    g o.2 = y+u ∧ g (o.2+1) = y+w := by
  simp only [modified,marked_left,marked_right,parent_base,and_self]

end LPP.SeparationLaw
