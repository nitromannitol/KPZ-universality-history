module

public import LPP.Growth.ReachShift
import Mathlib.Tactic.Ring

/-! # The cost at a sufficiently early height with the new label, p. 69 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped Topology

namespace LPP.Growth.FlatSeq
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ σ ε : ℝ} (f : FlatSeq μ p₀ p₁)
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
  (hσ : |σ| = 1) (ha : 0 < f.side σ)

include hμ hp₀ hσ ha

/-- The change of label multiplies the earlier cost scale by at most
a common constant for all fixed earlier indices. -/
theorem shift_cost_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ i : ℕ, ∀ᶠ n in atTop,
      costScale μ (f.shift σ n) (f.hpos (-(i:ℤ)) n) ≤
        C * costScale μ (f.p n) (f.hpos (-(i:ℤ)) n) := by
  let B := |σ / f.side σ| + 1
  have hB : |σ / f.side σ| < B := lt_add_one _
  have hb := (abs_nonneg _).trans_lt hB
  obtain ⟨h₁,h₂⟩ := f.shift_limit hμ hp₀ hσ ha
  refine ⟨3 * (B+2), by positivity, fun i => ?_⟩
  filter_upwards [f.shift_gt_mean hμ hp₀ σ, h₁.abs.eventually (gt_mem_nhds hB),
    h₂.eventually (gt_mem_nhds zero_lt_one), f.earlier hμ hp₀ i] with n hn hu hv he
  exact costScale_relabel_le hμ (f.label hp₀ n) hn (f.hρ n) (f.hpos _ n)
    (f.Spos hμ hp₀ 0 n) he.2.1 hu.le ((div_lt_one (f.Spos hμ hp₀ 0 n)).mp hv).le

/-- Choose the earlier height once for the prescribed tolerance. -/
theorem shift_cost_small (hε : 0 < ε) :
    ∀ᶠ i : ℕ in atTop, ∀ᶠ n in atTop,
      costScale μ (f.shift σ n) (f.hpos (-(i:ℤ)) n) ≤ ε * f.A n := by
  obtain ⟨C,hC,hcost⟩ := f.shift_cost_bound hμ hp₀ hσ ha
  filter_upwards [(tendsto_pow_atTop_atTop_of_one_lt f.hK).eventually
    (eventually_ge_atTop (4*C/ε))] with i hi
  have hi' : 4*C ≤ ε * f.K^i := (div_le_iff₀' hε).mp hi
  filter_upwards [hcost i, f.earlier hμ hp₀ i] with n hn he
  apply le_of_mul_le_mul_left _ (pow_pos (zero_lt_one.trans f.hK) i)
  refine (mul_le_mul_of_nonneg_left hn (pow_nonneg (zero_le_one.trans f.hK.le) i)).trans ?_
  rw [mul_left_comm]
  refine (mul_le_mul_of_nonneg_left he.2.2.1 hC.le).trans ?_
  refine le_trans ?_ (le_trans (mul_le_mul_of_nonneg_right hi' (f.Apos hμ hp₀ n).le) ?_)
  · exact le_of_eq (by ring)
  exact le_of_eq (by ring)

end LPP.Growth.FlatSeq
