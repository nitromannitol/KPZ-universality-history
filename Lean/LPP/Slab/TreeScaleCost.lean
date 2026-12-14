module

public import LPP.Slab.TreeScaleBasic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Total loss over the connection tree, p. 78 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α B : ℝ} {H : ℤ}

theorem tree_cost_le (hH : 0 < H) (hrec : IsRecord μ p hH α B) (j : ℕ)
    (hw : (2:ℝ)^(j+1) ≤ width μ p hH) :
    treeCost μ p j ≤ B * ((2:ℝ)^(j+1) / width μ p hH)^α * costScale μ p hH :=
  hrec _ (one_le_pow₀ (by norm_num)) hw

private theorem tree_cost_reflect (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hα : 0 < α) (hB : 1 ≤ B) (hH : 0 < H) (hr : IsRecord μ p hH α B)
    {J k : ℕ} (hw : (2:ℝ)^J ≤ width μ p hH) (hk : k < J) :
    treeCost μ p (J-1-k) ≤ B * ((2:ℝ)^α)⁻¹^k * costScale μ p hH := by
  have hA := costScale_pos hμ hp hH
  have he : (2:ℝ)^(J-1-k+1) * 2^k = 2^J := by rw [← pow_add]; congr 1; omega
  have hle : (2:ℝ)^(J-1-k+1) ≤ width μ p hH :=
    (pow_le_pow_right₀ (by norm_num) (show J-1-k+1 ≤ J by omega)).trans hw
  refine (tree_cost_le hH hr _ hle).trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left ?_ (zero_le_one.trans hB)) hA.le)
  have hW : 0 < (width μ p hH:ℝ) := (by positivity : (0:ℝ) < 2^J).trans_le hw
  have hq : (2:ℝ)^(J-1-k+1) / width μ p hH ≤ (2^k:ℝ)⁻¹ := by
    rw [← one_div,div_le_div_iff₀ hW (by positivity),he,one_mul]
    exact hw
  refine (Real.rpow_le_rpow (by positivity) hq hα.le).trans_eq ?_
  rw [Real.inv_rpow (by positivity), ← Real.rpow_natCast_mul (by norm_num : (0:ℝ) ≤ 2),
    mul_comm (k:ℝ), Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2), inv_pow]

/-- Reversing the order of stages produces a geometric series with a
linear factor. Its bound is independent of the width fraction. -/
theorem tree_cost_sum (hμ : ConditionB μ) (hα : 0 < α) (hB : 1 ≤ B) :
    ∃ C : ℝ, 0 < C ∧ ∀ p : ℝ, (∫ x, x ∂μ) < p → ∀ {H : ℤ} (hH : 0 < H),
      IsRecord μ p hH α B → ∀ J : ℕ, (2:ℝ)^J ≤ width μ p hH →
      treeBudget μ p J ≤ C * costScale μ p hH := by
  let q := ((2:ℝ)^α)⁻¹
  have hq : 0 < q := by unfold q; positivity
  have hql : q < 1 := inv_lt_one_of_one_lt₀ (Real.one_lt_rpow (by norm_num) hα)
  let f : ℕ → ℝ := fun k => ((k:ℝ)+1)*q^k
  have hf : Summable f := by
    have hn : ‖q‖ < 1 := by rwa [Real.norm_eq_abs,abs_of_pos hq]
    simpa only [f,add_mul,one_mul,pow_one] using
      (summable_pow_mul_geometric_of_norm_lt_one 1 hn).add (summable_geometric_of_lt_one hq.le hql)
  have hf' (k : ℕ) : 0 ≤ f k := by unfold f; positivity
  have hs : 0 ≤ ∑' k, f k := tsum_nonneg hf'
  have hb := zero_lt_one.trans_le hB
  refine ⟨((∑' k, f k)+1)*B,by positivity,?_⟩
  intro p hp H hH hr J hw
  have hA := costScale_pos hμ hp hH
  unfold treeBudget
  rw [← Finset.sum_range_reflect]
  calc
    _ ≤ ∑ k ∈ Finset.range J, f k * B * costScale μ p hH := by
      refine Finset.sum_le_sum fun k hk => ?_
      have hk' := Finset.mem_range.mp hk
      have he : (J:ℝ) - (↑(J-1-k:ℕ):ℝ) = k+1 := by
        rw [sub_eq_iff_eq_add]
        exact_mod_cast (show J = k+1+(J-1-k) by omega)
      rw [he]
      refine (mul_le_mul_of_nonneg_left (tree_cost_reflect hμ hp hα hB hH hr hw hk')
        (by positivity)).trans_eq ?_
      unfold f q
      ring
    _ ≤ _ := by
      rw [← Finset.sum_mul, ← Finset.sum_mul]
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
        ((hf.sum_le_tsum _ (fun k _ => hf' k)).trans (le_add_of_nonneg_right zero_le_one))
        hb.le) hA.le

end LPP.Slab

