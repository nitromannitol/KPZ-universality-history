module

public import LPP.Support.QuantileConvex
public import LPP.LowerTail.Prekopa
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Quantitative interpolation for a finite affine maximum, p. 63

The correction costs one squared Euclidean distance. Neither the
number of coefficient rows nor the dimension enters the constant.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Support
open LowerTail

variable {n : ℕ} {ι : Type*} [Fintype ι] [Nonempty ι]
  {a : ι → Fin n → ℝ} {b : ι → ℝ} {s ε : ℝ}

@[fun_prop] theorem continuous_affineMax (a : ι → Fin n → ℝ) (b : ι → ℝ) :
    Continuous (affineMax a b) := by
  exact Continuous.finset_sup'_apply
    (f := fun j (w : Fin n → ℝ) => b j + ∑ i, a j i * w i)
    Finset.univ_nonempty (fun _ _ => by fun_prop)

/-- Pass coordinatewise upper bounds through the finite maximum.
The error in each coordinate is weighted by at most ε. -/
theorem affineMax_segment {x y z e : Fin n → ℝ}
    (ha : ∀ j i, a j i ∈ Icc (0:ℝ) ε) (b : ι → ℝ)
    (hs : s ∈ Icc (0:ℝ) 1) (he : ∀ i, 0 ≤ e i)
    (hz : ∀ i, z i ≤ (1-s)*x i + s*y i + e i) :
    affineMax a b z ≤ (1-s)*affineMax a b x + s*affineMax a b y + ε*∑ i, e i := by
  refine affineMax_le_iff.mpr fun j => ?_
  calc
    _ ≤ b j + ∑ i, (a j i * ((1-s)*x i + s*y i) + ε*e i) := by
      refine add_le_add le_rfl (Finset.sum_le_sum fun i _ => ?_)
      refine (mul_le_mul_of_nonneg_left (hz i) (ha j i).1).trans ?_
      rw [mul_add (a j i)]
      exact add_le_add le_rfl (mul_le_mul_of_nonneg_right (ha j i).2 (he i))
    _ = (1-s)*(b j + ∑ i, a j i*x i) + s*(b j + ∑ i, a j i*y i) + ε*∑ i, e i := by
      simp only [mul_add,Finset.sum_add_distrib,Finset.mul_sum,mul_left_comm (a j _)]
      ring
    _ ≤ _ := add_le_add (add_le_add
      (mul_le_mul_of_nonneg_left (affineMax_le_iff.mp le_rfl j) (sub_nonneg.mpr hs.2))
      (mul_le_mul_of_nonneg_left (affineMax_le_iff.mp le_rfl j) hs.1)) le_rfl

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
  {g : ℝ → ℝ} {C R : ℝ}

def quantileMax (g : ℝ → ℝ) (a : ι → Fin n → ℝ) (b : ι → ℝ) (x : Fin n → ℝ) : ℝ :=
  affineMax a b (fun i => hμ.logQuantile (g (x i)))

@[fun_prop] theorem continuous_quantileMax (hg : ∀ x, g x < 0) (hc : Continuous g)
    (a : ι → Fin n → ℝ) (b : ι → ℝ) : Continuous (quantileMax hμ g a b) := by
  have h : Continuous (fun x => hμ.logQuantile (g x)) :=
    (hμ.convexOn_logQuantile.continuousOn isOpen_Iio).comp_continuous hc hg
  exact (continuous_affineMax a b).comp (continuous_pi fun i => h.comp (continuous_apply i))

variable (hg : ∀ x, g x < 0) (hd : Differentiable ℝ g) (hd' : Differentiable ℝ (deriv g))
  (hC : 0 ≤ C) (h₂ : ∀ x, x ≤ R → C * g x ≤ deriv (deriv g) x)
  (ha : ∀ j i, a j i ∈ Icc (0:ℝ) ε) (b : ι → ℝ)

include hg hd hd' hC h₂ ha

theorem quantileMax_segment {x y : Fin n → ℝ} (hs : s ∈ Icc (0:ℝ) 1)
    (hx : ∀ i, x i ≤ R) (hy : ∀ i, y i ≤ R) :
    quantileMax hμ g a b (fun i => (1-s)*x i + s*y i) ≤
      (1-s)*quantileMax hμ g a b x + s*quantileMax hμ g a b y +
        ε*((C/2)*s*(1-s))*∑ i, (x i-y i)^2 := by
  rw [mul_assoc ε, Finset.mul_sum]
  have h₁ := sub_nonneg.mpr hs.2
  have h₀ := hs.1
  exact affineMax_segment (e := fun i => (C/2)*s*(1-s)*(x i-y i)^2) ha b hs
    (fun _ => by positivity)
    (fun i => logQuantile_segment hμ hg hd hd' hC h₂ hs (hx i) (hy i))

end LPP.Support
