module

public import LPP.EdgeTests.Measurable
public import LPP.SlopeTransform.Center
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The Gaussian increments and the two endpoint factors of Lemma 14.2 -/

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
open Complex (I)

theorem gaussian (hW : IsBrownian W) (Q : ProbabilityMeasure (Family S))
    {u v : ℝ} (hu : u ≤ v) (ξ : ℝ) :
    (∫ w, phase ξ (B w v - B w u) ∂joint W Q) = (Real.exp (-(v-u)*ξ^2) : ℂ) := by
  let t := ξ * Real.sqrt 2
  let F (z : ℝ) := Complex.exp (t*z*I)
  have hm : Measurable F := by unfold F; fun_prop
  have hd : MeasurePreserving (fun w : Sample S => w.1 v - w.1 u) (joint W Q)
      (gaussianReal 0 ‖v-u‖₊) := by
    have ht : MeasurePreserving (fun w : Curve => w v - w u) (W : Measure Curve)
        (gaussianReal 0 ‖v-u‖₊) := ⟨by fun_prop,(hW.increments u v).map_eq⟩
    exact ht.comp measurePreserving_fst
  calc
    _ = ∫ w : Sample S, F (w.1 v - w.1 u) ∂joint W Q := by
      refine integral_congr_ae (.of_forall fun w => ?_)
      unfold phase B F t
      simp only [input_apply,zero_mul,add_zero]
      push_cast
      congr 1
      ring
    _ = _ := by
      rw [← integral_map hd.measurable.aemeasurable hm.aestronglyMeasurable,hd.map_eq]
      unfold F
      rw [← charFun_apply_real,charFun_gaussianReal,Complex.ofReal_exp]
      simp only [Complex.ofReal_zero,mul_zero,zero_mul,zero_sub,
        coe_nnNorm,Real.norm_eq_abs,abs_of_nonneg (sub_nonneg.mpr hu),t]
      congr 1
      rw [← Complex.ofReal_pow,mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
      push_cast
      ring

def slope (ξ : ℝ) : ℂ := 2 * I * ξ

theorem phase_left (r ξ l u d : ℝ) :
    phase ξ (u-d) = (Real.exp (-r*ξ^2) : ℂ) * term r 0 (slope ξ) l u d := by
  have he : slope ξ ^ 2 = -4 * (ξ:ℂ)^2 := by
    rw [slope,mul_pow,mul_pow,Complex.I_sq]
    ring
  unfold term Z phase
  rw [he,Complex.ofReal_exp,← Complex.exp_add,← Complex.exp_add]
  push_cast
  unfold slope
  congr 1
  ring

theorem phase_right (r ζ l u d : ℝ) :
    phase ζ (l+d) = (Real.exp (-r*ζ^2) : ℂ) * term r (slope ζ) 0 l u d := by
  have he : slope ζ ^ 2 = -4 * (ζ:ℂ)^2 := by
    rw [slope,mul_pow,mul_pow,Complex.I_sq]
    ring
  unfold term Z phase
  rw [he,Complex.ofReal_exp,← Complex.exp_add,← Complex.exp_add]
  push_cast
  unfold slope
  congr 1
  ring

end LPP.EdgeTests
