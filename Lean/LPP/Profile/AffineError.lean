module

public import LPP.Profile.AffineErrorBasic

/-!
# Second moments of the affine comparison, pp. 58–59

The error and the stationary test are separately in L². For the
affine test the triangle inequality gives a bound independent of the
depth once the gradient error has a uniform bound.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal NNReal

namespace LPP.Profile
open Stationary

theorem eLpNorm_two_eq_ofReal_sqrt_integral_sq {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} {X : Ω → ℝ} (hx : MemLp X 2 P) :
    eLpNorm X 2 P = ENNReal.ofReal (Real.sqrt (∫ ω, X ω ^ 2 ∂P)) := by
  rw [hx.eLpNorm_eq_integral_rpow_norm (by norm_num) ENNReal.ofNat_ne_top]
  simp only [ENNReal.toReal_ofNat, Real.norm_eq_abs, Real.rpow_two, sq_abs,
    Real.sqrt_eq_rpow, one_div]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {π : ProbabilityMeasure Environment} {p C d R A K : ℝ} {m : ℕ} {b : ℤ}
  {ι : Type*} [Fintype ι] {i : ι → ℤ} {T : (ι → ℝ) → ℝ} {L : ℝ≥0}

variable (hc : GradientControl ν d m R) (hR : 0 ≤ R) (hν : RecoveringLaw π ν)
  (hmax : MaxBound μ p ν C) (hb : 0 ≤ b) (hbm : 4*b+4 ≤ (m:ℤ))
  (hi : ∀ l, |i l| ≤ b) (ht : LipschitzWith L T)
  (hs : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l+c) = T x)

include hc hR hν hb hbm hi ht hs

theorem GradientControl.memLp_affineTest_sub (r : ℤ) :
    MemLp (affineTest d m i T r - stationaryTest i T r) 2 (ν : Measure State) :=
  (hc.eLpNorm_affineTest_sub hR hν hb hbm hi ht hs r).trans_lt ENNReal.ofReal_lt_top

include hmax

theorem GradientControl.memLp_affineTest (r : ℤ) :
    MemLp (affineTest d m i T r) 2 (ν : Measure State) := by
  have h := (hc.memLp_affineTest_sub hR hν hb hbm hi ht hs r).add
    (memLp_stationaryTest hmax i ht r)
  rwa [sub_add_cancel] at h

theorem GradientControl.eLpNorm_affineTest_le (hA : R ≤ A)
    (hK : Real.sqrt (∫ σ, stationaryTest i T 0 σ ^ 2 ∂(ν : Measure State)) ≤ K) (r : ℤ) :
    eLpNorm (affineTest d m i T r) 2 (ν : Measure State) ≤
      ENNReal.ofReal (K + (L:ℝ)*(2*(b:ℝ))*A) := by
  have hK₀ := (Real.sqrt_nonneg _).trans hK
  have hA₀ := hR.trans hA
  have h₁ : eLpNorm (stationaryTest i T r) 2 (ν : Measure State) ≤ ENNReal.ofReal K := by
    rw [(identDistrib_stationaryTest hν i ht.continuous.measurable hs r).eLpNorm_eq,
      eLpNorm_two_eq_ofReal_sqrt_integral_sq (memLp_stationaryTest hmax i ht 0)]
    exact ENNReal.ofReal_le_ofReal hK
  have h₂ : eLpNorm (affineTest d m i T r - stationaryTest i T r) 2 (ν : Measure State) ≤
      ENNReal.ofReal ((L:ℝ)*(2*(b:ℝ))*A) :=
    (hc.eLpNorm_affineTest_sub hR hν hb hbm hi ht hs r).trans
      (ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left hA (by positivity)))
  rw [ENNReal.ofReal_add hK₀ (by positivity), ← add_sub_cancel (stationaryTest i T r)
    (affineTest d m i T r)]
  exact (eLpNorm_add_le (by norm_num : (1:ℝ≥0∞) ≤ 2)).trans (add_le_add h₁ h₂)

theorem GradientControl.integral_sq_affineTest_le (hA : R ≤ A)
    (hK : Real.sqrt (∫ σ, stationaryTest i T 0 σ ^ 2 ∂(ν : Measure State)) ≤ K) (r : ℤ) :
    (∫ σ, affineTest d m i T r σ ^ 2 ∂(ν : Measure State)) ≤
      (K + (L:ℝ)*(2*(b:ℝ))*A)^2 := by
  have hK₀ := (Real.sqrt_nonneg _).trans hK
  have hA₀ := hR.trans hA
  have h := hc.eLpNorm_affineTest_le hR hν hmax hb hbm hi ht hs hA hK r
  exact (Real.sqrt_le_iff.mp (sqrt_integral_sq_le_of_eLpNorm
    (measurable_affineTest d m i ht.continuous.measurable r) (by positivity) h)).2

end LPP.Profile
