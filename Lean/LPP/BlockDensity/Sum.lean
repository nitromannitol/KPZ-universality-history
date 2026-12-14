module

public import LPP.BlockDensity.Product
public import LPP.BlockDensity.Slice
import Mathlib.Tactic.Linarith

/-! # A bounded density for sums of k independent vertex weights, p. 92 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.BlockDensity
open Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {k : ℕ} {E : Set ℝ}

def bound (μ : Measure ℝ) [IsProbabilityMeasure μ] (k : ℕ) : ℝ :=
  1 + k * (∫ t, f₀ μ t ^ exponent k)^(k-1)

theorem bound_pos (hμ : ConditionB μ) (k : ℕ) : 0 < bound μ k := by
  have h : 0 ≤ ∫ t, f₀ μ t ^ exponent k :=
    integral_nonneg fun t => Real.rpow_nonneg (f₀_nonneg hμ t) _
  unfold bound
  positivity

theorem sum_density (hμ : ConditionB μ) (hk : Regular μ k) (hE : MeasurableSet E) :
    (Measure.pi (fun _ : Fin k => μ)) {y | (∑ j, y j) ∈ E} ≤
      ENNReal.ofReal (bound μ k) * volume E := by
  by_cases hf : volume E = ⊤
  · rw [hf,ENNReal.mul_top (ENNReal.ofReal_pos.mpr (bound_pos hμ k)).ne']
    exact le_top
  let g := fun x => f₀ μ x ^ exponent k
  have hn (x) : 0 ≤ g x := Real.rpow_nonneg (f₀_nonneg hμ x) _
  have hm : Measurable g := (measurable_f₀ μ).pow_const _
  let F := fun (i : Fin k) (y : Fin k → ℝ) =>
    ENNReal.ofReal (∏ j ∈ Finset.univ.erase i, g (y j))
  have hme (i : Fin k) : Measurable (F i) :=
    (Finset.measurable_fun_prod _ fun j _ => hm.comp (measurable_pi_apply j)).ennreal_ofReal
  have hse : MeasurableSet {y : Fin k → ℝ | (∑ j, y j) ∈ E} :=
    hE.preimage (by fun_prop : Measurable (fun y : Fin k → ℝ => ∑ j, y j))
  rw [iid_density hμ,withDensity_apply _ hse]
  refine le_trans (b := ∫⁻ y in {y : Fin k → ℝ | (∑ j, y j) ∈ E}, ∑ i, F i y) ?_ ?_
  · refine lintegral_mono fun y => ?_
    have h := ENNReal.ofReal_le_ofReal
      (product_bound hk.1 (fun j => f₀ μ (y j)) fun j => f₀_nonneg hμ _)
    rw [ENNReal.ofReal_sum_of_nonneg
      (fun i _ => Finset.prod_nonneg fun j _ => hn (y j))] at h
    exact h
  rw [lintegral_finsetSum _ (fun i _ => hme i)]
  have hh (i : Fin k) : (∫⁻ y in {y : Fin k → ℝ | (∑ j, y j) ∈ E}, F i y) =
      ENNReal.ofReal ((∫ x, g x)^(k-1)) * volume E := sum_slice i hk.2 hn hE hf
  simp only [hh,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  rw [← mul_assoc,← ENNReal.ofReal_natCast,← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
  exact mul_le_mul_left (ENNReal.ofReal_le_ofReal
    (le_add_of_nonneg_left zero_le_one)) _

end LPP.BlockDensity
