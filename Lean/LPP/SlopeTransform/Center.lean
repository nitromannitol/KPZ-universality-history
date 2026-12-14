module

public import LPP.SlopeTransform.Real
public import LPP.ReferenceEquilibrium.Shift
public import LPP.SlopeCycle.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Translation of a local copy to the origin, pp. 160–161 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.SlopeTransform
open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

open ReferenceEquilibrium (rebase rebase_apply continuous_rebase rebase_law)
open StripLaw (Family)
variable {S : Finset ℝ} {Q : ProbabilityMeasure (Family S)} {p q : ℝ}

def center (h y : ℝ) (w : Sample) : Sample :=
  (rebase y w.1,FieldLimit.shift 0 (h^(2/3:ℝ)*y) w.2)

theorem center_law (hW : IsBrownian W) (ht : T1 ν) (h y : ℝ) :
    MeasurePreserving (center h y) (WK W ν) (WK W ν) := by
  have hb : MeasurePreserving (rebase y) (W : Measure Curve) (W : Measure Curve) :=
    ⟨(continuous_rebase y).measurable,congrArg ProbabilityMeasure.toMeasure (rebase_law hW y)⟩
  have hk : MeasurePreserving (FieldLimit.shift 0 (h^(2/3:ℝ)*y))
      (ν : Measure Landscape.Field) (ν : Measure Landscape.Field) :=
    ⟨(FieldLimit.continuous_shift ..).measurable,
      congrArg ProbabilityMeasure.toMeasure (ht.translation ..)⟩
  exact hb.prod hk

theorem center_kh (hh : 0 < h) (y : ℝ) (w : Sample) (u v : ℝ) :
    kh hh (center h y w).2 (u,v) = kh hh w.2 (y+u,y+v) := by
  rw [kh_apply,kh_apply,center,FieldLimit.shift_apply]
  simp [FieldLimit.shiftPoint,atTimes,mul_add,add_comm]

theorem center_value (hh : 0 < h) (w : Sample) {g : Curve}
    (hf : ∀ u : ℝ, |u| ≤ r/2 → f (y+u) - f y = g (0+u) - g 0) :
    value hh r f y w = value hh r g 0 (center h y w) := by
  have he : (fun u : StripLaw.Interval r =>
      localScore (kh hh w.2) (input 0 w.1 + f) y u) =
      (fun u : StripLaw.Interval r =>
        localScore (kh hh (center h y w).2) (input 0 (center h y w).1 + g) 0 u) := by
    funext u
    rw [localScore,localScore,center_kh]
    have ha := hf u (abs_le.mpr u.property)
    simp only [ContinuousMap.add_apply,input_apply,center,rebase_apply,zero_add,add_zero,
      add_comm (u:ℝ) y] at ha ⊢
    linarith only [ha]
  unfold value truncated
  rw [he]

theorem center_change (hh : 0 < h) (y r : ℝ) (w : Sample) :
    truncated r (kh hh w.2) (input 0 w.1) y = change hh r (center h y w) := by
  simpa only [value,change,add_zero] using
    (center_value (f:=0) (g:=0) (r:=r) (y:=y) hh w (by intros; simp))

theorem local_transform (hW : IsBrownian W) (ht : T1 ν) (hh : 0 < h) (hr : 0 ≤ r)
    (hq : StripLaw.Coupled ν hh r ε Q) (i : S)
    (hf : ∀ u : ℝ, |u| ≤ r → f (i+u) - f i = if u ≤ 0 then p*u else q*u) :
    ((∫ w, Real.exp ((p-q)/2 * SlopeCycle.localD hh r f i w) ∂LocalChange.joint W Q : ℝ) : ℂ)
      = Jr W ν hh r p q := by
  let X := fun w => Real.exp ((p-q)/2 * value hh r (bend r p q) 0 w)
  have hm : Measurable X :=
    Real.continuous_exp.measurable.comp (measurable_const.mul (measurable_value hh hr _ _))
  have hp := (center_law hW ht h i).comp (project W hq (some i))
  rw [Jr,J_real hW hh hr le_rfl]
  congr 1
  change _ = ∫ w, X w ∂WK W ν
  rw [← hp.map_eq,integral_map hp.measurable.aemeasurable hm.aestronglyMeasurable]
  refine integral_congr_ae (.of_forall fun w => ?_)
  have hv := center_value (f:=f) (y:=i) (r:=r) (g:=bend r p q) hh (select (some i) w)
    (fun u hu => (hf u (by linarith)).trans (bend_sub hr p q (by linarith)).symm)
  exact congrArg (fun d => Real.exp ((p-q)/2*d)) hv

end LPP.SlopeTransform
