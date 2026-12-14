module

public import LPP.Profile.TranslationBasic
public import LPP.Profile.Moment
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic.Ring

/-!
# Translation of the linear test at age zero, pp. 55–56

The oriented primitive gives the difference of the squares of the test
at the two endpoints. Stationarity then identifies the two centered
second moments with `V(k-1)` and `V(k)`.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Profile
open Stationary

theorem lineIntegral_affine_id (A b c : ℝ) :
    lineIntegral (fun z => A - z) (fun z => z) b c =
      ((A - b) ^ 2 - (A - c) ^ 2) / 2 := by
  simp only [lineIntegral, deriv_id'', mul_one]
  rw [intervalIntegral.integral_sub (f := fun _ => A) (g := fun z => z)
    intervalIntegrable_const (continuous_id.intervalIntegrable _ _),
    intervalIntegral.integral_const, smul_eq_mul, integral_id]
  ring

theorem translateIntegral_zero (j : ℤ) (a : ℝ) (T : Row → ℝ) (σ : State) :
    translateIntegral j 0 a T σ =
      lineIntegral (fun z => T (segment (H 0 σ) j a z)) (fun z => z)
        (H 0 σ j) (H 0 σ (j + 1) + a) := by
  simp [translateIntegral, segmentIntegral]

theorem translateIntegral_zero_Tk (d a : ℝ) {k : ℤ} (hk : 0 < k) (σ : State) :
    translateIntegral k 0 a (Tk d k) σ =
      ((d + a) ^ 2 - 2 * (d + a) * (Z d k σ - Z d 1 σ) +
        (Z d k σ - Z d 1 σ) ^ 2 - (Z d (k + 1) σ - Z d 1 σ) ^ 2) / 2 := by
  rw [translateIntegral_zero]
  have he : (fun z => Tk d k (segment (H 0 σ) k a z)) =
      fun z => H 0 σ 1 + a + d * k - z := by
    funext z
    rw [Tk, segment_at, segment_left hk, zero_add]
    ring
  rw [he, lineIntegral_affine_id]
  simp only [Z, pinned_layer_zero, Int.cast_one, Int.cast_add]
  ring

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C : ℝ} {k : ℤ}

/-- Exact value of the initial term of the telescope, valid for every lift. -/
theorem M_zero_Tk (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
    (hk : 0 < k) (a : ℝ) :
    M ν k 0 a (Tk (Shape.slope μ p) k) =
      ((Shape.slope μ p + a) ^ 2 - V ν (Shape.slope μ p) k +
        V ν (Shape.slope μ p) (k - 1)) / 2 := by
  let d := Shape.slope μ p
  have hm (i : ℤ) : MemLp (fun σ => Z d i σ - Z d 1 σ) 2 (ν : Measure State) :=
    (memLp_Z_two hmax i).sub (memLp_Z_two hmax 1)
  have hi := (hm k).integrable (by norm_num)
  have h₁ := (hm k).integrable_sq
  have h₂ := (hm (k + 1)).integrable_sq
  have h₃ := hi.const_mul (2 * (d + a))
  have h₄ := integrable_const (μ := (ν : Measure State)) ((d + a) ^ 2)
  have he : (∫ σ, Z d k σ - Z d 1 σ ∂(ν : Measure State)) = 0 := by
    rw [integral_sub ((memLp_Z_two hmax k).integrable (by norm_num))
      ((memLp_Z_two hmax 1).integrable (by norm_num)), integral_Z_of_maxBound hmax hν,
      integral_Z_of_maxBound hmax hν, sub_zero]
  unfold M
  simp_rw [translateIntegral_zero_Tk _ _ hk]
  rw [integral_div, integral_sub ((h₄.sub' h₃).fun_add h₁) h₂,
    integral_add (h₄.sub' h₃) h₁, integral_sub h₄ h₃, integral_const,
    probReal_univ, one_smul, integral_const_mul, he, integral_sq_Z_sub hν,
    integral_sq_Z_sub hν, add_sub_cancel_right]
  ring

end LPP.Profile
