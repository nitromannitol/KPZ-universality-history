module

public import LPP.ThreeBrownian.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # First and centered second differences of a Gaussian translate -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

def weight (q x : ℝ) := Real.exp (q*x-q^2/2)

theorem weight_int (q : ℝ) : Integrable (weight q) normal := by
  unfold weight
  simp only [sub_eq_add_neg,Real.exp_add]
  exact (integrable_exp_mul_gaussianReal q).mul_const _

theorem shifted {f : ℝ → ℝ} (hf : Measurable f) (q : ℝ) :
    (∫ x,f (x+q) ∂normal) = ∫ x,weight q x*f x ∂normal := by
  rw [← integral_map (show Measurable (fun x : ℝ => x+q) by fun_prop).aemeasurable
    hf.aestronglyMeasurable,gaussianReal_map_add_const,zero_add,
    integral_gaussianReal_eq_integral_smul one_ne_zero,
    integral_gaussianReal_eq_integral_smul one_ne_zero]
  apply integral_congr_ae
  filter_upwards with x
  simp only [smul_eq_mul,gaussianPDFReal,weight,NNReal.coe_one]
  rw [show -(x-q)^2 / (2*1) = -(x-0)^2 / (2*1) + (q*x-q^2/2) by ring,Real.exp_add]
  ring

theorem weight_mean (q : ℝ) : ∫ x,weight q x ∂normal = 1 := by
  simpa using (shifted (f:=fun _ => 1) measurable_const q).symm

def variation : ℝ := 2 * (∫ x, |x| + 1 ∂normal)

theorem variation_nonneg : 0 ≤ variation :=
  mul_nonneg (by norm_num) (integral_nonneg fun _ => by positivity)

theorem weight_first {q : ℝ} (hq : |q| ≤ 2) :
    (∫ x, |weight q x-1| ∂normal) ≤ variation * |q| := by
  have hg : Integrable (fun x : ℝ => |x| + 1) normal := by
    have ha : Integrable (fun x => Real.exp (1*x) + Real.exp (-1*x)) normal :=
      (integrable_exp_mul_gaussianReal _).add (integrable_exp_mul_gaussianReal _)
    refine ha.mono' (by fun_prop) (.of_forall fun x => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (by positivity),one_mul,neg_one_mul]
    rcases le_total 0 x with hx|hx
    · rw [abs_of_nonneg hx]
      exact (Real.add_one_le_exp _).trans (le_add_of_nonneg_right (Real.exp_pos _).le)
    rw [abs_of_nonpos hx]
    exact (Real.add_one_le_exp _).trans (le_add_of_nonneg_left (Real.exp_pos _).le)
  have hi : Integrable (fun x => weight q x-1) normal := (weight_int q).sub (integrable_const _)
  calc
    _ ≤ ∫ x,(weight q x-1) + 2*|q| * (|x|+1) ∂normal := by
      refine integral_mono hi.abs (hi.add (hg.const_mul _)) fun x => ?_
      change |weight q x - 1| ≤ weight q x - 1 + 2*|q| * (|x|+1)
      apply abs_le.mpr
      constructor
      · have hs := Real.add_one_le_exp (q*x-q^2/2)
        have hc := neg_le_abs (q*x)
        rw [abs_mul] at hc
        have hh := mul_le_mul_of_nonneg_right hq (abs_nonneg q)
        unfold weight
        nlinarith only [hs,hc,hh,sq_abs q]
      · exact le_add_of_nonneg_right (by positivity)
    _ = _ := by
      rw [integral_add hi (hg.const_mul _),integral_sub (weight_int _) (integrable_const _),
        integral_const_mul,weight_mean]
      simp only [integral_const,probReal_univ,one_smul,variation]
      ring

