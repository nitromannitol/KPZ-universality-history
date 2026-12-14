module
public import LPP.Growth.DyadicTiling
import Mathlib.Tactic.Linarith

/-! The normalized loss scale converges at every fixed positive dyadic ratio. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

namespace DyadicFamily

variable (d : DyadicFamily μ p₀ p₁)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem maxScale_bound (j : ℕ) {L : ℕ} (hL : 0 < L) :
    ∀ᶠ n in atTop, maxScale μ (d.p n) (d.height_pos j hL n) ≤
      ((L : ℝ) / 2 ^ j) * d.D n := by
  filter_upwards [height_factor j L] with n hn
  have hg : 0 < L * 2 ^ (n + 1 - j) := by positivity
  have hm := maxScale_mul hμ (hp₀.trans_le (d.hp n).1) (d.ha n) hg
  rw [hn, mul_assoc] at hm
  exact hm

theorem costScale_bound (j : ℕ) {L : ℕ} (hL : 0 < L) :
    ∀ᶠ n in atTop, costScale μ (d.p n) (d.height_pos j hL n) ≤
      2 * ((L : ℝ) / 2 ^ j) * d.D n := by
  filter_upwards [d.maxScale_bound hμ hp₀ j hL] with n hn
  obtain ⟨ha,_,hb,_⟩ := scale_comparison hμ (hp₀.trans_le (d.hp n).1) (d.height_pos j hL n)
  linarith only [ha,hb,hn]

theorem freeAbsMean_bound (j : ℕ) {L : ℕ} (hL : 0 < L) :
    ∀ᶠ n in atTop, freeAbsMean μ (d.p n) (d.height_pos j hL n) ≤
      2 * ((L : ℝ) / 2 ^ j) * d.D n := by
  filter_upwards [d.costScale_bound hμ hp₀ j hL] with n hn
  exact (freeAbsMean_le_scale hμ (hp₀.trans_le (d.hp n).1) _).trans hn

theorem lossScale_tendsto (j : ℕ) {L : ℕ} (hL : 0 < L) :
    Tendsto (fun n => lossScale μ (d.p n) (d.height_pos j hL n) / d.D n)
      atTop (𝓝 ((L : ℝ) / 2 ^ j)) := by
  let r := (L : ℝ) / 2 ^ j
  have hk := (tendsto_natCast_atTop_atTop (R := ℝ)).comp powerFactor_tendsto
  have he : Tendsto (fun n => r ^ 2 / (powerFactor n : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hk
  have hl := (powerFactor_ratio_tendsto.const_mul r).sub he
  rw [mul_one, sub_zero] at hl
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hl tendsto_const_nhds ?_ ?_
  · filter_upwards [height_factor j L] with n hn
    exact dyadic_tile_lower hμ (hp₀.trans_le (d.hp n).1) (d.ha n)
      (powerFactor_pos n) (show 0 < L * 2 ^ (n + 1 - j) by positivity) hn (d.h n)
  · filter_upwards [d.maxScale_bound hμ hp₀ j hL] with n hn
    rw [div_le_iff₀ (d.D_pos hμ hp₀ n)]
    exact (lossScale_le_maxScale μ _ _ _ le_rfl).trans hn

end DyadicFamily

end LPP.Growth

