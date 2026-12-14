module

public import LPP.Profile.AverageTk
public import LPP.Profile.TranslationLaw
import Mathlib.Tactic.Ring

/-!
# Averaging the linear test against the displacement, pp. 58–59

Joint stationarity moves the test and the displacement by the same number
of sites. We replace the translated displacement by the original one,
then use the second moment of the double telescope.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Profile
open Stationary

/-- A common pointwise error is preserved by averaging. -/
theorem abs_sub_spatial_average_le {L : ℕ} (hL : 0 < L) {a E : ℝ} {g : ℕ → ℝ}
    (h : ∀ r < L, |a - g r| ≤ E) :
    |a - (∑ r ∈ Finset.range L, g r) / L| ≤ E := by
  have hL' : 0 < (L:ℝ) := Nat.cast_pos.mpr hL
  have he : a - (∑ r ∈ Finset.range L, g r) / L =
      (∑ r ∈ Finset.range L, (a - g r)) / L := by
    rw [Finset.sum_sub_distrib, sub_div, Finset.sum_const, Finset.card_range,
      nsmul_eq_mul, mul_div_cancel_left₀ _ hL'.ne']
  rw [he,abs_div,abs_of_pos hL',div_le_iff₀ hL']
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  refine (Finset.sum_le_sum (fun r hr => h r (Finset.mem_range.mp hr))).trans_eq ?_
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_comm]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {p C : ℝ}
  (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
  {k j : ℤ} {n L : ℕ} {a δ : ℝ}

include hν

theorem integral_shiftTk_Dstar (d : ℝ) (k j r : ℤ) (n : ℕ) (a : ℝ) :
    (∫ σ, shiftTk d k r (H 0 σ) * Dstar (j+r) n a σ ∂(ν : Measure State)) =
      ∫ σ, Tk d k (H 0 σ) * Dstar j n a σ ∂(ν : Measure State) := by
  have hm : Measurable (fun σ => Tk d k (H 0 σ) * Dstar j n a σ) := by
    unfold Tk
    fun_prop
  have he := (identDistrib_shift hν hm r 0).integral_eq
  refine Eq.trans ?_ he
  refine integral_congr_ae (ae_of_all _ fun σ => ?_)
  simp only [Function.comp_apply,Tk,shiftTk,H_shift,Dstar_shift,add_zero,zero_add]
  ring

theorem memLp_Dstar_shift (hD : MemLp (Dstar j n a) 2 (ν : Measure State)) (r : ℤ) :
    MemLp (Dstar (j+r) n a) 2 (ν : Measure State) := by
  have h := (identDistrib_shift hν (measurable_Dstar j n a) r 0).symm.memLp_snd hD
  simpa only [Function.comp_def,Dstar_shift] using h

include hmax

theorem integral_Tk (k : ℤ) :
    (∫ σ, Tk (Shape.slope μ p) k (H 0 σ) ∂(ν : Measure State)) = 0 := by
  simpa only [shiftTk,add_zero] using integral_shiftTk hν hmax k 0

omit hν in
theorem memLp_Tk (k : ℤ) :
    MemLp (fun σ => Tk (Shape.slope μ p) k (H 0 σ)) 2 (ν : Measure State) := by
  simpa only [shiftTk,add_zero] using memLp_shiftTk hmax k 0

theorem abs_integral_Tk_sub_averageTk_mul_le (k : ℤ) (hL : 0 < L)
    (hD : MemLp (Dstar j n a) 2 (ν : Measure State))
    (hδ : ∀ r : ℕ, r < L → Real.sqrt (∫ σ, (Dstar (j+r) n a σ - Dstar j n a σ)^2
      ∂(ν : Measure State)) ≤ δ) :
    |(∫ σ, Tk (Shape.slope μ p) k (H 0 σ) * Dstar j n a σ ∂(ν : Measure State)) -
      (∫ σ, averageTk (Shape.slope μ p) k L (H 0 σ) * Dstar j n a σ ∂(ν : Measure State))| ≤
      2 * |C| * Real.sqrt |(k:ℝ)| * δ := by
  rw [integral_averageTk_mul hmax k L hD]
  refine abs_sub_spatial_average_le hL fun r hr => ?_
  have hD' := memLp_Dstar_shift hν hD r
  have ht := memLp_shiftTk hmax k r
  rw [← integral_shiftTk_Dstar hν _ k j r, ← integral_sub
    (show Integrable (fun σ => shiftTk (Shape.slope μ p) k r (H 0 σ) * Dstar (j+r) n a σ)
      (ν : Measure State) from ht.integrable_mul hD')
    (show Integrable (fun σ => shiftTk (Shape.slope μ p) k r (H 0 σ) * Dstar j n a σ)
      (ν : Measure State) from ht.integrable_mul hD)]
  simp only [← mul_sub]
  exact (abs_integral_shiftTk_mul_le hν hmax k r (hD'.sub hD)).trans
    (mul_le_mul_of_nonneg_left (hδ r hr) (by positivity))

theorem abs_integral_Tk_Dstar_le (hk : 0 ≤ k) (hL : 0 < L)
    (hD : MemLp (Dstar j n a) 2 (ν : Measure State))
    (hδ : ∀ r : ℕ, r < L → Real.sqrt (∫ σ, (Dstar (j+r) n a σ - Dstar j n a σ)^2
      ∂(ν : Measure State)) ≤ δ) :
    |∫ σ, Tk (Shape.slope μ p) k (H 0 σ) * Dstar j n a σ ∂(ν : Measure State)| ≤
      2 * |C| * Real.sqrt k * δ + (2 * |C| * k / Real.sqrt L) *
        Real.sqrt (∫ σ, Dstar j n a σ ^ 2 ∂(ν : Measure State)) := by
  have he := abs_integral_Tk_sub_averageTk_mul_le hν hmax k hL hD hδ
  rw [abs_of_nonneg (Int.cast_nonneg hk)] at he
  have htri (a b : ℝ) : |a| ≤ |a-b| + |b| := by
    simpa only [sub_zero] using abs_sub_le a b 0
  exact (htri _ _).trans (add_le_add he
    (abs_integral_averageTk_mul_le hν hmax hk L hD))

end LPP.Profile
