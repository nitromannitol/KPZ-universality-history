module

public import LPP.Growth.ReachLength
public import LPP.Growth.FlatSmall

/-! # The label shift along the selected family of heights, p. 69 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Growth.FlatSeq
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ σ t : ℝ} (f : FlatSeq μ p₀ p₁)
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
  (hσ : |σ| = 1) (ha : 0 < f.side σ)

include hμ hp₀

theorem shift_gt_mean (σ : ℝ) : ∀ᶠ n in atTop, (∫ x, x ∂μ) < f.shift σ n := by
  have hx := side_interior_of_compact hμ hp₀ f.hp f.hρ σ (f.small hμ hp₀ 0)
    (tendsto_const_nhds (x := (1:ℝ)))
  simp only [mul_one] at hx
  exact hx.mono fun _ hn => mean_lt_shiftedLabel hμ hn

include hσ ha

/-- First-order price change and the smaller-order error at the old contact. -/
theorem shift_limit :
    Tendsto (fun n => (f.p n - f.shift σ n) * f.L n) atTop (𝓝 (σ / f.side σ)) ∧
    Tendsto (fun n => deficit μ (f.shift σ n) (f.ρ n) / f.S 0 n) atTop (𝓝 0) :=
  label_change_of_side hμ hp₀ f.hp f.hρ hσ (f.Spos hμ hp₀ 0) (f.Lpos hμ hp₀)
    (f.small hμ hp₀ 0) (f.side_limit hμ hp₀ 0 hσ) ha

theorem shift_sign : ∀ᶠ n in atTop, 0 < σ * (f.p n - f.shift σ n) :=
  eventually_label_sign hσ ha (f.Lpos hμ hp₀) (f.shift_limit hμ hp₀ hσ ha).1

/-- The new deficit at the original contact stays negligible relative to
each earlier level, which is at least the central level. -/
theorem shift_deficit_zero (i : ℕ) :
    Tendsto (fun n => deficit μ (f.shift σ n) (f.ρ n) / f.S (-(i:ℤ)) n) atTop (𝓝 0) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    (f.shift_limit hμ hp₀ hσ ha).2 ?_ ?_
  · filter_upwards [f.shift_gt_mean hμ hp₀ σ] with n hn
    exact div_nonneg (deficit_nonneg hμ hn (f.hρ n).1) (f.Spos hμ hp₀ _ n).le
  · filter_upwards [f.shift_gt_mean hμ hp₀ σ, f.earlier hμ hp₀ i] with n hn he
    exact div_le_div_of_nonneg_left (deficit_nonneg hμ hn (f.hρ n).1)
      (f.Spos hμ hp₀ 0 n) he.2.1

/-- After tilting, the entire original linear limit cancels. -/
theorem shift_deficit_side_zero (i : ℕ) (ht : 0 < t) :
    Tendsto (fun n => deficit μ (f.shift σ n)
      (f.ρ n + σ*t*f.S (-(i:ℤ)) n*f.L n) / f.S (-(i:ℤ)) n) atTop (𝓝 0) := by
  let j := -(i:ℤ)
  have hx := side_interior_of_compact hμ hp₀ f.hp f.hρ σ (f.small hμ hp₀ j)
    (tendsto_const_nhds (x := t))
  have h := side_inverse hμ (f.label hp₀) f.hρ hσ (f.Spos hμ hp₀ j) (f.Lpos hμ hp₀)
    (f.side_limit hμ hp₀ j hσ) tendsto_const_nhds ht (hx.mono fun _ hn => hn.le) ha
  exact deficit_relabel_tendsto f.hρ hσ (f.Spos hμ hp₀ j) (f.shift_limit hμ hp₀ hσ ha).1
    (f.shift_deficit_zero hμ hp₀ hσ ha i) h

end LPP.Growth.FlatSeq
