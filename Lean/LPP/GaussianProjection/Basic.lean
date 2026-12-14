module

public import LPP.BrownianGrid.Proposition
public import LPP.BlockMaximum.Basic
public import LPP.SelectedCoordinates.Signed
public import Mathlib.Probability.Distributions.Gaussian.HasGaussianLaw.Independence
public import Mathlib.Probability.Distributions.Gaussian.HasGaussianLaw.Basic
public import Mathlib.Probability.Distributions.Gaussian.Fernique
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Projection on the normalized sum of the increments, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianProjection

open RecoveryBox (Index)
open GaussianMax (normal peak)
open BrownianGrid (Edge W)

variable {a : ℕ}

def G (a : ℕ) (x : Edge a → ℝ) : ℝ := (Real.sqrt (2*(a:ℝ)))⁻¹ * ∑ i, x i

def residual (a : ℕ) (x : Edge a → ℝ) (i : Index a) : ℝ :=
  W a i.val x - ((i.val:ℝ)/Real.sqrt (2*a)) * G a x

@[fun_prop] theorem measurable_G (a : ℕ) : Measurable (G a) := by
  unfold G
  fun_prop

@[fun_prop] theorem measurable_residual (a : ℕ) : Measurable (residual a) := by
  unfold residual
  fun_prop

theorem residual_add (a : ℕ) (x : Edge a → ℝ) (i : Index a) :
    residual a x i + ((i.val:ℝ)/Real.sqrt (2*a)) * G a x = W a i.val x :=
  sub_add_cancel ..

theorem signed_count (i : Index a) :
    ∑ j : Edge a, SelectedCoordinates.ψ i.val j.val = (i.val:ℝ) := by
  have hh := SelectedCoordinates.signed_sum (n:=a) (t:=i.val)
    (abs_le.mpr (Finset.mem_Icc.mp i.property)) (fun t => (t:ℝ))
  rw [← Finset.sum_coe_sort] at hh
  simpa only [Int.cast_add,Int.cast_zero,Int.cast_one,sub_zero,add_sub_cancel_left,mul_one] using hh

theorem G_law (ha : 0 < a) : HasLaw (G a) (gaussianReal 0 1) (normal (Edge a)) := by
  have hs := BrownianGrid.sum_law (Finset.univ : Finset (Edge a))
  rw [Finset.card_univ,BrownianGrid.card_edge] at hs
  have h : HasLaw (fun t : ℝ => (Real.sqrt (2*(a:ℝ)))⁻¹ * t)
      (gaussianReal 0 1) (gaussianReal 0 ((2*a:ℕ):ℝ≥0)) := by
    refine ⟨by fun_prop,?_⟩
    rw [gaussianReal_map_const_mul,mul_zero]
    congr 1
    apply NNReal.eq
    simp only [NNReal.coe_mul,NNReal.coe_mk,NNReal.coe_natCast,NNReal.coe_one,
      Nat.cast_mul,Nat.cast_ofNat,inv_pow,Real.sq_sqrt (by positivity : 0 ≤ 2*(a:ℝ))]
    exact inv_mul_cancel₀ (by positivity)
  have he := h.comp hs
  have heq : (fun t : ℝ => (Real.sqrt (2*(a:ℝ)))⁻¹ * t) ∘
      (∑ i : Edge a, (fun x : Edge a → ℝ => x i)) = G a := by
    ext x
    simp only [Function.comp_apply,Finset.sum_apply,G]
  rwa [heq] at he

theorem memLp_G (ha : 0 < a) : MemLp (G a) 2 (normal (Edge a)) :=
  (G_law ha).hasGaussianLaw.memLp_two

theorem integrable_residual (ha : 0 < a) (i : Index a) :
    Integrable (fun x => residual a x i) (normal (Edge a)) :=
  (BrownianGrid.integrable_W a i.val).sub
    (((G_law ha).hasGaussianLaw.integrable).const_mul _)

end LPP.GaussianProjection
