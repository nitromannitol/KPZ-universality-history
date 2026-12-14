module

public import LPP.LandscapeBounds.Basic
public import LPP.ParabolicBox.Maximum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Stationarity of the corrected unit square under independent spatial shifts -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LandscapeBounds
open Landscape ParabolicBox

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h s t u v x y z r a c C : ℝ} {hh : 0 < h}

def unit : Landscape.Field → Sheet := slice (show (0:ℝ) < 1 from zero_lt_one)

theorem measurable_unit : Measurable unit := (continuous_slice _).measurable

theorem Bounds.unit_law (hb : Bounds ν) (hh : 0 < h) :
    ν.map (kh hh) = ν.map unit := by
  have he : kh hh = unit ∘ rescale hh := funext fun M => (slice_rescale hh M).symm
  apply ProbabilityMeasure.toMeasure_injective
  have hs := congrArg ProbabilityMeasure.toMeasure (hb.scale hh)
  rw [ProbabilityMeasure.toMeasure_map] at hs
  rw [ProbabilityMeasure.toMeasure_map,ProbabilityMeasure.toMeasure_map,he,
    ← Measure.map_map measurable_unit (continuous_rescale hh).measurable,hs]

def shifted (u v : ℝ) : Landscape.Field → Sheet :=
  skew (v-u) ∘ unit ∘ FieldLimit.shift 0 u

theorem measurable_shifted (u v : ℝ) : Measurable (shifted u v) :=
  (continuous_skew _).measurable.comp
    (measurable_unit.comp (FieldLimit.continuous_shift _ _).measurable)

theorem Bounds.shifted_law (hb : Bounds ν) (u v : ℝ) :
    ν.map (shifted u v) = ν.map unit := by
  have he : ν.map unit = ν.map (LandscapeBounds.skew (v-u) ∘ unit) := hb.skew (v-u)
  rw [he]
  apply ProbabilityMeasure.toMeasure_injective
  have hs := congrArg ProbabilityMeasure.toMeasure (hb.translation 0 u)
  rw [ProbabilityMeasure.toMeasure_map] at hs
  rw [ProbabilityMeasure.toMeasure_map,ProbabilityMeasure.toMeasure_map,shifted,← Function.comp_assoc,
    ← Measure.map_map ((continuous_skew _).measurable.comp measurable_unit)
      (FieldLimit.continuous_shift _ _).measurable,hs]

theorem shifted_apply (u v : ℝ) (M : Landscape.Field) (x y : ℝ) :
    shifted u v M (x,y) + (x-y)^2 = unit M (x+u,y+v) + (x+u-(y+v))^2 := by
  change M (FieldLimit.shiftPoint 0 u (atTimes zero_lt_one (x,y+(v-u)))) +
    ((x-y-(v-u))^2-(x-y)^2) + (x-y)^2 = M (atTimes zero_lt_one (x+u,y+v)) + _
  rw [show FieldLimit.shiftPoint 0 u (atTimes zero_lt_one (x,y+(v-u))) =
      atTimes zero_lt_one (x+u,y+v) by
    apply Subtype.ext
    simp [FieldLimit.shiftPoint,atTimes]
    ring]
  ring

def hit (u v a : ℝ) : Set Sheet :=
  {S | ∃ x ∈ Icc u (u+1), ∃ y ∈ Icc v (v+1), a < |S (x,y)+(x-y)^2|}

theorem measurableSet_hit (u v a : ℝ) : MeasurableSet (hit u v a) := by
  apply IsOpen.measurableSet
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro S ⟨x,hx,y,hy,hs⟩
  have hc : Continuous (fun S : Sheet => |S (x,y)+(x-y)^2|) :=
    ((continuous_eval_const _).add continuous_const).abs
  filter_upwards [hc.continuousAt (Ioi_mem_nhds hs)] with S' hs'
  exact ⟨x,hx,y,hy,hs'⟩

theorem hit_iff (u v a : ℝ) (M : Landscape.Field) :
    unit M ∈ hit u v a ↔ shifted u v M ∈ hit 0 0 a := by
  constructor
  · rintro ⟨x,⟨hx,hx'⟩,y,⟨hy,hy'⟩,h⟩
    refine ⟨x-u,⟨by linarith,by linarith⟩,y-v,⟨by linarith,by linarith⟩,?_⟩
    rwa [shifted_apply,sub_add_cancel,sub_add_cancel]
  · rintro ⟨x,⟨hx,hx'⟩,y,⟨hy,hy'⟩,h⟩
    rw [shifted_apply] at h
    exact ⟨x+u,⟨by linarith,by linarith⟩,y+v,⟨by linarith,by linarith⟩,h⟩

theorem Bounds.hit_eq (hb : Bounds ν) (hh : 0 < h) (u v a : ℝ) :
    (ν : Measure Landscape.Field).real ((kh hh) ⁻¹' hit u v a) =
      (ν : Measure Landscape.Field).real (unit ⁻¹' hit 0 0 a) := by
  have he := congrArg ProbabilityMeasure.toMeasure (hb.unit_law hh)
  have hs := congrArg ProbabilityMeasure.toMeasure (hb.shifted_law u v)
  simp only [ProbabilityMeasure.toMeasure_map] at he hs
  have ht : unit ⁻¹' hit u v a = shifted u v ⁻¹' hit 0 0 a := Set.ext (hit_iff u v a)
  rw [← map_measureReal_apply (continuous_kh hh).measurable (measurableSet_hit ..),he,
    map_measureReal_apply measurable_unit (measurableSet_hit ..),ht,
    ← map_measureReal_apply (measurable_shifted ..) (measurableSet_hit ..),hs,
    map_measureReal_apply measurable_unit (measurableSet_hit ..)]

end LPP.LandscapeBounds
