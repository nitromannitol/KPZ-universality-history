module

public import LPP.EdgeTests.Gaussian
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Identification of exterior factors with local transforms, p. 161 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

open SlopeTransform (Jr J term Z center center_law center_change)

theorem term_integral (hW : IsBrownian W) (ht : T1 ν)
    (hq : StripLaw.Coupled ν hh r ε Q) (hr : 0 ≤ r) (i : S) (p q : ℂ) :
    (∫ w, term r p q (B w i - B w (i-r)) (B w (i+r) - B w i) (d hh r i w) ∂joint W Q) =
      Jr W ν hh r p q := by
  let F (w : SlopeTransform.Sample) := term r p q
    (SlopeTransform.left r w) (SlopeTransform.right r w) (SlopeTransform.change hh r w)
  have hm : Measurable F := by
    have hc := SlopeTransform.measurable_change hh hr
    unfold F term Z
    fun_prop
  have hp := (center_law hW ht h i).comp (LocalChange.project W hq (some i))
  change _ = ∫ w, F w ∂WK W ν
  rw [← hp.map_eq,integral_map hp.measurable.aemeasurable hm.aestronglyMeasurable]
  refine integral_congr_ae (.of_forall fun w => ?_)
  have hc : d hh r i w =
      SlopeTransform.change hh r (center h i (LocalChange.select (some i) w)) :=
    center_change hh i r (LocalChange.select (some i) w)
  dsimp only [Function.comp_apply]
  rw [hc]
  unfold F
  simp only [SlopeTransform.left,SlopeTransform.right,B,SlopeTransform.center,LocalChange.select,
    input_apply,ReferenceEquilibrium.rebase_apply,zero_add,zero_mul,add_zero]
  rw [show -r + (i:ℝ) = i-r by ring,add_comm r (i:ℝ)]
  congr 1 <;> ring

theorem left_factor (hW : IsBrownian W) (ht : T1 ν)
    (hq : StripLaw.Coupled ν hh r ε Q) (hr : 0 ≤ r) (x : S) (ξ : ℝ) :
    (∫ w, leftFactor hh r x ξ true w ∂joint W Q) =
      (∫ w, leftFactor hh r x ξ false w ∂joint W Q) * Jr W ν hh r 0 (slope ξ) := by
  simp only [leftFactor,ite_true,Bool.false_eq_true,ite_false,sub_zero]
  rw [gaussian hW Q (le_add_of_nonneg_right hr),add_sub_cancel_left,
    ← term_integral hW ht hq hr x,← integral_const_mul]
  exact integral_congr_ae (.of_forall fun _ => phase_left ..)

theorem right_factor (hW : IsBrownian W) (ht : T1 ν)
    (hq : StripLaw.Coupled ν hh r ε Q) (hr : 0 ≤ r) (y : S) (ζ : ℝ) :
    (∫ w, rightFactor hh r y ζ true w ∂joint W Q) =
      (∫ w, rightFactor hh r y ζ false w ∂joint W Q) * Jr W ν hh r (slope ζ) 0 := by
  simp only [rightFactor,ite_true,Bool.false_eq_true,ite_false,add_zero]
  rw [gaussian hW Q (sub_le_self _ hr),sub_sub_cancel,← term_integral hW ht hq hr y,
    ← integral_const_mul]
  exact integral_congr_ae (.of_forall fun _ => phase_right ..)

end LPP.EdgeTests
