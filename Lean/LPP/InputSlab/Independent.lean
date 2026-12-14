module

public import LPP.InputSlab.Basic
public import Mathlib.MeasureTheory.Measure.FiniteMeasureProd
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Independence of the initial profile and the future slab -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.InputSlab
open Landscape Layer TightGrid Stationary Profile
open StartLaw (array)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {N : ℕ}
  {v α β d b h v' : ℝ} {i j : ℤ} {ω η : Site → ℝ}

private def fromRow (u : Row) : State := fun a => (u (-a.1),0)

private theorem measurable_fromRow : Measurable fromRow := by
  unfold fromRow
  fun_prop

private theorem fromRow_pinned (s : State) : H 0 (fromRow (pinned 0 s)) = H 0 s := by
  funext i
  change pinned 0 s (-(-(site i 0)).1) - pinned 0 s (-(0:Site).1) = _
  simp [site]

theorem independent (r : Realization μ v') (N : ℕ) (v α β d b h : ℝ)
    {F : State → C(ℝ,ℝ)} (hm : Measurable F) (hf : ∀ s t, H 0 s = H 0 t → F s = F t) :
    IndepFun F (slab N v α β d b h ∘ array) (r.ν : Measure State) := by
  let G := fun u => slab N v α β d b h (SeparationLaw.fill 0 (u,0))
  have hg : Measurable G := (measurable_slab ..).comp
    ((SeparationLaw.measurable_fill _).comp (measurable_id.prodMk measurable_const))
  have he : F ∘ fromRow ∘ pinned 0 = F :=
    funext fun s => hf _ _ (fromRow_pinned s)
  have he' : G ∘ future 0 = slab N v α β d b h ∘ array := by
    funext s
    exact slab_congr _ _ _ _ _ _ _ (SeparationLaw.input_array 0 (s,0))
  have hi := (indep_pinned_future r.law r.interior r.limit 0).comp
    (hm.comp measurable_fromRow) hg
  rw [Function.comp_assoc,he,he'] at hi
  exact hi

def slabLaw (μ : Measure ℝ) [IsProbabilityMeasure μ] (N : ℕ) (v α β d b h : ℝ) :
    ProbabilityMeasure Sheet :=
  ProbabilityMeasure.map ⟨iid μ,inferInstance⟩ (slab N v α β d b h)

theorem joint_law (r : Realization μ v') (N : ℕ) (v α β d b h : ℝ)
    {F : State → C(ℝ,ℝ)} (hm : Measurable F) (hf : ∀ s t, H 0 s = H 0 t → F s = F t) :
    r.ν.map (fun s => (F s,slab N v α β d b h (array s))) =
      (r.ν.map F).prod (slabLaw μ N v α β d b h) := by
  have ha := StartLaw.array_preserving r.law
  have hh := independent r N v α β d b h hm hf
  apply ProbabilityMeasure.toMeasure_injective
  refine (hh.map_prod_eq_prod_map_map hm.aemeasurable
    ((measurable_slab ..).comp ha.measurable).aemeasurable).trans ?_
  rw [← Measure.map_map (measurable_slab ..) ha.measurable,ha.map_eq]
  rfl

end LPP.InputSlab
