module

public import LPP.Profile.AverageTkMoment

/-!
# Spatial averaging against a second factor, pp. 58–59

The square-root bound gives the L² estimate in the manuscript and its
Cauchy–Schwarz consequence for the displacement or an arbitrary second
factor. No independence between the factors is required.
-/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace LPP.Profile
open Stationary Directional

/-- The real second-moment form of Cauchy–Schwarz. -/
theorem abs_integral_mul_le_sqrt_sq {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {X Y : Ω → ℝ} (hX : MemLp X 2 P) (hY : MemLp Y 2 P) :
    |∫ ω, X ω * Y ω ∂P| ≤
      Real.sqrt (∫ ω, X ω ^ 2 ∂P) * Real.sqrt (∫ ω, Y ω ^ 2 ∂P) := by
  have hx : MemLp (fun ω => |X ω|) (ENNReal.ofReal 2) P := by simpa using hX.norm
  have hy : MemLp (fun ω => |Y ω|) (ENNReal.ofReal 2) P := by simpa using hY.norm
  have hc := integral_mul_le_Lp_mul_Lq_of_nonneg Real.HolderConjugate.two_two
    (ae_of_all _ fun _ => abs_nonneg _) (ae_of_all _ fun _ => abs_nonneg _) hx hy
  rw [← Real.norm_eq_abs]
  refine (norm_integral_le_integral_norm _).trans ?_
  simpa only [Real.norm_eq_abs, abs_mul, Real.rpow_two, sq_abs, Real.sqrt_eq_rpow] using hc

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {p C : ℝ}
  (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)

include hν hmax

theorem eLpNorm_averageTk_le {k : ℤ} (hk : 0 ≤ k) (L : ℕ) :
    eLpNorm (fun σ => averageTk (Shape.slope μ p) k L (H 0 σ)) 2 (ν : Measure State) ≤
      ENNReal.ofReal (2 * |C| * k / Real.sqrt L) := by
  have hi := (memLp_averageTk hmax k L).integrable_sq
  have he := ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ fun _ => sq_nonneg _)
  have hb := sqrt_integral_sq_averageTk_le hν hmax hk L
  refine le_trans ?_ (ENNReal.ofReal_le_ofReal hb)
  rw [← ENNReal.rpow_le_rpow_iff (by norm_num : (0 : ℝ) < 2), ENNReal.rpow_two,
    ENNReal.rpow_two, eLpNorm_two_sq (measurable_averageTk ..),
    ← ENNReal.ofReal_pow (Real.sqrt_nonneg _),
    Real.sq_sqrt (integral_nonneg fun _ => sq_nonneg _), he]
  simp only [sq_abs,le_refl]

theorem abs_integral_averageTk_mul_le {k : ℤ} (hk : 0 ≤ k) (L : ℕ)
    {Y : State → ℝ} (hY : MemLp Y 2 (ν : Measure State)) :
    |∫ σ, averageTk (Shape.slope μ p) k L (H 0 σ) * Y σ ∂(ν : Measure State)| ≤
      (2 * |C| * k / Real.sqrt L) * Real.sqrt (∫ σ, Y σ ^ 2 ∂(ν : Measure State)) :=
  (abs_integral_mul_le_sqrt_sq (memLp_averageTk hmax k L) hY).trans
    (mul_le_mul_of_nonneg_right (sqrt_integral_sq_averageTk_le hν hmax hk L)
      (Real.sqrt_nonneg _))

theorem abs_integral_shiftTk_mul_le (k r : ℤ)
    {Y : State → ℝ} (hY : MemLp Y 2 (ν : Measure State)) :
    |∫ σ, shiftTk (Shape.slope μ p) k r (H 0 σ) * Y σ ∂(ν : Measure State)| ≤
      (2 * |C| * Real.sqrt |(k:ℝ)|) * Real.sqrt (∫ σ, Y σ ^ 2 ∂(ν : Measure State)) := by
  refine (abs_integral_mul_le_sqrt_sq (memLp_shiftTk hmax k r) hY).trans
    (mul_le_mul_of_nonneg_right ?_ (Real.sqrt_nonneg _))
  refine (Real.sqrt_le_sqrt (integral_sq_shiftTk_le hν hmax k r)).trans_eq ?_
  rw [show (4:ℝ) * C^2 = (2*C)^2 by ring,Real.sqrt_mul (sq_nonneg _),
    Real.sqrt_sq_eq_abs,abs_mul]
  norm_num

omit hν in
theorem integral_averageTk_mul (k : ℤ) (L : ℕ)
    {Y : State → ℝ} (hY : MemLp Y 2 (ν : Measure State)) :
    (∫ σ, averageTk (Shape.slope μ p) k L (H 0 σ) * Y σ ∂(ν : Measure State)) =
      (∑ r ∈ Finset.range L, ∫ σ, shiftTk (Shape.slope μ p) k r (H 0 σ) * Y σ
        ∂(ν : Measure State)) / L := by
  simp only [averageTk,div_mul_eq_mul_div,Finset.sum_mul]
  rw [integral_div, integral_finsetSum (Finset.range L)
    (f := fun r σ => shiftTk (Shape.slope μ p) k r (H 0 σ) * Y σ)
    (fun r _ => (memLp_shiftTk hmax k r).integrable_mul hY)]

end LPP.Profile
