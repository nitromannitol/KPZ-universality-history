module

public import LPP.BlockDensity.Regular
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A pointwise product bound for the density of a sum -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.BlockDensity

variable {k : ℕ}

private theorem min_product (hk : 2 ≤ k) (f : Fin k → ℝ) (hf : ∀ i, 0 ≤ f i)
    (i : Fin k) (hmin : ∀ j, f i ≤ f j) :
    (∏ j, f j) ≤ ∏ j ∈ Finset.univ.erase i, f j ^ exponent k := by
  let s := Finset.univ.erase i
  have hk' : (2:ℝ) ≤ k := by exact_mod_cast hk
  have h : 0 < (k:ℝ)-1 := by linarith
  have hs : s.card = k-1 := by simp [s]
  have he (j : Fin k) :
      f j ^ exponent k = f j ^ (1/((k:ℝ)-1)) * f j := by
    rw [show exponent k = 1/((k:ℝ)-1)+1 by unfold exponent; field_simp; ring]
    rcases (hf j).eq_or_lt with hj|hj
    · rw [← hj,Real.zero_rpow (by positivity : (1/((k:ℝ)-1)+1) ≠ 0),mul_zero]
    exact Real.rpow_add_one hj.ne' _
  have ht : f i ≤ ∏ j ∈ s, f j ^ (1/((k:ℝ)-1)) := by
    refine le_trans (b := ∏ _j ∈ s, f i ^ (1/((k:ℝ)-1))) ?_
      (Finset.prod_le_prod₀ (fun _ _ => Real.rpow_nonneg (hf i) _) fun j _ =>
        Real.rpow_le_rpow (hf i) (hmin j) (by positivity))
    rw [Finset.prod_const,hs,← Real.rpow_mul_natCast (hf i),Nat.cast_sub (by omega),
      Nat.cast_one,div_mul_cancel₀ _ h.ne',Real.rpow_one]
  simp only [he,Finset.prod_mul_distrib]
  rw [← Finset.mul_prod_erase Finset.univ f (Finset.mem_univ i)]
  exact mul_le_mul_of_nonneg_right ht (Finset.prod_nonneg fun j _ => hf j)

/-- Omit a coordinate at which the density is smallest. Each resulting
term can be integrated in that coordinate with no residual density. -/
theorem product_bound (hk : 2 ≤ k) (f : Fin k → ℝ) (hf : ∀ i, 0 ≤ f i) :
    (∏ j, f j) ≤ ∑ i, ∏ j ∈ Finset.univ.erase i, f j ^ exponent k := by
  have : NeZero k := ⟨by omega⟩
  obtain ⟨i,hi,h⟩ := Finset.univ.exists_min_image f Finset.univ_nonempty
  exact (min_product hk f hf i (fun j => h j (Finset.mem_univ j))).trans
    (Finset.single_le_sum (fun _ _ => Finset.prod_nonneg
      fun j _ => Real.rpow_nonneg (hf j) _) hi)

end LPP.BlockDensity
