module

public import LPP.Growth.LabelBasic
import Mathlib.Tactic.Ring

/-! # First-order asymptotics for a nearby supporting label, p. 69 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p ρ s L : ℕ → ℝ} {σ a : ℝ}
  (hμ : ConditionB μ) (hρ : ∀ n, ρ n ∈ contacts μ (p n)) (hσ : |σ| = 1)
  (hs : ∀ n, 0 < s n) (hsmall : Tendsto (fun n => s n * L n) atTop (𝓝 0))
  (hbound : ∃ c : ℝ, 0 < c ∧ ∀ᶠ n in atTop, c ≤ ρ n)
  (hlim : ∀ t : ℝ, 0 < t → Tendsto
    (fun n => deficit μ (p n) (ρ n + σ*t*s n*L n) / s n) atTop (𝓝 (t / a)))

include hμ hs hsmall hbound hlim

/-- The two secant slopes have the same limit. This also controls the
signed label difference without any rate of continuity of the derivative. -/
theorem shiftedLabel_scaled_tendsto :
    Tendsto (fun n => σ * (p n - shiftedLabel μ (ρ n) σ (s n) (L n)) * L n)
      atTop (𝓝 (1 / a)) := by
  obtain ⟨c,hc,hcρ⟩ := hbound
  have hx (t : ℝ) : ∀ᶠ n in atTop, 0 < ρ n + σ*t*s n*L n :=
    side_interior σ hc hcρ hsmall (tendsto_const_nhds (x := t))
  have hx₁ := hx 1
  simp only [mul_one] at hx₁
  have h₁ := hlim 1 one_pos
  simp only [mul_one] at h₁
  have hl := (h₁.sub (hlim (1/2) (by norm_num))).const_mul 2
  have hr := (hlim 2 (by norm_num)).sub h₁
  rw [show 2 * (1 / a - 1 / 2 / a) = 1 / a by ring] at hl
  rw [show 2 / a - 1 / a = 1 / a by ring] at hr
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hl hr ?_ ?_
  · filter_upwards [hx₁,hx (1/2),hx 2] with n hn h₁' h₂'
    exact (shiftedLabel_secants hμ (p n) (hs n) hn h₁'.le h₂'.le).1
  · filter_upwards [hx₁,hx (1/2),hx 2] with n hn h₁' h₂'
    exact (shiftedLabel_secants hμ (p n) (hs n) hn h₁'.le h₂'.le).2

include hρ hσ

theorem label_change :
    Tendsto (fun n => (p n - shiftedLabel μ (ρ n) σ (s n) (L n)) * L n)
      atTop (𝓝 (σ / a)) ∧
    Tendsto (fun n => deficit μ (shiftedLabel μ (ρ n) σ (s n) (L n)) (ρ n) / s n)
      atTop (𝓝 0) := by
  have ht := shiftedLabel_scaled_tendsto hμ hs hsmall hbound hlim
  constructor
  · have h := ht.const_mul σ
    have he : σ * σ = 1 := by rw [← sq, ← sq_abs, hσ, one_pow]
    simpa only [← mul_assoc, he, one_mul, ← mul_div_assoc, mul_one] using h
  · obtain ⟨c,hc,hcρ⟩ := hbound
    have hx := side_interior σ hc hcρ hsmall (tendsto_const_nhds (x := (1:ℝ)))
    have h := ht.sub (hlim 1 one_pos)
    simp only [mul_one, sub_self] at h hx
    refine h.congr' ?_
    filter_upwards [hx] with n hn
    exact (shiftedLabel_deficit hμ (hρ n) hn (hs n)).symm

end LPP.Growth
