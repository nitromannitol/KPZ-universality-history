module

public import LPP.Profile.AffineCone
public import LPP.Profile.AverageTkDisplacement
public import LPP.Profile.Translation

/-!
# Spatial averaging against the displacement for a fixed test, pp. 58–59

Translate the test and the displacement jointly. Cauchy–Schwarz then
controls the error of restoring the original displacement at each site.
The centering constant contributes the product of the two means.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

variable {ι : Type*}

/-- The centered spatial average of a fixed test of the stationary profile. -/
def stationaryAverage (ν : ProbabilityMeasure State) (i : ι → ℤ) (T : (ι → ℝ) → ℝ)
    (L : ℕ) (σ : State) : ℝ :=
  (∑ r ∈ Finset.range L, (stationaryTest i T r σ -
    ∫ τ, stationaryTest i T 0 τ ∂(ν : Measure State))) / L

@[fun_prop] theorem measurable_stationaryAverage (ν : ProbabilityMeasure State) (i : ι → ℤ)
    {T : (ι → ℝ) → ℝ} (hT : Measurable T) (L : ℕ) :
    Measurable (stationaryAverage ν i T L) := by
  unfold stationaryAverage
  exact (Finset.measurable_fun_sum (Finset.range L) fun r _ =>
    (measurable_stationaryTest i hT r).sub measurable_const).div_const _

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C v : ℝ} (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
  (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
  (i : ι → ℤ) {T : (ι → ℝ) → ℝ} (hT : Measurable T)
  (hs : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x)
  (ht : MemLp (stationaryTest i T 0) 2 (ν : Measure State))
  {j : ℤ} {n L : ℕ} {a δ K : ℝ}

include hν hT hs ht

theorem memLp_stationaryTest_shift (r : ℤ) :
    MemLp (stationaryTest i T r) 2 (ν : Measure State) :=
  (identDistrib_stationaryTest hν i hT hs r).memLp_iff.mpr ht

theorem memLp_stationaryAverage (L : ℕ) :
    MemLp (stationaryAverage ν i T L) 2 (ν : Measure State) := by
  let c := ∫ τ, stationaryTest i T 0 τ ∂(ν : Measure State)
  have h := memLp_finsetSum (Finset.range L)
    (f := fun r : ℕ => fun σ => stationaryTest i T r σ - c)
    (fun r _ => (memLp_stationaryTest_shift hν i hT hs ht r).sub (memLp_const c))
  unfold stationaryAverage
  simpa only [div_eq_mul_inv] using h.mul_const (L:ℝ)⁻¹

theorem integral_stationaryAverage_mul (hL : 0 < L)
    {Y : State → ℝ} (hY : MemLp Y 2 (ν : Measure State)) :
    (∫ σ, stationaryAverage ν i T L σ * Y σ ∂(ν : Measure State)) =
      (∑ r ∈ Finset.range L, ∫ σ, stationaryTest i T r σ * Y σ ∂(ν : Measure State)) / L -
        (∫ σ, Y σ ∂(ν : Measure State)) * (∫ τ, stationaryTest i T 0 τ ∂(ν : Measure State)) := by
  have hL' : 0 < (L:ℝ) := Nat.cast_pos.mpr hL
  let c := ∫ τ, stationaryTest i T 0 τ ∂(ν : Measure State)
  let f := fun (r : ℕ) (σ : State) => stationaryTest i T r σ * Y σ
  have hf (r : ℕ) : Integrable (f r) (ν : Measure State) :=
    (memLp_stationaryTest_shift hν i hT hs ht r).integrable_mul hY
  have hg : Integrable (fun σ => c * Y σ) (ν : Measure State) :=
    (hY.integrable (by norm_num)).const_mul c
  simp only [stationaryAverage,div_mul_eq_mul_div,Finset.sum_mul,sub_mul]
  rw [integral_div,integral_finsetSum (Finset.range L)
    (f := fun r σ => f r σ - c * Y σ) (fun r _ => (hf r).sub' hg)]
  simp_rw [integral_sub (hf _) hg,integral_const_mul,Finset.sum_sub_distrib,
    Finset.sum_const,Finset.card_range,nsmul_eq_mul,sub_div,mul_div_cancel_left₀ _ hL'.ne']
  rw [mul_comm c]

theorem abs_integral_stationaryTest_sub_average_mul_le
    (hK : Real.sqrt (∫ σ, stationaryTest i T 0 σ ^ 2 ∂(ν : Measure State)) ≤ K)
    (hL : 0 < L) (hD : MemLp (Dstar j n a) 2 (ν : Measure State))
    (hδ : ∀ r : ℕ, r < L → Real.sqrt (∫ σ, (Dstar (j+r) n a σ - Dstar j n a σ)^2
      ∂(ν : Measure State)) ≤ δ) :
    |(∫ σ, stationaryTest i T 0 σ * Dstar j n a σ ∂(ν : Measure State)) -
      (∫ σ, Dstar j n a σ ∂(ν : Measure State)) *
        (∫ τ, stationaryTest i T 0 τ ∂(ν : Measure State)) -
      (∫ σ, stationaryAverage ν i T L σ * Dstar j n a σ ∂(ν : Measure State))| ≤ K * δ := by
  rw [integral_stationaryAverage_mul hν i hT hs ht hL hD,sub_sub_sub_cancel_right]
  refine abs_sub_spatial_average_le hL fun r hr => ?_
  have hD' := memLp_Dstar_shift hν hD r
  have ht' := memLp_stationaryTest_shift hν i hT hs ht r
  have he : (∫ σ, stationaryTest i T r σ ^ 2 ∂(ν : Measure State)) =
      ∫ σ, stationaryTest i T 0 σ ^ 2 ∂(ν : Measure State) :=
    ((identDistrib_stationaryTest hν i hT hs r).comp
      (show Measurable (fun x : ℝ => x^2) by fun_prop)).integral_eq
  rw [← integral_stationaryTest_mul_Dstar hν i hT hs j n a r,← integral_sub
    (show Integrable (fun σ => stationaryTest i T r σ * Dstar (j+r) n a σ)
      (ν : Measure State) from ht'.integrable_mul hD')
    (show Integrable (fun σ => stationaryTest i T r σ * Dstar j n a σ)
      (ν : Measure State) from ht'.integrable_mul hD)]
  simp only [← mul_sub]
  refine (abs_integral_mul_le_sqrt_sq ht' (hD'.sub hD)).trans ?_
  rw [he]
  exact mul_le_mul hK (hδ r hr) (Real.sqrt_nonneg _) ((Real.sqrt_nonneg _).trans hK)

include hmax hv hlim

theorem abs_integral_stationaryTest_Dstar_le
    (hK : Real.sqrt (∫ σ, stationaryTest i T 0 σ ^ 2 ∂(ν : Measure State)) ≤ K)
    (hL : 0 < L)
    (hδ : ∀ r : ℕ, r < L → Real.sqrt (∫ σ, (Dstar (j+r) n a σ - Dstar j n a σ)^2
      ∂(ν : Measure State)) ≤ δ) :
    |(∫ σ, stationaryTest i T 0 σ * Dstar j n a σ ∂(ν : Measure State)) -
      (Shape.slope μ p + a) * (∫ τ, stationaryTest i T 0 τ ∂(ν : Measure State))| ≤
      K * δ + |∫ σ, stationaryAverage ν i T L σ * Dstar j n a σ ∂(ν : Measure State)| := by
  have hD : MemLp (Dstar j n a) 2 (ν : Measure State) := by
    simpa using memLp_Dstar hν hmax hv hlim j n a (show (1:ℝ) ≤ 2 by norm_num)
  have he := abs_integral_stationaryTest_sub_average_mul_le hν i hT hs ht hK hL hD hδ
  rw [integral_Dstar hν hmax hv hlim] at he
  have htri (x y : ℝ) : |x| ≤ |x-y| + |y| := by
    simpa only [sub_zero] using abs_sub_le x y 0
  exact (htri _ _).trans (add_le_add he le_rfl)

end LPP.Profile
