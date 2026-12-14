module

public import LPP.Burke.Drift
import Mathlib.Tactic.LinearCombination
public import LPP.TwoSided.Gaussian
public import Mathlib.Probability.Independence.CharacteristicFunction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # A Laplace increment as Brownian motion at an exponential time -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Evolution TwoSided Complex

theorem transform (a : ℂ) (ha : a.re ≤ 0) :
    (∫ x : ℝ, Complex.exp (a*x) ∂DV.weights) = 1/(1-a) := by
  have h := integral_withDensity_eq_integral_toReal_smul
    (μ:=volume) (measurable_exponentialPDFReal 1).ennreal_ofReal (by simp)
    (fun x : ℝ => Complex.exp (a*x))
  have he (x : ℝ) : (exponentialPDF 1 x).toReal • Complex.exp (a*x) =
      (Ici (0:ℝ)).indicator (fun t : ℝ => Complex.exp ((a-1)*t)) x := by
    rw [exponentialPDF_eq,Set.indicator]
    by_cases hx : 0 ≤ x
    · simp only [mem_Ici,hx,ite_true,one_mul,ENNReal.toReal_ofReal (Real.exp_pos _).le,
        real_smul,Complex.ofReal_exp,Complex.ofReal_neg,← Complex.exp_add]
      congr 1
      ring
    · simp [hx]
  change (∫ x : ℝ, Complex.exp (a*x) ∂DV.weights) =
    ∫ x : ℝ, (exponentialPDF 1 x).toReal • Complex.exp (a*x) at h
  rw [h]
  simp_rw [he]
  have ht : (a-1).re < 0 := by simp; linarith
  rw [integral_indicator measurableSet_Ici,integral_Ici_eq_integral_Ioi,
    integral_exp_mul_complex_Ioi ht,Complex.ofReal_zero,mul_zero,Complex.exp_zero,
    ← neg_sub 1 a,neg_div_neg_eq]

theorem char_unit (t : ℝ) : charFun DV.weights t = 1 / (1 - t * I) := by
  rw [charFun_apply_real,← transform ((t:ℂ)*I) (by simp)]
  exact integral_congr_ae (ae_of_all _ fun x => congrArg Complex.exp (mul_right_comm _ _ _))

theorem char_steps (t : ℝ) :
    charFun (difference (1/2)) t = 1 / (1 + 4 * (t:ℂ)^2) := by
  have hm : (DV.weights.prod DV.weights).map (fun z => 2*z.1+(-2)*z.2) = difference (1/2) := by
    have he : (fun z : ℝ × ℝ => 2*z.1+(-2)*z.2) =
        (fun z => z.1/(1/2)-z.2/(1-1/2)) := by ext; ring
    rw [he]
    exact difference_unit symmetric_rate
  let P (c : ℝ) : Measure ℝ := DV.weights.map (c*·)
  have hp (c : ℝ) : IsProbabilityMeasure (P c) :=
    (Measure.isProbabilityMeasure_map_iff (measurable_const_mul c).aemeasurable).mpr inferInstance
  have h := congrFun (charFun_map_add_prod_eq_mul (μ:=P 2) (ν:=P (-2))) t
  unfold P at h
  rw [Measure.map_prod_map _ _ (by fun_prop) (by fun_prop),Measure.map_map (by fun_prop)
    (by fun_prop),Pi.mul_apply,charFun_map_mul,charFun_map_mul,char_unit,char_unit] at h
  rw [← hm]
  refine h.trans ?_
  rw [div_mul_div_comm,one_mul]
  congr 1
  push_cast
  linear_combination -(4 * (t:ℂ)^2) * Complex.I_sq

def atClock (z : ℝ × Curve) := z.2 (8*z.1)

@[fun_prop] theorem measurable_atClock : Measurable atClock :=
  (continuous_snd.eval (continuous_const.mul continuous_fst)).measurable

variable {W : ProbabilityMeasure Curve}

theorem clock_law (hW : IsBrownian W) :
    MeasurePreserving atClock (DV.weights.prod (W : Measure Curve)) (difference (1/2)) := by
  have := difference_probability symmetric_rate
  refine ⟨measurable_atClock, Measure.ext_of_charFun ?_⟩
  funext t
  let G (x : ℝ) := Complex.exp (t*x*I)
  have hG : Measurable G := by unfold G; fun_prop
  have hi : Integrable (fun z => G (atClock z)) (DV.weights.prod (W : Measure Curve)) := by
    refine (integrable_const (1:ℝ)).mono' (hG.comp measurable_atClock).aestronglyMeasurable
      (ae_of_all _ fun z => ?_)
    simp [G,Complex.norm_exp]
  have hn' : (-(4 * (t:ℂ)^2)).re ≤ 0 := by
    rw [show -(4 * (t:ℂ)^2) = ((-(4*t^2):ℝ):ℂ) by push_cast; rfl,Complex.ofReal_re]
    nlinarith [sq_nonneg t]
  rw [char_steps,charFun_apply_real,integral_map measurable_atClock.aemeasurable
    hG.aestronglyMeasurable,integral_prod _ hi,show (1:ℂ) + 4*(t:ℂ)^2 = 1 - -(4*(t:ℂ)^2) by ring,
    ← transform _ hn']
  have hn : ∀ᵐ x ∂DV.weights, 0 < x := by
    rw [ae_iff]
    change DV.weights (Ioi 0)ᶜ = 0
    rw [measure_compl measurableSet_Ioi (measure_ne_top DV.weights _),measure_univ]
    simp [DV.weights,survival zero_lt_one]
  refine integral_congr_ae ?_
  filter_upwards [hn] with x hx
  have he := charFun_gaussianReal (μ:=0) (v:=‖8*x‖₊) t
  conv_lhs =>
    change ∫ w : Curve, G (w (8*x)) ∂(W : Measure Curve)
    rw [← integral_map (hW.eval_law (8*x)).aemeasurable hG.aestronglyMeasurable,
      (hW.eval_law (8*x)).map_eq]
    unfold G
    rw [← charFun_apply_real]
  rw [he]
  simp only [Complex.ofReal_zero,mul_zero,zero_mul,zero_sub,
    coe_nnNorm,Real.norm_eq_abs,abs_of_pos (show 0 < 8*x by positivity)]
  congr 1
  push_cast
  ring

end LPP.Burke
