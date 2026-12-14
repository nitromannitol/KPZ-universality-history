module

public import LPP.ReferenceEquilibrium.Skew
public import LPP.ReferenceEquilibrium.Shift
public import LPP.ReferenceEquilibrium.Scale
import Mathlib.Tactic.Ring

/-! # The response law at nonzero drift and its stationary increments -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.ReferenceEquilibrium
open Landscape Evolution TwoSided LandscapeBounds

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {u v h m a : ℝ} {w f : Curve} {M : Landscape.Field}

open HeightChange (WK)
open ParabolicBox (T2)
open ProfileMeasure (Symmetric)

/-- The shift, drift and scalar correction on the right side of the
distributional identity of p. 158. -/
def shiftedOutput (h m : ℝ) (g : Curve) : Curve :=
  ⟨fun y => g (y+m*h/2) + m*y + h*m^2/4,by fun_prop⟩

@[fun_prop] theorem continuous_shiftedOutput (h m : ℝ) : Continuous (shiftedOutput h m) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  unfold Function.uncurry shiftedOutput
  simp only [ContinuousMap.coe_mk]
  fun_prop

def response (hh : 0 < h) (m : ℝ) (z : Curve × Landscape.Field) :=
  out hh (input m z.1) z.2

@[fun_prop] theorem measurable_response (hh : 0 < h) (m : ℝ) : Measurable (response hh m) :=
  measurable_out_input hh m

theorem response_law (hb : Bounds ν) (hT : T2 ν) (hW : IsBrownian W)
    (hh : 0 < h) (m : ℝ) :
    (WK W ν).map (response hh m) =
      (WK W ν).map (shiftedOutput h m ∘ response hh 0) := by
  let G (z : Curve × Sheet) := sheetOut hh (input m z.1) z.2
  have hG : Measurable G := (measurable_sheetOut hh).comp
    (((continuous_input m).measurable.comp measurable_fst).prodMk measurable_snd)
  have he : response hh m = G ∘ Prod.map id (slice hh) := by
    funext z
    exact (sheetOut_slice hh _ _).symm
  have hs := (continuous_slice hh).measurable
  have ht := (continuous_tilted hh m).measurable
  have hmap : (WK W ν).map (Prod.map id (slice hh)) =
      (WK W ν).map (Prod.map id (tilted hh m)) := by
    rw [← Measure.map_prod_map _ _ measurable_id hs,← Measure.map_prod_map _ _ measurable_id ht,
      tilted_law hb hh m]
  rw [he,← Measure.map_map hG (measurable_id.prodMap hs),hmap,
    Measure.map_map hG (measurable_id.prodMap ht)]
  apply Measure.map_congr
  filter_upwards [localized hT hW hh 0] with z hz
  ext y
  exact skew_out hh m hz y

private def pin (g : Curve) := g - ContinuousMap.const ℝ (g 0)

private def move (h m : ℝ) (g : Curve) : Curve :=
  ⟨fun x => rebase (m*h/2) g x + m*x,by fun_prop⟩

private theorem continuous_pin : Continuous pin := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  simp only [pin,ContinuousMap.sub_apply,ContinuousMap.const_apply]
  fun_prop

private theorem continuous_move (h m : ℝ) : Continuous (move h m) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  simp only [move,ContinuousMap.coe_mk,rebase_apply]
  fun_prop

private theorem pin_shifted (hh : 0 < h) (m : ℝ) :
    pin ∘ shiftedOutput h m ∘ response hh 0 = move h m ∘ increments hh 0 := by
  funext z
  ext y
  simp only [Function.comp_apply,pin,move,ContinuousMap.sub_apply,ContinuousMap.const_apply,
    shiftedOutput,ContinuousMap.coe_mk,rebase_apply,increments_apply,response,zero_add]
  ring

theorem stationary (hb : Bounds ν) (hT : T2 ν) (hW : IsBrownian W)
    (hh : 0 < h) (hs : Symmetric W ν h) (m : ℝ) :
    (WK W ν).map (increments hh m) = (W.map (input m) : Measure Curve) := by
  have he : increments hh m = pin ∘ response hh m := rfl
  have hu := continuous_pin.measurable
  have hv := (continuous_move h m).measurable
  have ht : move h m ∘ input 0 = input m ∘ rebase (m*h/2) := by
    ext w y
    simp only [Function.comp_apply,move,ContinuousMap.coe_mk,input_apply,rebase_apply]
    ring
  have hr := congrArg ProbabilityMeasure.toMeasure (rebase_law hW (m*h/2))
  rw [ProbabilityMeasure.toMeasure_map] at hr
  rw [he,← Measure.map_map hu (measurable_response hh m),response_law hb hT hW hh m,
    Measure.map_map hu ((continuous_shiftedOutput h m).measurable.comp
      (measurable_response hh 0)),pin_shifted,← Measure.map_map hv (measurable_increments hh 0)]
  change (((W : Measure Curve).prod (ν : Measure Landscape.Field)).map _).map _ = _
  rw [hs.increments hT hW hh,ProbabilityMeasure.toMeasure_map,
    Measure.map_map hv (continuous_input _).measurable,ht,
    ← Measure.map_map (continuous_input _).measurable (continuous_rebase _).measurable,
    hr,ProbabilityMeasure.toMeasure_map]

end LPP.ReferenceEquilibrium
