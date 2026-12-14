module

public import LPP.GaussianProjection.Expected
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Projection formula for the maximum of a Gaussian walk plus offsets, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianProjection

open RecoveryBox (Index)
open GaussianMax (normal peak)
open BrownianGrid (Edge W)

variable {a : ℕ}


theorem projected_integral (ha : 0 < a)
    {f : ℝ × (Index a → ℝ) → ℝ} (hf : Measurable f) :
    (∫ x, f (G a x,residual a x) ∂normal (Edge a)) =
      ∫ w, f (w.1,residual a w.2) ∂(gaussianReal 0 1).prod (normal (Edge a)) := by
  have h := joint_law ha
  have hp := Measure.map_prod_map (gaussianReal 0 1) (normal (Edge a)) measurable_id
    (measurable_residual a)
  rw [Measure.map_id] at hp
  have he := congrArg (fun m => ∫ x, f x ∂m) (h.trans hp)
  rwa [integral_map ((measurable_G a).prodMk (measurable_residual a)).aemeasurable
      hf.aestronglyMeasurable,
    integral_map (measurable_id.prodMap (measurable_residual a)).aemeasurable
      hf.aestronglyMeasurable] at he

variable {r D n p : ℝ}

theorem projection (ha : 0 < a) (hn : 0 < n) (u : Index a → ℝ) (r D p : ℝ) :
    (∫ x, value u r D n p (fun i => W a i.val x) ∂normal (Edge a)) =
      ∫ z, ∫ x, value u r D n (p+s a r D n*z) (residual a x)
        ∂normal (Edge a) ∂gaussianReal 0 1 := by
  let f := fun w : ℝ × (Index a → ℝ) => value u r D n (p+s a r D n*w.1) w.2
  have hm : Measurable f := measurable_value measurable_const _ _ _ (by fun_prop) measurable_snd
  simp_rw [value_projection ha hn]
  refine (projected_integral ha hm).trans (integral_prod _ ?_)
  exact integrable_value measurable_const _ _ _ (by fun_prop)
    ((measurable_residual a).comp measurable_snd) (fun _ => integrable_const _)
    ((integrable_const _).add ((GaussianMax.integrable_normal.comp_fst _).const_mul _))
    (fun i => (integrable_residual ha i).comp_snd _)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {u : Ω → Index a → ℝ}

theorem F_eq (ha : 0 < a) (hn : 0 < n) (hu : Measurable u)
    (hi : ∀ i, Integrable (fun ω => u ω i) P) (r D p : ℝ) :
    F P u r D n p =
      ∫ z, H P u r D n (p + s a r D n*z) ∂gaussianReal 0 1 := by
  let f := fun w : (Ω × ℝ) × (Edge a → ℝ) =>
    value (u w.1.1) r D n (p + s a r D n*w.1.2) (residual a w.2)
  have hf : Integrable f ((P.prod (gaussianReal 0 1)).prod (normal (Edge a))) :=
    integrable_value (hu.comp measurable_fst.fst) _ _ _ (by fun_prop)
      ((measurable_residual a).comp measurable_snd)
      (fun i => ((hi i).comp_fst _).comp_fst _)
      ((integrable_const _).add
        (((GaussianMax.integrable_normal.comp_snd _).comp_fst _).const_mul _))
      (fun i => (integrable_residual ha i).comp_snd _)
  unfold F H
  simp_rw [projection ha hn]
  exact integral_integral_swap (f:=fun ω z => ∫ x, f ((ω,z),x) ∂normal (Edge a))
    hf.integral_prod_left

theorem s_pos (ha : 0 < a) (hr : 0 < r) (hD : 0 < D) (hn : 0 < n) :
    0 < s a r D n := by unfold s; positivity

theorem s_sq (a : ℕ) (hD : 0 ≤ D) (hr : r^2*n = 1) :
    (s a r D n)^2 = D*n/(2*a) := by
  rw [s,div_pow,mul_pow,mul_pow,Real.sq_sqrt hD,Real.sq_sqrt (by positivity)]
  have he : r^2*D*n^2 = D*n := by
    rw [show r^2*D*n^2 = (r^2*n)*(D*n) by ring,hr,one_mul]
  rw [he]

end LPP.GaussianProjection
