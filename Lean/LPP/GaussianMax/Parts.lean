module

public import LPP.GaussianMax.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Integration by parts without inverting the covariance matrix, p. 138 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.GaussianMax

open SmoothMax (U F π blend)
open Profile (testPartial)

variable {ι κ : Type*} [Fintype ι] [Fintype κ] {s t : ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {Y : Ω → ι → ℝ}

variable [DecidableEq ι] {G : (ι → ℝ) → ℝ} {B C : ℝ}

theorem measurable_partial (hG : ContDiff ℝ 1 G) (b : ι) :
    Measurable (testPartial G b) :=
  ((hG.continuous_fderiv one_ne_zero).clm_apply
    (continuous_const (y := (Pi.single b (1:ℝ) : ι → ℝ)))).measurable

private theorem bounded_aux {X : Type*} [MeasurableSpace X] {P : Measure X}
    [IsFiniteMeasure P] {f : X → ℝ} (hm : Measurable f) (h : ∀ x, |f x| ≤ C) :
    Integrable f P :=
  Integrable.of_bound hm.aestronglyMeasurable C
    (ae_of_all _ fun x => (Real.norm_eq_abs _).le.trans (h x))

theorem coordinate_parts (L : ι → κ → ℝ) (i : κ)
    (hG : ContDiff ℝ 1 G) (hb : ∀ y, |G y| ≤ B)
    (hd : ∀ b y, |testPartial G b y| ≤ C) :
    (∫ x, x i * G (vector L x) ∂normal κ) =
      ∑ b, L b i * (∫ x, testPartial G b (vector L x) ∂normal κ) := by
  classical
  let H (b : ι) (x : κ → ℝ) := testPartial G b (vector L x)
  let D (x : κ → ℝ) := ∑ b, L b i * H b x
  have hm (b : ι) : Measurable (H b) := (measurable_partial hG b).comp (measurable_vector L)
  have hi (b : ι) : Integrable (H b) (normal κ) :=
    bounded_aux (hm b) (fun _ => hd _ _)
  have hh (b : ι) : Integrable (fun x => L b i * H b x) (normal κ) := (hi b).const_mul _
  have hD : Integrable D (normal κ) := integrable_finsetSum _ (fun b _ => hh b)
  have he : (∫ x, D x ∂normal κ) = ∑ b, L b i * (∫ x, H b x ∂normal κ) := by
    unfold D
    rw [integral_finsetSum _ (fun b _ => hh b)]
    simp_rw [integral_const_mul]
  refine Eq.trans ?_ he
  have hx : Integrable (fun x => x i * G (vector L x)) (normal κ) :=
    integrable_product (integrable_eval i) (hG.continuous.measurable.comp (measurable_vector L))
      (fun _ => hb _)
  rw [integral_update i hx,integral_update i hD]
  refine integral_congr_ae (ae_of_all _ fun x => ?_)
  simp only [Function.update_self]
  refine scalar_parts (B:=B) (C:=∑ b, |L b i| * C) ?_ ?_ (fun _ => hb _) ?_
  · intro q
    have h := (hG.differentiable one_ne_zero _).hasFDerivAt.comp_hasDerivAt q
      (vector_update_deriv L i x q)
    rw [Profile.derivative_as_sum] at h
    unfold D H
    simp_rw [mul_comm (L _ i)]
    exact h
  · have hd' : Measurable D := Finset.measurable_fun_sum _
      (fun b _ => (hm b).const_mul _)
    exact hd'.comp (by fun_prop)
  intro q
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun b _ => ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (hd b _) (abs_nonneg _)

theorem vector_parts (L : ι → κ → ℝ) (a : ι)
    (hG : ContDiff ℝ 1 G) (hb : ∀ y, |G y| ≤ B)
    (hd : ∀ b y, |testPartial G b y| ≤ C) :
    (∫ x, vector L x a * G (vector L x) ∂normal κ) =
      ∑ b, cov L a b * (∫ x, testPartial G b (vector L x) ∂normal κ) := by
  have hi (i : κ) : Integrable (fun x => L a i * (x i * G (vector L x))) (normal κ) :=
    (integrable_product (integrable_eval i) (hG.continuous.measurable.comp (measurable_vector L))
      (fun _ => hb _)).const_mul _
  simp_rw [show ∀ x, vector L x a * G (vector L x) =
    ∑ i, L a i * (x i * G (vector L x)) from fun x => by
      rw [show vector L x a = ∑ i, L a i * x i from rfl,Finset.sum_mul]
      simp only [mul_assoc]]
  rw [integral_finsetSum _ (fun i _ => hi i)]
  simp_rw [integral_const_mul,fun i => coordinate_parts L i hG hb hd,Finset.mul_sum]
  rw [Finset.sum_comm]
  simp only [cov,Finset.sum_mul,mul_assoc]

end LPP.GaussianMax
