module

public import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A quadratic estimate for the heat comparison

At a space-time maximum the two first-derivative equations control
the positive squares in the logarithmic heat equation. The small
coercive term vanishes after the maximum principle is applied.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Support

namespace Interpolation

def penalty (d z y : ℝ) : ℝ := (z-y)^2 + d*(8+z^2+y^2)

private theorem three_sq (x y z : ℝ) :
    (x+y+z)^2 ≤ 3*(x^2+y^2+z^2) := by
  nlinarith only [sq_nonneg (x-y),sq_nonneg (x-z),sq_nonneg (y-z)]

private theorem scale_sq {a b : ℝ} (ha : 0 ≤ a) (hb : a ≤ b) (x : ℝ) :
    (a*x)^2 ≤ (b*x)^2 := by
  rw [mul_pow,mul_pow]
  exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ha hb 2) (sq_nonneg x)

variable {d t z y f g h : ℝ}

theorem gradient_cost (hd : d ∈ Ioc (0:ℝ) 1) (ht : t ∈ Icc (0:ℝ) 1)
    (hz : 128*g = 2*f + 2*(1+t)*(z-y) + 2*(1+t)*d*z)
    (hy : 128*h = -f + -(2*(1+t)*(z-y)) + 2*(1+t)*d*y) :
    128*(g^2+h^2) ≤ f^2 + (z-y)^2 + d*(z^2+y^2) := by
  have h₁ : 0 ≤ 2*(1+t) := by linarith only [ht.1]
  have h₂ : 2*(1+t) ≤ 4 := by linarith only [ht.2]
  have hh (x : ℝ) : (2*(1+t)*d*x)^2 ≤ 16*(d*x^2) := by
    rw [mul_assoc _ d x]
    apply (scale_sq h₁ h₂ _).trans
    rw [mul_pow,mul_pow]
    have hd' : d^2 ≤ d := pow_le_of_le_one hd.1.le hd.2 (by decide)
    linarith only [mul_le_mul_of_nonneg_right hd' (sq_nonneg x)]
  have h₃ : (128*g)^2 ≤ 3*((2*f)^2 + (4*(z-y))^2 + 16*(d*z^2)) := by
    rw [hz]
    exact (three_sq ..).trans (mul_le_mul_of_nonneg_left
      (add_le_add (add_le_add le_rfl (scale_sq h₁ h₂ _)) (hh z)) (by norm_num))
  have h₄ : (128*h)^2 ≤ 3*(f^2 + (4*(z-y))^2 + 16*(d*y^2)) := by
    rw [hy]
    refine (three_sq ..).trans ?_
    rw [neg_sq,neg_sq]
    exact mul_le_mul_of_nonneg_left
      (add_le_add (add_le_add le_rfl (scale_sq h₁ h₂ _)) (hh y)) (by norm_num)
  linarith only [h₃,h₄,sq_nonneg f,sq_nonneg (z-y),
    mul_nonneg hd.1.le (sq_nonneg z),mul_nonneg hd.1.le (sq_nonneg y)]

/-- In the common translation direction the squared distance has
zero second derivative. The time derivative must be strictly negative. -/
theorem time_negative (hd : d ∈ Ioc (0:ℝ) 1) (ht : t ∈ Icc (0:ℝ) 1)
    {f₂ g₂ h₂ : ℝ}
    (hz : 128*g = 2*f + 2*(1+t)*(z-y) + 2*(1+t)*d*z)
    (hy : 128*h = -f + -(2*(1+t)*(z-y)) + 2*(1+t)*d*y)
    (hc : 128*(g₂+h₂) - f₂ - 4*(1+t)*d ≤ 0) :
    128*((g₂+g^2)/2 + (h₂+h^2)/2) - (f₂+f^2)/2 - penalty d z y < 0 := by
  unfold penalty
  linarith only [hc,gradient_cost hd ht hz hy,mul_le_mul_of_nonneg_right ht.2 hd.1.le,
    hd.1,sq_nonneg (z-y),mul_nonneg hd.1.le (sq_nonneg z),mul_nonneg hd.1.le (sq_nonneg y)]

end Interpolation
end LPP.Support
