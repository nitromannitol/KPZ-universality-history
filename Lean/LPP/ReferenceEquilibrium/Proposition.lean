module

public import LPP.ReferenceEquilibrium.Law
public import LPP.ReferenceEquilibrium.Add
import Mathlib.Tactic.Ring

/-! # Brownian equilibrium for the reference landscape, p. 158 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.ReferenceEquilibrium
open Landscape Evolution TwoSided LandscapeBounds

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {u v h m a : ℝ} {w f : Curve} {M : Landscape.Field}

open HeightChange (WK integrable_zero)
open ParabolicBox (T2)
open ProfileMeasure (Symmetric)

theorem mean_increment (hT : T2 ν) (hW : IsBrownian W) (hh : 0 < h)
    (hs : Symmetric W ν h) (x : ℝ) :
    Integrable (fun z => increments hh 0 z x) (WK W ν) ∧
    (∫ z, increments hh 0 z x ∂WK W ν) = 0 := by
  have hp : MeasurePreserving (input 0) (W : Measure Curve) (W.map (input 0) : Measure Curve) :=
    ⟨(continuous_input _).measurable,rfl⟩
  have hq : MeasurePreserving (increments hh 0) (WK W ν)
      (W.map (input 0) : Measure Curve) :=
    ⟨measurable_increments ..,hs.increments hT hW hh⟩
  have hm : Measurable (fun f : Curve => f x) := ContinuousMap.measurable_eval _
  obtain ⟨hi,he⟩ := input_eval_mean hW x
  exact ⟨hq.integrable_comp_of_integrable (hp.integrable_comp hm.aestronglyMeasurable |>.mp hi),
    (integral_preserving hq hm).trans ((integral_preserving hp hm).symm.trans he)⟩

theorem mean_drift (hb : Bounds ν) (ht : T1 ν) (hT : T2 ν) (hW : IsBrownian W)
    (hs : ∀ {t : ℝ}, 0 < t → Symmetric W ν t) (hh : 0 < h) (m : ℝ) :
    (∫ z, Drift.atZero hh m z ∂WK W ν) = h*m^2/4 := by
  let Q := (WK W ν).map (response hh m)
  have hp : MeasurePreserving (response hh m) (WK W ν) Q :=
    ⟨measurable_response ..,rfl⟩
  have hq : MeasurePreserving (shiftedOutput h m ∘ response hh 0) (WK W ν) Q :=
    ⟨(continuous_shiftedOutput h m).measurable.comp (measurable_response hh 0),
      (response_law hb hT hW hh m).symm⟩
  have hm : Measurable (fun f : Curve => f 0) := ContinuousMap.measurable_eval _
  obtain ⟨hi,he⟩ := mean_increment hT hW hh (hs hh) (m*h/2)
  have hj := integrable_zero hW hT hh 0
  calc
    _ = ∫ z, shiftedOutput h m (response hh 0 z) 0 ∂WK W ν :=
      (integral_preserving hp hm).trans (integral_preserving hq hm).symm
    _ = ∫ z, increments hh 0 z (m*h/2) + Drift.atZero hh 0 z + h*m^2/4 ∂WK W ν := by
      apply integral_congr_ae
      refine ae_of_all _ fun z => ?_
      simp only [shiftedOutput,ContinuousMap.coe_mk,response,increments_apply,Drift.atZero,zero_add]
      ring
    _ = _ := by
      have h₀ := mean_zero hb ht hT hW hs hh
      unfold mean at h₀
      have hij : Integrable (fun z => increments hh 0 z (m*h/2) + Drift.atZero hh 0 z)
          (WK W ν) := hi.add hj
      rw [integral_add hij (integrable_const (h*m^2/4)),integral_add hi hj,he,h₀]
      simp

theorem equilibrium (hb : Bounds ν) (ht : T1 ν) (hT : T2 ν) (hW : IsBrownian W)
    (hs : ∀ {t : ℝ}, 0 < t → Symmetric W ν t) (hh : 0 < h) (m : ℝ) :
    Equilibrium ν W hh m :=
  ⟨localized hT hW hh m,stationary hb hT hW hh (hs hh) m,
    integrable_zero hW hT hh m,mean_drift hb ht hT hW hs hh m⟩

theorem t3 (hb : Bounds ν) (ht : T1 ν) (hT : T2 ν)
    (hs : ∀ {W : ProbabilityMeasure Curve}, IsBrownian W →
      ∀ {h : ℝ}, 0 < h → Symmetric W ν h) : T3 ν :=
  t3_of_forward ht fun {_} hW {_} hh m => equilibrium hb ht hT hW (hs hW) hh m

end LPP.ReferenceEquilibrium
