module

public import LPP.Profile.MomentPower
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Interpolation of the first, second and fourth moments, pp. 62–63

The elementary inequality obtained from y (y+2t) (y-t)² ≥ 0 gives the
sharp interpolation constant after taking t to be the square of the
fourth-norm bound divided by the second-norm lower bound.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Density

theorem moment_interpolation_pointwise (x : ℝ) {t : ℝ} (ht : 0 ≤ t) :
    3*t^2*x^2 ≤ 2*t^3*|x| + |x|^4 := by
  rw [← sq_abs x]
  have h : 0 ≤ |x| * (|x|+2*t) * (|x|-t)^2 := by positivity
  linarith only [h]

/-- Proved. A lower bound s for the second norm and an upper bound M for
the fourth norm imply a lower bound s³/M² for the first absolute moment. -/
theorem integral_abs_lower_of_moments {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsFiniteMeasure P] {X : Ω → ℝ} {s M : ℝ} (hs : 0 < s) (hM : 0 < M)
    (hi : MemLp X 2 P) (hi₄ : Integrable (fun ω => |X ω|^4) P)
    (h₂ : s^2 ≤ ∫ ω, X ω^2 ∂P) (h₄ : (∫ ω, |X ω|^4 ∂P) ≤ M^4) :
    s^3/M^2 ≤ ∫ ω, |X ω| ∂P := by
  let t := M^2 / s
  have ht : 0 < t := div_pos (by positivity) hs
  have h₁ := (hi.integrable (by norm_num)).abs
  have h := integral_mono (hi.integrable_sq.const_mul (3*t^2))
    ((h₁.const_mul (2*t^3)).fun_add hi₄)
    (fun ω => moment_interpolation_pointwise (X ω) ht.le)
  rw [integral_add (h₁.const_mul (2*t^3)) hi₄,integral_const_mul,integral_const_mul] at h
  have hlow := mul_le_mul_of_nonneg_left h₂ (by positivity : 0 ≤ 3*t^2)
  have hst : 3*t^2*s^2 = 3*M^4 := by
    unfold t
    field_simp
  have ht' : 2*t^3*(s^3/M^2) = 2*M^4 := by
    unfold t
    field_simp
  refine le_of_mul_le_mul_left ?_ (show 0 < 2*t^3 by positivity)
  linarith only [h,hlow,hst,ht',h₄]

end LPP.Density
