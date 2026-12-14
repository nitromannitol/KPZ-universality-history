module

public import LPP.Growth.HeightWidthRatio
import Mathlib.Tactic.Linarith

/-!
# Short connections at dyadic heights, p. 67

Choose a single dyadic fraction of m, independently of n. Its scale
is at most ε times the central scale, and its width stays at least
a positive fraction of the central width.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Growth.DyadicFamily
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (d : DyadicFamily μ p₀ p₁) (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)

include hμ hp₀

theorem short_height_cost {ε : ℝ} (hε : 0 < ε) {j : ℕ} (hj : (1/2:ℝ)^j ≤ ε/4) :
    ∀ᶠ n in atTop, costScale μ (d.p n) (d.height_pos j one_pos n) ≤
      ε * costScale μ (d.p n) (d.m_pos n) := by
  filter_upwards [d.half_D_le_costScale hμ hp₀,
    d.costScale_bound hμ hp₀ j (show 0 < 1 by decide)] with n hn hu
  rw [Nat.cast_one] at hu
  rw [div_pow,one_pow] at hj
  have ht := mul_le_mul_of_nonneg_right hj (d.D_pos hμ hp₀ n).le
  linarith only [hu,ht,mul_le_mul_of_nonneg_left hn hε.le]

theorem short_height (hI : p₀ ≤ p₁) {ε : ℝ} (hε : 0 < ε) :
    ∃ j : ℕ, 1 ≤ j ∧ ∃ c : ℝ, 0 < c ∧
      (∀ᶠ n in atTop, 2 * d.height j 1 n ≤ d.m n) ∧
      (∀ᶠ n in atTop, costScale μ (d.p n) (d.height_pos j one_pos n) ≤
        ε * costScale μ (d.p n) (d.m_pos n)) ∧
      ∀ᶠ n in atTop, c * width μ (d.p n) (d.m_pos n) ≤
        (width μ (d.p n) (d.height_pos j one_pos n) : ℝ) := by
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2)
    (by norm_num : (1/2:ℝ) < 1)
  obtain ⟨j,hj,he⟩ := ((eventually_ge_atTop (1:ℕ)).and
    (ht.eventually (gt_mem_nhds (show 0 < ε/4 by positivity)))).exists
  have hs : (1/2:ℝ)^j < ε/4 := he
  obtain ⟨c,hc,hw⟩ := d.height_width_lower hμ hp₀ hI j
  exact ⟨j,hj,c,hc,d.height_half hj,d.short_height_cost hμ hp₀ hε hs.le,hw⟩

end LPP.Growth.DyadicFamily
