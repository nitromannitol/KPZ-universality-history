module

public import LPP.SelectedCoordinates.Translation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # A dimension-free Taylor estimate in the sum of coordinate displacements -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}
variable [Fintype ι] [DecidableEq ι] {F G : (ι → ℝ) → ℝ}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C K B : ℝ}

def size (x : ι → ℝ) : ℝ := ∑ b, |x b|

omit [DecidableEq ι] in
theorem size_nonneg (x : ι → ℝ) : 0 ≤ size x :=
  Finset.sum_nonneg fun _ _ => abs_nonneg _

omit [DecidableEq ι] in
theorem dot_bound (x e : ι → ℝ) (hb : ∀ b, |x b| ≤ B) :
    |∑ b, x b * e b| ≤ B * size e := by
  rw [size,Finset.mul_sum]
  exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun b _ => by
    rw [abs_mul]; exact mul_le_mul_of_nonneg_right (hb _) (abs_nonneg _))

theorem line_deriv (hg : ContDiff ℝ 1 G) (x e : ι → ℝ) (t : ℝ) :
    HasDerivAt (fun u : ℝ => G (x + u • e))
      (∑ b, testPartial G b (x + t • e) * e b) t := by
  have h : HasDerivAt (fun u : ℝ => x + u • e) e t := by
    simpa using ((hasDerivAt_id' t).smul_const e).const_add x
  rw [← derivative_as_sum]
  exact ((hg.differentiable one_ne_zero) _).hasFDerivAt.comp_hasDerivAt t h

theorem gradient_bound (hg : ContDiff ℝ 1 G) (hb : ∀ b y, |testPartial G b y| ≤ B)
    (x e : ι → ℝ) :
    |G (x + e) - G x| ≤ B * size e := by
  have he := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun t _ => (line_deriv hg x e t).hasDerivWithinAt)
    (fun t _ => by rw [Real.norm_eq_abs]; exact dot_bound _ e (fun b => hb b _))
    (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)
  simpa [Real.norm_eq_abs] using he

theorem taylor_bound (hf : ContDiff ℝ 1 F) (hg : ∀ b, ContDiff ℝ 1 (testPartial F b))
    (hb : ∀ b c y, |testPartial (testPartial F b) c y| ≤ B) (hB : 0 ≤ B)
    (x e : ι → ℝ) :
    |F (x + e) - F x - ∑ b, testPartial F b x * e b| ≤ B * size e ^ 2 := by
  let A := ∑ b, testPartial F b x * e b
  have hd (t : ℝ) := (line_deriv hf x e t).sub ((hasDerivAt_id' t).mul_const A)
  have hm (t : ℝ) (ht : t ∈ Icc (0:ℝ) 1) :
      ‖(∑ b, testPartial F b (x + t • e) * e b) - 1 * A‖ ≤ B * size e * size e := by
    rw [Real.norm_eq_abs,one_mul,show A = _ from rfl,← Finset.sum_sub_distrib]
    simp_rw [← sub_mul]
    refine dot_bound (fun b => testPartial F b (x + t • e) - testPartial F b x) e ?_
    intro b
    refine (gradient_bound (hg b) (hb b) x (t • e)).trans (mul_le_mul_of_nonneg_left ?_ hB)
    exact Finset.sum_le_sum fun a _ => by
      rw [Pi.smul_apply,smul_eq_mul,abs_mul,abs_of_nonneg ht.1]
      exact mul_le_of_le_one_left (abs_nonneg _) ht.2
  have he := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun t _ => (hd t).hasDerivWithinAt) hm (left_mem_Icc.mpr zero_le_one)
      (right_mem_Icc.mpr zero_le_one)
  rw [sub_right_comm]
  simpa only [Pi.sub_apply,A,id_eq,one_smul,zero_smul,add_zero,zero_mul,sub_zero,one_mul,
    Real.norm_eq_abs,abs_one,mul_one,sq,mul_assoc] using he

end LPP.SelectedCoordinates
