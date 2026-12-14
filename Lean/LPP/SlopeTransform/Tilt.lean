module

public import LPP.SlopeTransform.Basic
public import LPP.BrownianTilt.Holder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Real Gaussian weights and the Cameron–Martin identity at a center -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.SlopeTransform
open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

def bend (r p q : ℝ) : Curve := p • ramp (-r) 0 + q • ramp 0 r

def score (r p q : ℝ) (w : Sample) :=
  p * increment (-r) 0 w.1 + q * increment 0 r w.1

def shift (r p q t : ℝ) (w : Sample) : Sample := (move (bend r p q) t w.1,w.2)

theorem tilt_bend (hW : IsBrownian W) (hr : 0 ≤ r) (p q : ℝ) :
    Tilt (WK W ν) (shift r p q) (score r p q) (p^2*r + q^2*r) := by
  have ht := move_add (scaled hW (neg_nonpos.mpr hr) p) (scaled hW hr q)
    (by intro t w; rw [increment_fixed hr (Or.inl le_rfl)])
  rw [zero_sub,neg_neg,sub_zero] at ht
  exact ht.left (ν : Measure Landscape.Field)

def density (r p q : ℝ) (w : Sample) := weightR r p q (left r w) (right r w)

@[fun_prop] theorem measurable_density (r p q : ℝ) : Measurable (density r p q) := by
  unfold density weightR
  fun_prop

theorem weight_eq (r p q : ℝ) (w : Sample) :
    BrownianTilt.weight (Real.sqrt 2 / 2) (p^2*r + q^2*r) (score r p q w) =
      ENNReal.ofReal (density r p q w) := by
  unfold BrownianTilt.weight density weightR score left right increment
  simp only [input_apply,div_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  congr 2
  ring

theorem moments (hW : IsBrownian W) (hr : 0 ≤ r) :
    Moments (WK W ν) r (left r) (right r) := by
  intro p q
  have ht := (tilt_bend (ν:=ν) hW hr p q).mean (Real.sqrt 2 / 2)
  simp_rw [weight_eq] at ht
  have hn : 0 ≤ᵐ[WK W ν] density r p q := .of_forall fun w => (Real.exp_pos _).le
  have hi := (lintegral_ofReal_ne_top_iff_integrable
    (measurable_density r p q).aestronglyMeasurable hn).mp (by rw [ht]; exact ENNReal.one_ne_top)
  refine ⟨hi,?_⟩
  rw [← ofReal_integral_eq_lintegral_ofReal hi hn] at ht
  exact ENNReal.ofReal_eq_one.mp ht

theorem shift_law (hW : IsBrownian W) (hr : 0 ≤ r) (p q : ℝ) :
    (WK W ν).map (shift r p q (Real.sqrt 2 / 2)) =
      (WK W ν).withDensity (fun w => ENNReal.ofReal (density r p q w)) := by
  have ht := tilt_bend (ν:=ν) hW hr p q
  ext E hE
  have hm : Measurable (E.indicator (1 : Sample → ℝ≥0∞)) := measurable_const.indicator hE
  rw [← lintegral_indicator_one hE,← lintegral_indicator_one hE (μ:=Measure.withDensity _ _),
    lintegral_map hm (ht.act _),ht.law _ _ hm,
    lintegral_withDensity_eq_lintegral_mul _ (measurable_density r p q).ennreal_ofReal hm]
  simp only [Pi.mul_apply,weight_eq]

theorem integral_shift (hW : IsBrownian W) (hr : 0 ≤ r) (p q : ℝ)
    {F : Sample → ℝ} (hF : Measurable F) :
    (∫ w, density r p q w * F w ∂WK W ν) =
      ∫ w, F (shift r p q (Real.sqrt 2 / 2) w) ∂WK W ν := by
  rw [← integral_map ((tilt_bend (ν:=ν) hW hr p q).act _).aemeasurable hF.aestronglyMeasurable,
    shift_law hW hr,integral_withDensity_eq_integral_toReal_smul
      (measurable_density r p q).ennreal_ofReal (.of_forall fun _ => ENNReal.ofReal_lt_top) F]
  simp only [density,weightR,ENNReal.toReal_ofReal (Real.exp_pos _).le,smul_eq_mul]

end LPP.SlopeTransform
