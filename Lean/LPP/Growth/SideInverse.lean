module

public import LPP.Growth.SideBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Inverting the two one-sided length limits, equation (5.6)

The level test is valid eventually for every fixed positive level multiplier,
including when the displacement multiplier varies along the sequence.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped Topology

namespace LPP.Growth
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {σ : ℝ}

theorem scaled_deficit_le_iff {p ρ s L t r : ℝ} (hμ : ConditionB μ)
    (hp : (∫ x, x ∂μ) < p) (hρ : ρ ∈ contacts μ p) (hσ : |σ| = 1)
    (hs : 0 < s) (hL : 0 < L) (ht : 0 ≤ t) (hr : 0 < r)
    (hx : 0 ≤ ρ + σ*t*s*L) :
    deficit μ p (ρ + σ*t*s*L) / s ≤ r ↔ t ≤ r * (sideRatio μ p ρ σ (r*s) / L) := by
  have he : ρ + σ*t*s*L = ρ + σ*(t*(s*L)) := by ring
  rw [he] at hx
  have hc : r * (sideRatio μ p ρ σ (r*s) / L) = sideLength μ p ρ σ (r*s) / (s*L) := by
    unfold sideRatio
    field_simp
  rw [he, div_le_iff₀ hs, hc, le_div_iff₀ (mul_pos hs hL)]
  exact deficit_le_iff_le_sideLength hμ hp hρ hσ (mul_pos hr hs).le
    (mul_nonneg ht (mul_pos hs hL).le) hx

variable {p ρ s L t : ℕ → ℝ} {a b : ℝ}
  (hμ : ConditionB μ) (hp : ∀ n, (∫ x, x ∂μ) < p n) (hρ : ∀ n, ρ n ∈ contacts μ (p n))
  (hσ : |σ| = 1) (hs : ∀ n, 0 < s n) (hL : ∀ n, 0 < L n)
  (hratio : ∀ r : ℝ, 0 < r → Tendsto
    (fun n => sideRatio μ (p n) (ρ n) σ (r * s n) / L n) atTop (𝓝 a))
  (ht : Tendsto t atTop (𝓝 b)) (hb : 0 < b)
  (hx : ∀ᶠ n in atTop, 0 ≤ ρ n + σ * t n * s n * L n)

include hμ hp hρ hσ hs hL hratio ht hb hx

/-- Eventually strictly above every positive test level below the inverse. -/
theorem eventually_lt_scaled_deficit {r : ℝ} (hr : 0 < r) (h : r*a < b) :
    ∀ᶠ n in atTop, r < deficit μ (p n) (ρ n + σ * t n * s n * L n) / s n := by
  filter_upwards [hx, ht.eventually (lt_mem_nhds hb),
    ((hratio r hr).const_mul r).eventually_lt ht h] with n hn htn hc
  exact lt_of_not_ge fun he => hc.not_ge ((scaled_deficit_le_iff hμ (hp n) (hρ n) hσ
    (hs n) (hL n) htn.le hr hn).mp he)

/-- Eventually below every positive test level strictly above the inverse. -/
theorem eventually_scaled_deficit_le {r : ℝ} (hr : 0 < r) (h : b < r*a) :
    ∀ᶠ n in atTop, deficit μ (p n) (ρ n + σ * t n * s n * L n) / s n ≤ r := by
  filter_upwards [hx, ht.eventually (lt_mem_nhds hb),
    ht.eventually_lt ((hratio r hr).const_mul r) h] with n hn htn hc
  exact (scaled_deficit_le_iff hμ (hp n) (hρ n) hσ (hs n) (hL n)
    htn.le hr hn).mpr hc.le

/-- Equation (5.6) for a side of positive limiting length. -/
theorem side_inverse (ha : 0 < a) :
    Tendsto (fun n => deficit μ (p n) (ρ n + σ * t n * s n * L n) / s n)
      atTop (𝓝 (b / a)) := by
  have hba := div_pos hb ha
  refine tendsto_order.mpr ⟨fun x hx' => ?_, fun y hy => ?_⟩
  · obtain ⟨r, hr, hr'⟩ := exists_between (max_lt hx' hba)
    have h := eventually_lt_scaled_deficit hμ hp hρ hσ hs hL hratio ht hb hx
      ((le_max_right x 0).trans_lt hr) ((lt_div_iff₀ ha).mp hr')
    exact h.mono fun _ hn => ((le_max_left _ _).trans_lt hr).trans hn
  · obtain ⟨r, hr, hr'⟩ := exists_between hy
    have h := eventually_scaled_deficit_le hμ hp hρ hσ hs hL hratio ht hb hx
      (hba.trans hr) ((div_lt_iff₀ ha).mp hr)
    exact h.mono fun _ hn => hn.trans_lt hr'

/-- Equation (5.6) for a side of vanishing limiting length. -/
theorem side_inverse_atTop (ha : a = 0) :
    Tendsto (fun n => deficit μ (p n) (ρ n + σ * t n * s n * L n) / s n) atTop atTop := by
  refine tendsto_atTop.2 fun x => ?_
  have h := eventually_lt_scaled_deficit hμ hp hρ hσ hs hL hratio ht hb hx
    (lt_of_lt_of_le zero_lt_one (le_max_right x 1)) (by rw [ha, mul_zero]; exact hb)
  exact h.mono fun _ hn => (le_max_left _ _).trans hn.le

end LPP.Growth
