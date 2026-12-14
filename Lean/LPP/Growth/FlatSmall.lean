module

public import LPP.Growth.FlatVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Shrinking spatial scales on the interior levels, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology
namespace LPP.Growth
open LowerTail Shape

namespace FlatSeq
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} (f : FlatSeq μ p₀ p₁)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem length_bound :
    ∃ C : ℝ, ∀ n, f.slope n 0 * lengthRatio μ (f.p n) (f.slope n 0) ≤ C := by
  obtain ⟨B,_,_,hB,_,_,hw⟩ := Tube.contact_estimates hμ hp₀ f.hI
  obtain ⟨C,hC,h⟩ := scales_linear hμ hp₀
  refine ⟨B*C,?_⟩
  intro n
  have hm := (f.b n).hm 0
  have hs := f.slope_pos hμ hp₀ n 0
  have hu := (hw _ (f.hp n) hm le_rfl).2.1.trans
    (mul_le_mul_of_nonneg_left (h _ (f.hp n).1 hm).2 hB.le)
  rw [lengthRatio, mul_div_cancel₀ _ hs.ne']
  apply le_of_mul_le_mul_left _ (Int.cast_pos.mpr hm)
  refine hu.trans_eq ?_
  ring

theorem center_length_bound (n : ℕ) :
    f.L n ≤ (1 + f.D) * lengthRatio μ (f.p n) (f.slope n 0) := by
  obtain ⟨_,hu,hv⟩ := f.variation hμ hp₀ n
  have hr : (1 : ℝ) ≤ f.r n := by exact_mod_cast f.rpos n
  have hl := lengthRatio_pos hμ (f.label hp₀ n) (f.slope_pos hμ hp₀ n 0)
  have h := hv.trans (mul_le_mul_of_nonneg_right (div_le_self f.hD.le hr) hl.le)
  linarith only [hu,h]

/-- Compare to the first level of the block directly. Geometric separation
overcomes the bounded multiplicative change in normalized length. -/
theorem small (i : ℤ) :
    Tendsto (fun n => f.S i n * f.L n) atTop (𝓝 0) := by
  obtain ⟨C,hC⟩ := f.length_bound hμ hp₀
  have ht : Tendsto (fun n => ((1 + f.D) * C) / (2:ℝ) ^ f.idx i n) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop
      ((tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)).comp (f.idx_top i))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht
    (Eventually.of_forall fun n => (mul_pos (f.Spos hμ hp₀ i n) (f.Lpos hμ hp₀ n)).le) ?_
  filter_upwards [f.inside_idx i 0] with n hn
  have hs : (2:ℝ) ^ f.idx i n * f.S i n ≤ f.slope n 0 := by
    simpa only [Nat.zero_add] using! f.separation n 0 (f.idx i n) (by omega)
  rw [le_div_iff₀ (by positivity),mul_comm _ ((2:ℝ)^_),← mul_assoc]
  refine (mul_le_mul hs (f.center_length_bound hμ hp₀ n)
    (f.Lpos hμ hp₀ n).le (f.slope_pos hμ hp₀ n 0).le).trans ?_
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left (hC n) (add_nonneg zero_le_one f.hD.le)

end FlatSeq
end LPP.Growth
