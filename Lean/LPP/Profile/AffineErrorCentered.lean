module

public import LPP.Profile.AffineError
import Mathlib.Tactic.Ring

/-!
# The affine comparison after subtracting the two means, p. 58

Centering the error reduces its second moment. Both subtracted means
are written at station zero to match the spatial averages.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory
open scoped NNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {π : ProbabilityMeasure Environment} {p C d R : ℝ} {m : ℕ} {b : ℤ}
  {ι : Type*} [Fintype ι] {i : ι → ℤ} {T : (ι → ℝ) → ℝ} {L : ℝ≥0}

theorem GradientControl.sqrt_integral_sq_centered_sub_le
    (hc : GradientControl ν d m R) (hR : 0 ≤ R) (hν : RecoveringLaw π ν)
    (hmax : MaxBound μ p ν C) (hb : 0 ≤ b) (hbm : 4*b+4 ≤ (m:ℤ))
    (hi : ∀ l, |i l| ≤ b) (ht : LipschitzWith L T)
    (hs : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l+c) = T x) (r : ℤ) :
    Real.sqrt (∫ σ, ((stationaryTest i T r σ -
        ∫ τ, stationaryTest i T 0 τ ∂(ν : Measure State)) -
      (affineTest d m i T r σ - ∫ τ, affineTest d m i T 0 τ ∂(ν : Measure State)))^2
      ∂(ν : Measure State)) ≤ (L:ℝ) * (2*(b:ℝ)) * R := by
  let X := affineTest d m i T r - stationaryTest i T r
  have hx : MemLp X 2 (ν : Measure State) := hc.memLp_affineTest_sub hR hν hb hbm hi ht hs r
  have hv := variance_le_expectation_sq hx.aestronglyMeasurable
  rw [variance_eq_integral hx.aemeasurable] at hv
  have he : (∫ σ, X σ ∂(ν : Measure State)) =
      (∫ σ, affineTest d m i T 0 σ ∂(ν : Measure State)) -
      ∫ σ, stationaryTest i T 0 σ ∂(ν : Measure State) := by
    simp only [X, Pi.sub_apply]
    rw [integral_sub ((hc.memLp_affineTest hR hν hmax hb hbm hi ht hs r).integrable (by norm_num))
      ((memLp_stationaryTest hmax i ht r).integrable (by norm_num)),
      (identDistrib_affineTest hν d m i ht.continuous.measurable hs r).integral_eq,
      (identDistrib_stationaryTest hν i ht.continuous.measurable hs r).integral_eq]
  rw [he] at hv
  refine (Real.sqrt_le_sqrt (le_trans ?_ hv)).trans
    (hc.sqrt_integral_sq_affineTest_sub_le hR hν hb hbm hi ht hs r)
  exact le_of_eq (integral_congr_ae (ae_of_all _ fun σ => by
    simp only [X, Pi.sub_apply]
    ring))

end LPP.Profile
