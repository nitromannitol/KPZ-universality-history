module

public import LPP.Profile.Law
public import LPP.Profile.RelabelEndpoint

/-!
# Product sampling at the modified update, p. 55

Group the pinned input and the later layers together so that the last
coordinate is a fresh, independent weight row. The indexing of the later
layers agrees with the finite-update map at every age.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

abbrev UpdateData := (Row × (ℕ → Row)) × Row

def updateData (s : ℕ) (σ : State) : UpdateData :=
  ((pinned (-(s:ℤ)-1) σ,later s σ), W (-(s:ℤ)) σ)

def atUpdate (s : ℕ) (T : Row → (ℕ → Row) → Row → ℝ) (σ : State) : ℝ :=
  T (pinned (-(s:ℤ)-1) σ) (later s σ) (W (-(s:ℤ)) σ)

def backgroundLaw (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State) :
    Measure (Row × (ℕ → Row)) :=
  (pinnedLaw ν).prod (Measure.infinitePi fun _ : ℕ => rowLaw μ)

instance (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State) :
    IsProbabilityMeasure (backgroundLaw μ ν) := by
  unfold backgroundLaw
  infer_instance

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v : ℝ}
  (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)

include hν hv hlim

theorem updateData_preserving (s : ℕ) :
    MeasurePreserving (updateData s) (ν : Measure State)
      ((backgroundLaw μ ν).prod (rowLaw μ)) := by
  let t := -(s:ℤ)
  let f (n : ℕ) : Ioi t := ⟨t+n+1,by rw [mem_Ioi]; omega⟩
  have hf : Function.Injective f := by
    intro n m h
    have hh := congrArg Subtype.val h
    change t+n+1 = t+m+1 at hh
    omega
  let γ := Measure.infinitePi fun _ : ℕ => rowLaw μ
  have hp : MeasurePreserving (fun b : Ioi t → Row => fun n => b (f n))
      (Measure.infinitePi fun _ : Ioi t => rowLaw μ) γ :=
    ⟨by fun_prop,Measure.map_infinitePi_infinitePi_of_inj (P := fun _ : Ioi t => rowLaw μ) hf⟩
  have he := pinned_W_future_preserving hν hv hlim (show t-1 < t by omega)
  have h₁ : MeasurePreserving id (pinnedLaw ν) (pinnedLaw ν) := ⟨measurable_id,Measure.map_id⟩
  have h₂ : MeasurePreserving id (rowLaw μ) (rowLaw μ) := ⟨measurable_id,Measure.map_id⟩
  have h₃ := (h₁.prod ((hp.prod h₂).comp Measure.measurePreserving_swap)).comp he
  exact (MeasurePreserving.symm _ (measurePreserving_prodAssoc (pinnedLaw ν) γ (rowLaw μ))).comp h₃

theorem integrable_atUpdate_iff (s : ℕ) {T : Row → (ℕ → Row) → Row → ℝ}
    (hm : Measurable (fun z : UpdateData => T z.1.1 z.1.2 z.2)) :
    Integrable (atUpdate s T) (ν : Measure State) ↔
      Integrable (fun z : UpdateData => T z.1.1 z.1.2 z.2)
        ((backgroundLaw μ ν).prod (rowLaw μ)) :=
  (updateData_preserving hν hv hlim s).integrable_comp hm.aestronglyMeasurable

theorem integral_atUpdate (s : ℕ) {T : Row → (ℕ → Row) → Row → ℝ}
    (hm : Measurable (fun z : UpdateData => T z.1.1 z.1.2 z.2)) :
    (∫ σ, atUpdate s T σ ∂(ν : Measure State)) =
      ∫ z : UpdateData, T z.1.1 z.1.2 z.2 ∂(backgroundLaw μ ν).prod (rowLaw μ) := by
  have hp := updateData_preserving hν hv hlim s
  have ha := hm.aestronglyMeasurable (μ := (backgroundLaw μ ν).prod (rowLaw μ))
  rw [← hp.map_eq] at ha
  have he := integral_map hp.measurable.aemeasurable ha
  rw [hp.map_eq] at he
  exact he.symm

end LPP.Profile
