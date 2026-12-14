module

public import LPP.Growth.LabelLimit
public import LPP.Growth.LabelScore
import Mathlib.Tactic.Linarith

/-! # The nearby label on a side with positive limiting length, p. 69 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {p p' ρ s L : ℕ → ℝ} {p₀ p₁ q₀ q₁ σ a : ℝ}

/-- Apply (5.6) at the three test parameters for the two secants.
The compact label interval gives a common positive lower bound on the contacts. -/
theorem label_change_of_side (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hp : ∀ n, p n ∈ Icc p₀ p₁) (hρ : ∀ n, ρ n ∈ contacts μ (p n))
    (hσ : |σ| = 1) (hs : ∀ n, 0 < s n) (hL : ∀ n, 0 < L n)
    (hsmall : Tendsto (fun n => s n * L n) atTop (𝓝 0))
    (hratio : ∀ r : ℝ, 0 < r → Tendsto
      (fun n => sideRatio μ (p n) (ρ n) σ (r * s n) / L n) atTop (𝓝 a)) (ha : 0 < a) :
    Tendsto (fun n => (p n - shiftedLabel μ (ρ n) σ (s n) (L n)) * L n)
      atTop (𝓝 (σ / a)) ∧
    Tendsto (fun n => deficit μ (shiftedLabel μ (ρ n) σ (s n) (L n)) (ρ n) / s n)
      atTop (𝓝 0) := by
  obtain ⟨c,_,hc,_,hb⟩ := compact_contact_range hμ hp₀ ((hp 0).1.trans (hp 0).2)
  have hr : ∀ᶠ n in atTop, c ≤ ρ n := Eventually.of_forall fun n => (hb _ (hp n) (hρ n)).1
  refine label_change hμ hρ hσ hs hsmall ⟨c,hc,hr⟩ fun t ht => ?_
  have hx := side_interior σ hc hr hsmall (tendsto_const_nhds (x := t))
  exact side_inverse hμ (fun n => hp₀.trans_le (hp n).1) hρ hσ hs hL hratio
    tendsto_const_nhds ht (hx.mono fun _ hn => hn.le) ha

/-- The label difference vanishes since the transverse length per unit of
cost diverges. A limit for the original labels is unnecessary. -/
theorem label_diff_tendsto_zero {b : ℝ} (hL : ∀ n, 0 < L n)
    (hsmall : Tendsto (fun n => (L n)⁻¹) atTop (𝓝 0))
    (h : Tendsto (fun n => (p n - p' n) * L n) atTop (𝓝 b)) :
    Tendsto (fun n => p n - p' n) atTop (𝓝 0) := by
  have ht := h.mul hsmall
  rw [mul_zero] at ht
  refine ht.congr' (Eventually.of_forall fun n => ?_)
  exact mul_inv_cancel_right₀ (hL n).ne' _

theorem eventually_label_mem (hp : ∀ n, p n ∈ Icc p₀ p₁) (hl : q₀ < p₀) (hr : p₁ < q₁)
    (h : Tendsto (fun n => p n - p' n) atTop (𝓝 0)) :
    ∀ᶠ n in atTop, p' n ∈ Icc q₀ q₁ := by
  filter_upwards [h.eventually (gt_mem_nhds (sub_pos.mpr hl)),
    h.eventually (lt_mem_nhds (sub_neg.mpr hr))] with n hn hn'
  constructor <;> linarith only [hn, hn', (hp n).1, (hp n).2]

theorem eventually_label_sign (hσ : |σ| = 1) (ha : 0 < a) (hL : ∀ n, 0 < L n)
    (h : Tendsto (fun n => (p n - p' n) * L n) atTop (𝓝 (σ / a))) :
    ∀ᶠ n in atTop, 0 < σ * (p n - p' n) := by
  have h' := h.const_mul σ
  have he : σ * σ = 1 := by rw [← sq, ← sq_abs, hσ, one_pow]
  rw [← mul_div_assoc, he] at h'
  filter_upwards [h'.eventually (lt_mem_nhds (one_div_pos.mpr ha))] with n hn
  rw [← mul_assoc] at hn
  exact pos_of_mul_pos_left hn (hL n).le

end LPP.Growth
