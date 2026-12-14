module

public import LPP.StartLaw.Basic
public import LPP.Priced.StripValue
public import LPP.SeparationLaw.Input
import Mathlib.Tactic.Linarith

/-! # Passage functionals with independent profile and slab -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.StartLaw
open Layer hiding Z
open Stationary Directional Shape Landscape LowerTail Contact NeighborWidth
open Profile (Z H pinned Row Realization)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T i j k : ℤ} {s : State}
  {ω : Site → ℝ} {d q v R C c z : ℝ}

open ProbabilityTheory BlockDensity

def actual (s : State) : Row × ArrayEnv := (pinned 0 s,array s)

@[fun_prop] theorem measurable_actual : Measurable actual := by
  unfold actual array halfTurn weights
  fun_prop

/-- A functional using the initial profile and only positive layers can
be integrated by first conditioning on an independent weight array. -/
theorem transfer (r : Realization μ v) {F : Row × ArrayEnv → ℝ} (hm : Measurable F)
    (he : ∀ h : Row, ∀ ω η : ArrayEnv, (∀ a, 0 < layer a → ω a = η a) → F (h,ω) = F (h,η))
    (hi : Integrable (fun s => F (actual s)) (r.ν : Measure State)) :
    Integrable (fun z : State × ArrayEnv => F (pinned 0 z.1,z.2)) ((r.ν : Measure State).prod (iid μ)) ∧
    (∫ s, F (actual s) ∂(r.ν : Measure State)) =
      ∫ ω, ∫ s, F (pinned 0 s,ω) ∂(r.ν : Measure State) ∂iid μ := by
  let P := (r.ν : Measure State).prod (iid μ)
  let Y (z : State × ArrayEnv) := (pinned 0 z.1,z.2)
  have hp := SeparationLaw.input_preserving r.law r.interior r.limit 0
  have hiid : MeasurePreserving id (iid μ) (iid μ) := ⟨measurable_id,Measure.map_id⟩
  have hq : MeasurePreserving Y P ((Profile.pinnedLaw r.ν).prod (iid μ)) :=
    (Profile.pinned_preserving r.law 0).prod hiid
  have h₀ : IdentDistrib (SeparationLaw.input 0) Y P P :=
    ⟨hp.measurable.aemeasurable,hq.measurable.aemeasurable,hp.map_eq.trans hq.map_eq.symm⟩
  have hf : MeasurePreserving Prod.fst P (r.ν : Measure State) := measurePreserving_fst
  have ht : IdentDistrib Prod.fst id P (r.ν : Measure State) :=
    ⟨hf.measurable.aemeasurable,measurable_id.aemeasurable,hf.map_eq.trans Measure.map_id.symm⟩
  have h₁ := ht.symm.comp (hm.comp measurable_actual)
  have h₂ := h₀.comp hm
  have hcongr : F ∘ SeparationLaw.input 0 = (F ∘ actual) ∘ Prod.fst := by
    funext z
    exact he _ _ _ (SeparationLaw.input_array 0 z)
  rw [hcongr] at h₂
  have h := h₁.trans h₂
  have hin : Integrable (fun z => F (pinned 0 z.1,z.2)) P := h.integrable_snd hi
  exact ⟨hin,h.integral_eq.trans (integral_prod_symm _ hin)⟩

theorem arrival_congr (hi : Feasible T j i) {ω η : ArrayEnv}
    (he : ∀ a, 0 < layer a → ω a = η a) : arrival ω hi = arrival η hi := by
  have h := Priced.K_of_layers 0 0 hi (ω:=ω) (η:=η) (fun a ha => he _ ha.1)
  simpa only [K,zero_mul,sub_zero] using h

end LPP.StartLaw
