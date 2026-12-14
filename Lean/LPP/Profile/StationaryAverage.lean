module

public import LPP.Profile.AverageApprox
public import LPP.Profile.GeneralDisplacement
public import LPP.Profile.AffineError
public import LPP.Profile.AffineConeAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Decorrelation of a fixed test by affine evolution, pp. 58–59 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {p C d R K A : ℝ} {b : ℤ} {m L : ℕ}
    {ι : Type*} [Fintype ι] {i : ι → ℤ} {T : (ι → ℝ) → ℝ} {l : ℝ≥0}

theorem GradientControl.stationary_average_le (hc : GradientControl ν d m R)
    (hR : 0 ≤ R) (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
    (hb : 0 ≤ b) (hbm : 4*b+4 ≤ (m:ℤ)) (hi : ∀ k, |i k| ≤ b) (ht : LipschitzWith l T)
    (hs : ∀ (x : ι → ℝ) (c : ℝ), T (fun k => x k + c) = T x) (hA : R ≤ A)
    (hK : Real.sqrt (∫ σ, stationaryTest i T 0 σ ^ 2 ∂(ν : Measure State)) ≤ K)
    (hL : 0 < L) {W : State → ℝ} (hW : MemLp W 2 (ν : Measure State)) :
    |∫ σ, stationaryAverage ν i T L σ * W σ ∂(ν : Measure State)| ≤
      ((l:ℝ)*(2*(b:ℝ))*R + (K + (l:ℝ)*(2*(b:ℝ))*A) *
        (2*Real.sqrt ((m:ℝ)/L))) * Real.sqrt (∫ σ, W σ ^ 2 ∂(ν : Measure State)) := by

  have hT := ht.continuous.measurable
  have hm := hc.memLp_affineTest hR hν hmax hb hbm hi ht hs
  have he := hc.integral_sq_affineTest_le hR hν hmax hb hbm hi ht hs hA hK 0
  have hδ := hc.sqrt_integral_sq_affineTest_sub_le hR hν hb hbm hi ht hs
  have hK' := (Real.sqrt_nonneg _).trans hK
  have hA' := hR.trans hA
  have hkb : 0 ≤ K + (l:ℝ)*(2*b)*A := by positivity
  have hc' := abs_integral_affineAverage_mul_le hν d m hT hs hb hi (hm 0) he L hW
  rw [abs_of_nonneg hkb] at hc'
  have hsqrt : Real.sqrt ((2 * ((m:ℝ) + 2*b) + 1) / L) ≤ 2*Real.sqrt ((m:ℝ)/L) := by
    have h' : 4*(b:ℝ)+4 ≤ (m:ℝ) := by exact_mod_cast hbm
    have h'' : 2*((m:ℝ)+2*b)+1 ≤ 4*m := by linarith only [h',Nat.cast_nonneg (α := ℝ) m]
    refine (Real.sqrt_le_sqrt (div_le_div_of_nonneg_right h'' (Nat.cast_nonneg L))).trans_eq ?_
    rw [mul_div_assoc,Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 4)]
    rw [show Real.sqrt 4 = 2 from by rw [show (4:ℝ) = 2^2 by norm_num]; exact Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 2)]

  have hap := average_approximation (X := fun r : ℕ => stationaryTest i T r)
    (Y := fun r : ℕ => affineTest d m i T r)
    (fun r => memLp_stationaryTest hmax i ht r) (fun r => hm r) hW hL
    (fun r => (identDistrib_stationaryTest hν i hT hs r).integral_eq)
    (fun r => (identDistrib_affineTest hν d m i hT hs r).integral_eq) (fun r => hδ r)
  rw [add_mul]
  exact hap.trans (add_le_add le_rfl (hc'.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hsqrt hkb) (Real.sqrt_nonneg _))))

end LPP.Profile
