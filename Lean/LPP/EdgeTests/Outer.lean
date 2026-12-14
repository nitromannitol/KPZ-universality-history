module

public import LPP.EdgeTests.Factors
public import LPP.EdgeTests.Split
public import LPP.SlopeTransform.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The exterior identity and Gaussian attenuation, pp. 161–162 -/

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

open SlopeTransform (Jr)

variable {ψ : (↥O → ℝ) → ℂ}

theorem replaces (hW : IsBrownian W) (ht : T1 ν)
    (hq : StripLaw.Coupled ν hh r ε Q) (hw : Window r O x a b y)
    (hψ : Measurable ψ) (ξ ζ : ℝ) :
    transform W Q hh r O x a b y ψ ξ ζ true =
      transform W Q hh r O x a b y ψ ξ ζ false *
        (Jr W ν hh r 0 (slope ξ) * Jr W ν hh r (slope ζ) 0) := by
  obtain ⟨m,hm⟩ := split_low hW hq hw hψ ξ ζ
  have hr := zero_le_one.trans hw.radius
  rw [hm true,hm false,left_factor hW ht hq hr,right_factor hW ht hq hr]
  ring

theorem decay (hW : IsBrownian W)
    (hq : StripLaw.Coupled ν hh r ε Q) (hw : Window r O x a b y)
    (hψ : Measurable ψ) (hb : ∀ t, ‖ψ t‖ ≤ 1) (ξ ζ : ℝ) :
    ‖transform W Q hh r O x a b y ψ ξ ζ false‖ ≤ Real.exp (-3*r*(ξ^2+ζ^2)) := by
  obtain ⟨m,hm,he⟩ := split_high hW hq hw hψ hb ξ ζ
  rw [he,gaussian hW Q (show (x:ℝ) ≤ a-r by linarith only [hw.left,hw.radius]),
    gaussian hW Q (show (b:ℝ)+r ≤ y by linarith only [hw.right,hw.radius]),
    norm_mul,norm_mul,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,
    abs_of_pos (Real.exp_pos _),abs_of_pos (Real.exp_pos _),← Real.exp_add]
  refine (mul_le_of_le_one_right (Real.exp_pos _).le hm).trans_eq ?_
  rw [hw.left,hw.right]
  congr 1
  ring

end LPP.EdgeTests
