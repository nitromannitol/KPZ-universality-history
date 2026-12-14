module

public import LPP.Evolution.TransposeBasic
public import LPP.Landscape.Limits

/-! # The transposed kernel preserves Brownian increments at zero drift -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open TwoSided (reflect continuous_reflect IsBrownian)

def incrementsRev (hh : 0 < h) (z : Curve × Landscape.Field) : Curve :=
  increments hh 0 (z.1,transpose h z.2)

@[fun_prop] theorem measurable_incrementsRev (hh : 0 < h) : Measurable (incrementsRev hh) :=
  (measurable_increments hh 0).comp
    (measurable_fst.prodMk ((continuous_transpose h).measurable.comp measurable_snd))

theorem reflect_input (w : Curve) : reflect (input 0 w) = input 0 (reflect w) := by
  ext x
  simp

theorem incrementsRev_eq (hh : 0 < h) :
    incrementsRev hh =
      reflect ∘ increments hh 0 ∘ Prod.map reflect (reversed h) := by
  ext z y
  simp [incrementsRev,out_transpose,reflect_input]

theorem reversed_preserving (ht : T1 ν) (h : ℝ) :
    MeasurePreserving (reversed h) (ν : Measure Landscape.Field) (ν : Measure Landscape.Field) := by
  refine ⟨(continuous_reversed h).measurable,?_⟩
  have hs := congrArg ProbabilityMeasure.toMeasure (ht.translation h 0)
  have hr := congrArg ProbabilityMeasure.toMeasure ht.reversal
  simp only [ProbabilityMeasure.toMeasure_map] at hs hr
  rw [reversed,← Measure.map_map FieldLimit.continuous_reverse.measurable
    (FieldLimit.continuous_shift h 0).measurable,hs,hr]

theorem reflect_preserving (hW : IsBrownian W) :
    MeasurePreserving reflect (W : Measure Curve) (W : Measure Curve) := by
  refine ⟨continuous_reflect.measurable,?_⟩
  simpa only [ProbabilityMeasure.toMeasure_map] using
    congrArg ProbabilityMeasure.toMeasure hW.reflect_eq

theorem input_reflect_preserving (hW : IsBrownian W) :
    MeasurePreserving reflect (W.map (input 0) : Measure Curve) (W.map (input 0) : Measure Curve) := by
  refine ⟨continuous_reflect.measurable,?_⟩
  have he : reflect ∘ input 0 = input 0 ∘ reflect := funext reflect_input
  rw [ProbabilityMeasure.toMeasure_map,Measure.map_map continuous_reflect.measurable
    (continuous_input 0).measurable,he,← Measure.map_map (continuous_input 0).measurable
    continuous_reflect.measurable,(reflect_preserving hW).map_eq]

theorem transpose_preserves (ht : T1 ν) (hW : IsBrownian W) (hh : 0 < h)
    (hl : ∀ᵐ z ∂((W : Measure Curve).prod (ν : Measure Landscape.Field)), Localized hh (input 0 z.1) z.2)
    (hi : ((W : Measure Curve).prod (ν : Measure Landscape.Field)).map (increments hh 0) = ↑(W.map (input 0))) :
    (∀ᵐ z ∂((W : Measure Curve).prod (ν : Measure Landscape.Field)), Localized hh (input 0 z.1) (transpose h z.2)) ∧
      ((W : Measure Curve).prod (ν : Measure Landscape.Field)).map (incrementsRev hh) = ↑(W.map (input 0)) := by
  have hp : MeasurePreserving (Prod.map reflect (reversed h)) ((W : Measure Curve).prod (ν : Measure Landscape.Field)) ((W : Measure Curve).prod (ν : Measure Landscape.Field)) := by
    refine ⟨continuous_reflect.measurable.prodMap (continuous_reversed h).measurable,?_⟩
    rw [← Measure.map_prod_map _ _ continuous_reflect.measurable (continuous_reversed h).measurable,
      (reflect_preserving hW).map_eq,(reversed_preserving ht h).map_eq]
  constructor
  · filter_upwards [hp.quasiMeasurePreserving.ae hl] with z hz
    rw [localized_transpose,reflect_input]
    exact hz
  rw [incrementsRev_eq,← Measure.map_map continuous_reflect.measurable
      ((measurable_increments hh 0).comp hp.measurable),
    ← Measure.map_map (measurable_increments hh 0) hp.measurable,
    hp.map_eq,hi,(input_reflect_preserving hW).map_eq]

end LPP.Evolution
