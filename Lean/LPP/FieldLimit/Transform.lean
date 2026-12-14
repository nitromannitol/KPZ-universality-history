module

public import LPP.FieldLimit.Law
public import LPP.FieldLimit.Snap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Spacetime shifts and reversal on continuous fields -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.FieldLimit
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field}

def shiftPoint (u z : ℝ) (p : Domain) : Domain :=
  ⟨((p.val.1.1+u,p.val.1.2+z),(p.val.2.1+u,p.val.2.2+z)),add_lt_add_left p.property _⟩

def reversePoint (p : Domain) : Domain :=
  ⟨((-p.val.2.1,-p.val.2.2),(-p.val.1.1,-p.val.1.2)),neg_lt_neg p.property⟩

@[fun_prop] theorem continuous_shiftPoint (u z : ℝ) : Continuous (shiftPoint u z) := by
  unfold shiftPoint
  fun_prop

@[fun_prop] theorem continuous_reversePoint : Continuous reversePoint := by
  unfold reversePoint
  fun_prop

def shift (u z : ℝ) (M : Landscape.Field) : Landscape.Field :=
  M.comp ⟨shiftPoint u z,continuous_shiftPoint u z⟩

def reverse (M : Landscape.Field) : Landscape.Field := M.comp ⟨reversePoint,continuous_reversePoint⟩

@[simp] theorem shift_apply (u z : ℝ) (M : Landscape.Field) (p : Domain) :
    shift u z M p = M (shiftPoint u z p) := rfl

@[simp] theorem reverse_apply (M : Landscape.Field) (p : Domain) :
    reverse M p = M (reversePoint p) := rfl

@[fun_prop] theorem continuous_shift (u z : ℝ) : Continuous (shift u z) :=
  ContinuousMap.continuous_of_continuous_uncurry _
    (continuous_fst.eval ((continuous_shiftPoint u z).comp continuous_snd))

@[fun_prop] theorem continuous_reverse : Continuous reverse :=
  ContinuousMap.continuous_of_continuous_uncurry _
    (continuous_fst.eval (continuous_reversePoint.comp continuous_snd))

theorem invariant_of_samples {T : Landscape.Field → Landscape.Field} {f : Domain → Domain}
    (hT : Continuous T) (he : ∀ M p, T M p = M (f p))
    (h : ∀ (ι : Type) [Fintype ι] (p : ι → Domain), ν.map (sample (f ∘ p)) = ν.map (sample p)) :
    ν.map T = ν := by
  refine law_ext fun ι _ p => ?_
  rw [← h ι p]
  apply ProbabilityMeasure.toMeasure_injective
  simp only [ProbabilityMeasure.toMeasure_map,Measure.map_map (measurable_sample p) hT.measurable]
  exact congrArg (fun g => (ν : Measure Landscape.Field).map g) (funext fun M =>
    funext fun i => he M (p i))

theorem environment_map {Z : Type*} [MeasurableSpace Z] {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {f : (Site → ℝ) → Z} {T : (Site → ℝ) → (Site → ℝ)} (hf : Measurable f)
    (hT : MeasurePreserving T (iid μ) (iid μ)) :
    (environment μ).map (f ∘ T) = (environment μ).map f := by
  apply ProbabilityMeasure.toMeasure_injective
  change (iid μ).map (f ∘ T) = (iid μ).map f
  rw [← Measure.map_map hf hT.measurable,hT.map_eq]

end LPP.FieldLimit