theorem weight_second (q : ℝ) :
    (∫ x, |weight q x + weight (-q) x - 2| ∂normal) ≤ 2*q^2 := by
  have hi : Integrable (fun x => weight q x + weight (-q) x - 2) normal :=
    ((weight_int q).add (weight_int (-q))).sub (integrable_const _)
  calc
    _ ≤ ∫ x,(weight q x + weight (-q) x - 2) + 2*q^2 ∂normal := by
      refine integral_mono hi.abs (hi.add (integrable_const _)) fun x => ?_
      change |weight q x + weight (-q) x - 2| ≤ weight q x + weight (-q) x - 2 + 2*q^2
      apply abs_le.mpr
      constructor
      · unfold weight
        linarith only [Real.add_one_le_exp (q*x-q^2/2),Real.add_one_le_exp (-q*x-(-q)^2/2)]
      · exact le_add_of_nonneg_right (by positivity)
    _ = _ := by
      have hj : Integrable (fun x => weight q x + weight (-q) x) normal :=
        (weight_int _).add (weight_int _)
      rw [integral_add hi (integrable_const _),integral_sub hj
        (integrable_const _),integral_add (weight_int _) (weight_int _),weight_mean,weight_mean]
      simp only [integral_const,probReal_univ,one_smul]
      ring

variable {B : ℝ} {f g : ℝ → ℝ}

theorem bounded_mul_int (hf : Measurable f) (hb : ∀ x, |f x| ≤ B) (hg : Integrable g normal) :
    Integrable (fun x => g x * f x) normal :=
  hg.mul_bdd hf.aestronglyMeasurable (c:=B) (.of_forall fun x => by rw [Real.norm_eq_abs]; exact hb x)

theorem weighted_le (hf : Measurable f) (hb : ∀ x, |f x| ≤ B) (hg : Integrable g normal)
    {c : ℝ} (h : (∫ x, |g x| ∂normal) ≤ c) : |∫ x, g x*f x ∂normal| ≤ c * B := by
  refine (abs_integral_le_integral_abs).trans ?_
  refine (integral_mono (bounded_mul_int hf hb hg).abs (hg.abs.mul_const B) ?_).trans ?_
  · intro x
    change |g x * f x| ≤ |g x| * B
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (hb x) (abs_nonneg _)
  rw [integral_mul_const]
  exact mul_le_mul_of_nonneg_right h ((abs_nonneg _).trans (hb 0))

theorem bounded_int {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {f : Ω → ℝ} (hf : Measurable f) (hb : ∀ x, |f x| ≤ B) : Integrable f P :=
  (integrable_const B).mono' hf.aestronglyMeasurable (.of_forall fun x =>
    by rw [Real.norm_eq_abs]; exact hb x)

theorem shift_first {q : ℝ} (hq : |q| ≤ 2) (hf : Measurable f) (hb : ∀ x, |f x| ≤ B) :
    |(∫ x, f (x+q) ∂normal) - (∫ x, f x ∂normal)| ≤ variation * |q| * B := by
  rw [shifted hf,← integral_sub (bounded_mul_int hf hb (weight_int q)) (bounded_int hf hb)]
  simpa only [sub_mul,one_mul] using weighted_le hf hb
    (show Integrable (fun x => weight q x-1) normal from (weight_int q).sub (integrable_const _))
    (weight_first hq)

theorem shift_second (q : ℝ) (hf : Measurable f) (hb : ∀ x, |f x| ≤ B) :
    |(∫ x, f (x+q) ∂normal) + (∫ x, f (x + -q) ∂normal) - 2*(∫ x, f x ∂normal)| ≤
      2*q^2 * B := by
  have hi := bounded_mul_int hf hb (weight_int q)
  have hj := bounded_mul_int hf hb (weight_int (-q))
  have hk : Integrable f normal := bounded_int hf hb
  have hs : Integrable (fun x => weight q x*f x + weight (-q) x*f x) normal := hi.add hj
  rw [shifted hf,shifted hf,← integral_add hi hj,← integral_const_mul,
    ← integral_sub hs (hk.const_mul _)]
  simpa only [sub_mul,add_mul] using weighted_le hf hb
    (show Integrable (fun x => weight q x + weight (-q) x-2) normal from
      ((weight_int _).add (weight_int _)).sub (integrable_const _)) (weight_second q)

end LPP.ThreeBrownian

