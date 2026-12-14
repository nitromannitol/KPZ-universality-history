module

public import LPP.Profile.AverageTkDisplacement
import Mathlib.Tactic.Ring

/-! # Error in replacing centered spatial averages, p. 58 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory

namespace LPP.Profile

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X Y : ℕ → Ω → ℝ} {W : Ω → ℝ} {L : ℕ} {δ : ℝ} {c d : ℝ}

private theorem average_product (hX : ∀ r, MemLp (X r) 2 P)
    (hW : MemLp W 2 P) (c : ℝ) (L : ℕ) :
    (∫ σ, ((∑ r ∈ Finset.range L, (X r σ - c)) / L) * W σ ∂P) =
      (∑ r ∈ Finset.range L, ∫ σ, (X r σ - c) * W σ ∂P) / L := by
  simp only [div_mul_eq_mul_div, Finset.sum_mul]
  rw [integral_div, integral_finsetSum (Finset.range L)
    (f := fun r σ => (X r σ - c) * W σ)
    (fun r _ => ((hX r).sub (memLp_const c)).integrable_mul hW)]

private theorem centered_product_le {f g : Ω → ℝ}
    (hf : MemLp f 2 P) (hg : MemLp g 2 P) (hW : MemLp W 2 P)
    (hef : (∫ σ, f σ ∂P) = c) (heg : (∫ σ, g σ ∂P) = d)
    (hδ : Real.sqrt (∫ σ, (g σ - f σ)^2 ∂P) ≤ δ) :
    |(∫ σ, (f σ - c) * W σ ∂P) - (∫ σ, (g σ - d) * W σ ∂P)| ≤
      δ * Real.sqrt (∫ σ, W σ ^ 2 ∂P) := by
  let u := fun σ => g σ - f σ
  have hu : MemLp u 2 P := hg.sub hf
  have he : (∫ σ, u σ ∂P) = d-c := by
    unfold u
    rw [integral_sub (hg.integrable (by norm_num))
      (hf.integrable (by norm_num)), heg, hef]

  have hv := variance_le_expectation_sq hu.aestronglyMeasurable
  rw [variance_eq_integral hu.aemeasurable, he] at hv
  have hc : MemLp (fun σ => u σ - (d-c)) 2 P := hu.sub (memLp_const _)
  rw [abs_sub_comm, ← integral_sub
    (show Integrable (fun σ => (g σ - d)*W σ) P from
      (hg.sub (memLp_const d)).integrable_mul hW)
    (show Integrable (fun σ => (f σ - c)*W σ) P from
      (hf.sub (memLp_const c)).integrable_mul hW)]
  have ht : ∀ σ, (g σ - d)*W σ - (f σ - c)*W σ = (u σ - (d-c))*W σ := by
    intro σ
    unfold u
    ring
  simp_rw [ht]
  exact (abs_integral_mul_le_sqrt_sq hc hW).trans
    (mul_le_mul_of_nonneg_right ((Real.sqrt_le_sqrt hv).trans hδ) (Real.sqrt_nonneg _))

/-- Centering can only reduce the second moment of the difference.
No independence of the test and the multiplier is required. -/
theorem average_approximation (hX : ∀ r, MemLp (X r) 2 P) (hY : ∀ r, MemLp (Y r) 2 P)
    (hW : MemLp W 2 P) (hL : 0 < L)
    (hx : ∀ r, (∫ σ, X r σ ∂P) = c) (hy : ∀ r, (∫ σ, Y r σ ∂P) = d)
    (hδ : ∀ r, Real.sqrt (∫ σ, (Y r σ - X r σ)^2 ∂P) ≤ δ) :
    |∫ σ, ((∑ r ∈ Finset.range L, (X r σ - c)) / L) * W σ ∂P| ≤
      δ * Real.sqrt (∫ σ, W σ ^ 2 ∂P) +
      |∫ σ, ((∑ r ∈ Finset.range L, (Y r σ - d)) / L) * W σ ∂P| := by

  have tri (x y : ℝ) : |x| ≤ |x-y| + |y| := by simpa only [sub_zero] using abs_sub_le x y 0
  rw [average_product hX hW, average_product hY hW]
  refine (tri _ _).trans (add_le_add_left ?_ _)
  rw [← sub_div, ← Finset.sum_sub_distrib, abs_div, abs_of_pos (show 0 < (L:ℝ) from Nat.cast_pos.mpr hL),
    div_le_iff₀ (Nat.cast_pos.mpr hL)]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  refine (Finset.sum_le_sum (s := Finset.range L) fun r _ =>
    centered_product_le (hX r) (hY r) hW (hx r) (hy r) (hδ r)).trans_eq ?_
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_comm]

end LPP.Profile
