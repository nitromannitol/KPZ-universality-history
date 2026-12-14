module

public import LPP.Growth.SideInverse
import Mathlib.Tactic.Linarith

/-! # Inversion for compact families of contacts, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {p ρ s L t : ℕ → ℝ} {σ a b p₀ p₁ : ℝ}

/-- Shrinking spatial scales place the test point in the open half-line.
No sign or positivity assumption on the displacement is necessary. -/
theorem side_interior (σ : ℝ) {c : ℝ} (hc : 0 < c) (hρ : ∀ᶠ n in atTop, c ≤ ρ n)
    (hsmall : Tendsto (fun n => s n * L n) atTop (𝓝 0)) (ht : Tendsto t atTop (𝓝 b)) :
    ∀ᶠ n in atTop, 0 < ρ n + σ * t n * s n * L n := by
  have h := (ht.const_mul σ).mul hsmall
  rw [mul_zero] at h
  filter_upwards [hρ, h.eventually (lt_mem_nhds (neg_neg_of_pos hc))] with n hn hu
  rw [mul_assoc (σ * t n)]
  change -c < σ * t n * (s n * L n) at hu
  linarith only [hn,hu]

theorem side_interior_of_compact (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hp : ∀ n, p n ∈ Icc p₀ p₁) (hρ : ∀ n, ρ n ∈ contacts μ (p n)) (σ : ℝ)
    (hsmall : Tendsto (fun n => s n * L n) atTop (𝓝 0)) (ht : Tendsto t atTop (𝓝 b)) :
    ∀ᶠ n in atTop, 0 < ρ n + σ * t n * s n * L n := by
  obtain ⟨c,_,hc,_,hr⟩ := compact_contact_range hμ hp₀ ((hp 0).1.trans (hp 0).2)
  exact side_interior σ hc (Eventually.of_forall fun n => (hr _ (hp n) (hρ n)).1) hsmall ht

/-- Both cases of (5.6) under a uniform positive lower bound on the contacts,
written with the unnormalized one-sided lengths. -/
theorem side_inverse_of_small (hμ : ConditionB μ) (hp : ∀ n, (∫ x, x ∂μ) < p n)
    (hρ : ∀ n, ρ n ∈ contacts μ (p n)) (hσ : |σ| = 1)
    (hs : ∀ n, 0 < s n) (hL : ∀ n, 0 < L n)
    (hsmall : Tendsto (fun n => s n * L n) atTop (𝓝 0))
    {c : ℝ} (hc : 0 < c) (hbound : ∀ᶠ n in atTop, c ≤ ρ n)
    (hratio : ∀ r : ℝ, 0 < r → Tendsto
      (fun n => sideLength μ (p n) (ρ n) σ (r * s n) / (r * s n * L n)) atTop (𝓝 a))
    (ht : Tendsto t atTop (𝓝 b)) (hb : 0 < b) :
    let f := fun n => deficit μ (p n) (ρ n + σ * t n * s n * L n) / s n
    0 ≤ a ∧ (0 < a → Tendsto f atTop (𝓝 (b / a))) ∧
      (a = 0 → Tendsto f atTop atTop) := by
  have hx := (side_interior σ hc hbound hsmall ht).mono fun _ hn => hn.le
  have hr : ∀ r : ℝ, 0 < r → Tendsto
      (fun n => sideRatio μ (p n) (ρ n) σ (r * s n) / L n) atTop (𝓝 a) := by
    intro r hr
    simpa only [sideRatio, div_div_eq_mul_div, div_mul_eq_div_div] using hratio r hr
  refine ⟨?_, side_inverse hμ hp hρ hσ hs hL hr ht hb hx,
    side_inverse_atTop hμ hp hρ hσ hs hL hr ht hb hx⟩
  exact ge_of_tendsto' (hr 1 one_pos) fun n =>
    div_nonneg (sideRatio_nonneg _ _ _ _ _ (mul_pos one_pos (hs n)).le) (hL n).le

end LPP.Growth
