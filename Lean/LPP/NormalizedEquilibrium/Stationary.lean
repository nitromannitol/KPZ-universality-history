module

public import LPP.NormalizedEquilibrium.Basic
import Mathlib.Tactic.Positivity

/-! # Brownian stationarity for the normalized kernel -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NormalizedEquilibrium
open Landscape Evolution TwoSided ParabolicBox HeightChange

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m r : ℝ} {w f : Curve} {M : Landscape.Field}

theorem stationary (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h) (m : ℝ) :
    (WK W ν).map (pinned hh m) = (W.map (input m) : Measure Curve) := by
  let r := h^(1/3:ℝ)
  have hr : 0 < r := by unfold r; positivity
  have hp := pull_preserving hW ν hr
  have hs := (ht.forward hW hh (m/r)).stationary
  have he : pinned hh m = zoom r ∘ increments hh (m/r) ∘ pull r := rfl
  have hz := (continuous_zoom r).measurable
  have hi := measurable_increments hh (m/r)
  have hw : (W : Measure Curve).map (TwoSided.scale (r^2)) = W :=
    congrArg ProbabilityMeasure.toMeasure (hW.scale_eq (sq_pos_of_pos hr))
  have heq : zoom r ∘ input (m/r) = input m ∘ TwoSided.scale (r^2) := funext (zoom_input hr m)
  rw [he,← Measure.map_map hz (hi.comp hp.measurable),← Measure.map_map hi hp.measurable,
    hp.map_eq]
  change (((W : Measure Curve).prod (ν : Measure Landscape.Field)).map _).map _ = _
  rw [hs,ProbabilityMeasure.toMeasure_map,Measure.map_map hz (continuous_input _).measurable,
    heq,← Measure.map_map (continuous_input _).measurable (continuous_scale _).measurable,
    hw,ProbabilityMeasure.toMeasure_map]

theorem ae_A (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h) (m : ℝ) :
    ∀ᵐ z ∂WK W ν, ∀ x : ℝ, A (kh hh z.2) (input m z.1) x =
      zoom (h^(1/3:ℝ)) (out hh (input (m/h^(1/3:ℝ)) (pull (h^(1/3:ℝ)) z).1) z.2) x := by
  let r := h^(1/3:ℝ)
  have hr : 0 < r := by unfold r; positivity
  filter_upwards [(pull_preserving hW ν hr).quasiMeasurePreserving.ae
    (ht.forward hW hh (m/r)).localized] with z hz
  intro x
  have h₁ := normalized_A hh hr rfl hz x
  change A (kh hh z.2) (zoom r (input (m/r) (TwoSided.scale (r⁻¹^2) z.1))) x = _ at h₁
  rw [zoom_pull hr] at h₁
  exact h₁

theorem ae_pinned (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h) (m : ℝ) :
    ∀ᵐ z ∂WK W ν, ∀ x : ℝ, pinned hh m z x =
      A (kh hh z.2) (input m z.1) x - A (kh hh z.2) (input m z.1) 0 := by
  filter_upwards [ae_A ht hW hh m] with z hz
  intro x
  rw [hz,hz]
  simp only [pinned,zoom,ContinuousMap.coe_mk,increments_apply,pull,Prod.map,id_eq,
    mul_zero,sub_div]

theorem ae_zero (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h) (m : ℝ) :
    (fun z => A (kh hh z.2) (input m z.1) 0) =ᵐ[WK W ν]
      (fun z => Drift.atZero hh (m/h^(1/3:ℝ)) (pull (h^(1/3:ℝ)) z) / h^(1/3:ℝ)) := by
  filter_upwards [ae_A ht hW hh m] with z hz
  rw [hz]
  simp only [zoom,ContinuousMap.coe_mk,mul_zero,Drift.atZero,pull,Prod.map,id_eq]

end LPP.NormalizedEquilibrium
