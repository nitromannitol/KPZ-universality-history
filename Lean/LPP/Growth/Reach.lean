module

public import LPP.Growth.ReachCost
public import LPP.Growth.FlatLimits
import Mathlib.Tactic.Ring

/-!
# Reaching arbitrarily many starting columns at small cost, p. 69

Fix an earlier index `i` after the tolerance is prescribed. Its cost scale
is bounded below by `A / (4 K^i)`, so a single fixed multiplier of the
earlier transverse scale suffices for each desired multiple of `W`.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth.FlatSeq
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ q₀ q₁ σ ε : ℝ}
  (f : FlatSeq μ p₀ p₁) (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
  (hσ : |σ| = 1) (ha : 0 < f.side σ)

include hμ hp₀ hσ ha

theorem shift_diff_zero :
    Tendsto (fun n => f.p n - f.shift σ n) atTop (𝓝 0) :=
  label_diff_tendsto_zero (f.Lpos hμ hp₀) (f.L_top hμ hp₀).inv_tendsto_atTop
    (f.shift_limit hμ hp₀ hσ ha).1

theorem shift_mem (hl : q₀ < p₀) (hr : p₁ < q₁) :
    ∀ᶠ n in atTop, f.shift σ n ∈ Icc q₀ q₁ :=
  eventually_label_mem f.hp hl hr (f.shift_diff_zero hμ hp₀ hσ ha)

/-- Whenever the shifted scale is within the tolerance, the width at
that tolerance is eventually larger than any fixed multiple of W. -/
theorem shift_width_top (hε : 0 < ε) (i : ℕ)
    (hc : ∀ᶠ n in atTop, costScale μ (f.shift σ n) (f.hpos (-(i:ℤ)) n) ≤ ε * f.A n) :
    Tendsto (fun n => (widthAt μ (f.shift σ n) (f.hpos (-(i:ℤ)) n) (ε * f.A n) : ℝ) /
      f.W n) atTop atTop := by
  obtain ⟨q,hq,hq₀⟩ := exists_between hp₀
  have hq₁ := lt_add_one p₁
  obtain ⟨B,_,_,hB,_,_,hb⟩ := Tube.contact_estimates hμ hq
    (hq₀.le.trans (f.hI.trans hq₁.le))
  refine tendsto_atTop.2 fun R => ?_
  let j := -(i:ℤ)
  let r := max R 1
  let t := B * r * (4 * f.K^i)
  have hr : 0 < r := zero_lt_one.trans_le (le_max_right _ _)
  have hK := zero_lt_one.trans f.hK
  have ht : 0 < t := by unfold t; positivity
  have he : 0 < ε/4 := by positivity
  have hx := side_interior_of_compact hμ hp₀ f.hp f.hρ σ (f.small hμ hp₀ j)
    (tendsto_const_nhds (x := t))
  filter_upwards [f.earlier hμ hp₀ i, f.shift_mem hμ hp₀ hσ ha hq₀ hq₁,
    hc, hx, (f.shift_deficit_zero hμ hp₀ hσ ha i).eventually (gt_mem_nhds he),
    (f.shift_deficit_side_zero hμ hp₀ hσ ha i ht).eventually (gt_mem_nhds he)]
    with n hE hp hcost hxn h₁ h₂
  have hcut := f.hpos j n
  have hA := costScale_pos hμ (f.label hp₀ n) hcut
  have hu := (le_mul_of_one_le_left hA.le (one_le_pow₀ f.hK.le)).trans hE.2.2.1
  have hlen := reach_length_le hμ (hq.trans_le hp.1) hσ hcut hε hu (f.hρ n).1
    hxn.le h₁.le h₂.le (f.Spos hμ hp₀ j n)
  have hw := (hb _ hp hcut hcost).2.1
  refine (le_max_left R 1).trans ((le_div_iff₀ (f.Wpos hμ hp₀ n)).mpr ?_)
  apply le_of_mul_le_mul_left _ hB
  refine le_trans ?_ (hlen.trans hw)
  have hlow := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hE.2.2.2 (mul_pos hB hr).le) (f.Lpos hμ hp₀ n).le
  unfold W t
  convert hlow using 1 <;> ring

/-- The two claims for the earlier height and the nearby label. -/
theorem reach (hε : 0 < ε) :
    ∀ᶠ i : ℕ in atTop,
      (∀ᶠ n in atTop, costScale μ (f.shift σ n) (f.hpos (-(i:ℤ)) n) ≤ ε * f.A n) ∧
      Tendsto (fun n => (widthAt μ (f.shift σ n) (f.hpos (-(i:ℤ)) n) (ε * f.A n) : ℝ) /
        f.W n) atTop atTop :=
  (f.shift_cost_small hμ hp₀ hσ ha hε).mono fun i hc =>
    ⟨hc, f.shift_width_top hμ hp₀ hσ ha hε i hc⟩

end LPP.Growth.FlatSeq
