module

public import LPP.Profile.AffineConeVariance
public import LPP.Profile.AverageTk
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Second moment and Cauchy–Schwarz bound for the affine average, p. 58 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory

namespace LPP.Profile
open Stationary

variable {ι : Type*}

/-- The centered spatial average of a fixed test on affine outputs. -/
def affineAverage (ν : ProbabilityMeasure State) (d : ℝ) (m : ℕ) (i : ι → ℤ)
    (T : (ι → ℝ) → ℝ) (L : ℕ) (σ : State) : ℝ :=
  (∑ r ∈ Finset.range L, (affineTest d m i T r σ -
    ∫ τ, affineTest d m i T 0 τ ∂(ν : Measure State))) / L

@[fun_prop] theorem measurable_affineAverage (ν : ProbabilityMeasure State) (d : ℝ) (m : ℕ)
    (i : ι → ℤ) {T : (ι → ℝ) → ℝ} (hT : Measurable T) (L : ℕ) :
    Measurable (affineAverage ν d m i T L) := by
  unfold affineAverage
  exact (Finset.measurable_fun_sum (Finset.range L) fun r _ =>
    (measurable_affineTest d m i hT r).sub measurable_const).div_const _

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  (hν : RecoveringLaw (iidLaw μ) ν) (d : ℝ) (m : ℕ)
  {i : ι → ℤ} {T : (ι → ℝ) → ℝ} {b : ℤ} {K : ℝ}
  (hT : Measurable T) (hc : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x)
  (hb : 0 ≤ b) (hi : ∀ l, |i l| ≤ b)
  (hmem : MemLp (affineTest d m i T 0) 2 (ν : Measure State))
  (hK : (∫ σ, affineTest d m i T 0 σ ^ 2 ∂(ν : Measure State)) ≤ K^2)

include hν hT hc hmem

theorem memLp_affineTest_of_zero (r : ℤ) :
    MemLp (affineTest d m i T r) 2 (ν : Measure State) :=
  (identDistrib_affineTest hν d m i hT hc r).memLp_iff.mpr hmem

theorem memLp_affineAverage (L : ℕ) :
    MemLp (affineAverage ν d m i T L) 2 (ν : Measure State) := by
  let c := ∫ τ, affineTest d m i T 0 τ ∂(ν : Measure State)
  have h := memLp_finsetSum (Finset.range L)
    (f := fun r : ℕ => fun σ => affineTest d m i T r σ - c)
    (fun r _ => (memLp_affineTest_of_zero hν d m hT hc hmem r).sub (memLp_const c))
  unfold affineAverage
  simpa only [div_eq_mul_inv] using h.mul_const (L:ℝ)⁻¹

include hb hi hK

theorem integral_sq_sum_affineTest_le (L : ℕ) :
    (∫ σ, (∑ r ∈ Finset.range L, (affineTest d m i T r σ -
      ∫ τ, affineTest d m i T 0 τ ∂(ν : Measure State)))^2 ∂(ν : Measure State)) ≤
      (L:ℝ) * (2 * ((m:ℝ) + 2*b) + 1) * K^2 := by
  let X := fun r : ℕ => affineTest d m i T r
  have he (r : ℕ) : IdentDistrib (X r) (affineTest d m i T 0)
      (ν : Measure State) (ν : Measure State) := identDistrib_affineTest hν d m i hT hc _
  have hsq (r : ℕ) : (∫ σ, X r σ ^ 2 ∂(ν : Measure State)) ≤ K^2 :=
    ((he r).comp (show Measurable (fun x : ℝ => x^2) by fun_prop)).integral_eq.trans_le hK
  have hR : (0:ℤ) ≤ m + 2*b := by omega
  have h := integral_sq_sum_of_finite_range hR
    (fun r => (he r).memLp_iff.mpr hmem) hsq
    (fun _ _ hrs => indep_affineTest hν d m hT hi hrs)
    (fun r => (he r).integral_eq) L
  push_cast at h
  exact h

theorem integral_sq_affineAverage_le (L : ℕ) :
    (∫ σ, affineAverage ν d m i T L σ ^ 2 ∂(ν : Measure State)) ≤
      K^2 * ((2 * ((m:ℝ) + 2*b) + 1) / L) := by
  simp only [affineAverage, div_pow, integral_div]
  refine (div_le_div_of_nonneg_right
    (integral_sq_sum_affineTest_le hν d m hT hc hb hi hmem hK L) (sq_nonneg (L:ℝ))).trans_eq ?_
  rcases L.eq_zero_or_pos with rfl | hL
  · simp
  · have hL' : (0:ℝ) < L := by positivity
    field_simp

theorem sqrt_integral_sq_affineAverage_le (L : ℕ) :
    Real.sqrt (∫ σ, affineAverage ν d m i T L σ ^ 2 ∂(ν : Measure State)) ≤
      |K| * Real.sqrt ((2 * ((m:ℝ) + 2*b) + 1) / L) := by
  refine (Real.sqrt_le_sqrt
    (integral_sq_affineAverage_le hν d m hT hc hb hi hmem hK L)).trans_eq ?_
  rw [Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq_eq_abs]

theorem eLpNorm_affineAverage_le (L : ℕ) :
    eLpNorm (affineAverage ν d m i T L) 2 (ν : Measure State) ≤
      ENNReal.ofReal (|K| * Real.sqrt ((2 * ((m:ℝ) + 2*b) + 1) / L)) := by
  have h := (memLp_affineAverage hν d m hT hc hmem L).integrable_sq
  have he := ofReal_integral_eq_lintegral_ofReal h (ae_of_all _ fun _ => sq_nonneg _)
  refine le_trans ?_ (ENNReal.ofReal_le_ofReal
    (sqrt_integral_sq_affineAverage_le hν d m hT hc hb hi hmem hK L))
  rw [← ENNReal.rpow_le_rpow_iff (by norm_num : (0:ℝ) < 2), ENNReal.rpow_two,
    ENNReal.rpow_two, Directional.eLpNorm_two_sq (measurable_affineAverage ν d m i hT L),
    ← ENNReal.ofReal_pow (Real.sqrt_nonneg _),
    Real.sq_sqrt (integral_nonneg fun _ => sq_nonneg _), he]
  simp only [sq_abs, le_refl]

theorem abs_integral_affineAverage_mul_le (L : ℕ)
    {Y : State → ℝ} (hY : MemLp Y 2 (ν : Measure State)) :
    |∫ σ, affineAverage ν d m i T L σ * Y σ ∂(ν : Measure State)| ≤
      (|K| * Real.sqrt ((2 * ((m:ℝ) + 2*b) + 1) / L)) *
        Real.sqrt (∫ σ, Y σ ^ 2 ∂(ν : Measure State)) :=
  (abs_integral_mul_le_sqrt_sq (memLp_affineAverage hν d m hT hc hmem L) hY).trans
    (mul_le_mul_of_nonneg_right
      (sqrt_integral_sq_affineAverage_le hν d m hT hc hb hi hmem hK L) (Real.sqrt_nonneg _))

end LPP.Profile
