module

public import LPP.FieldLimit.Observation
public import Mathlib.MeasureTheory.Constructions.Projective
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Determination of continuous field laws by finite-dimensional restrictions -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.FieldLimit
open Landscape

variable {ν ν' : ProbabilityMeasure Landscape.Field}

theorem law_ext (h : ∀ (ι : Type) [Fintype ι] (p : ι → Domain),
    ν.map (sample p) = ν'.map (sample p)) : ν = ν' := by
  let ev := sample (id : Domain → Domain)
  have hev : Measurable ev := measurable_sample _
  let project := fun I : Finset Domain =>
    (ν : Measure Landscape.Field).map (sample (fun i : I => i.val))
  have h₁ (P : ProbabilityMeasure Landscape.Field) (I : Finset Domain) :
      ((P : Measure Landscape.Field).map ev).map (I.restrict (π := fun _ => ℝ)) =
      (P : Measure Landscape.Field).map (sample (fun i : I => i.val)) := by
    rw [Measure.map_map]
    · rfl
    · exact Measurable.of_eval fun i => measurable_pi_apply i.val
    exact hev
  have h₂ : IsProjectiveLimit (α:=fun _ : Domain => ℝ)
      ((ν' : Measure Landscape.Field).map ev) project := by
    intro I
    rw [h₁]
    exact congrArg ProbabilityMeasure.toMeasure (h I (fun i => i.val)).symm
  have hf : ∀ I, IsFiniteMeasure (project I) := fun I => by unfold project; infer_instance
  have h₃ := IsProjectiveLimit.unique (show IsProjectiveLimit (α:=fun _ : Domain => ℝ)
      ((ν : Measure Landscape.Field).map ev) project from h₁ ν) h₂
  apply ProbabilityMeasure.toMeasure_injective
  refine Measure.ext fun A hA => ?_
  have he : (inferInstance : MeasurableSpace Landscape.Field) =
      MeasurableSpace.comap ev (inferInstance : MeasurableSpace (Domain → ℝ)) := by
    rw [ContinuousMap.measurableSpace_eq_iSup_comap_eval,MeasurableSpace.pi,
      MeasurableSpace.comap_iSup]
    simp_rw [MeasurableSpace.comap_comp]
    rfl
  have ha : MeasurableSet[MeasurableSpace.comap ev inferInstance] A := by rw [← he]; exact hA
  obtain ⟨B,hB,rfl⟩ := MeasurableSpace.measurableSet_comap.mp ha
  rw [← Measure.map_apply hev hB,h₃,Measure.map_apply hev hB]

end LPP.FieldLimit
