module

public import LPP.Nearby.Measure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Velocity differences from interval masses, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Directional Shape Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p γ Δ c C R P B x y u σ : ℝ}

/-- The exact denominator of a difference of simplex coordinates
bounds its distortion over a bounded interval of contacts. -/
theorem fraction_difference (hy : 0 ≤ y) (h : y ≤ x) (hx : x ≤ B) :
    (x-y)/(B+1)^2 ≤ fraction x - fraction y ∧ fraction x - fraction y ≤ x-y := by
  have hx' := hy.trans h
  have hb := hx'.trans hx
  have he : fraction x - fraction y = (x-y)/((x+1)*(y+1)) := by
    unfold fraction
    field_simp
    ring
  rw [he]
  constructor
  · refine div_le_div_of_nonneg_left (sub_nonneg.mpr h) (by positivity) ?_
    rw [sq]
    exact mul_le_mul (add_le_add hx le_rfl) (add_le_add (h.trans hx) le_rfl)
      (by positivity) (by positivity)
  · exact div_le_self (sub_nonneg.mpr h) (one_le_mul_of_one_le_of_one_le
      (le_add_of_nonneg_left hx') (le_add_of_nonneg_left hy))

/-- The interval centered halfway between x and y contains a test ball
of radius uΔ, and both endpoints lie in the outer ball about p. -/
theorem ordered_velocity (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hb : ∀ x, p₀ ≤ x → ρ μ x ≤ B) (hγ : 0 < γ) (hΔ : 0 < Δ)
    (hp : p₀ ≤ p-10*γ*Δ) (hup : mass μ p (10*γ*Δ) ≤ C*R)
    (hlow : ∀ z : ℝ, |z-p| ≤ 4*γ*Δ → ∀ u ∈ Ioc (0:ℝ) γ, c*u^P*R ≤ mass μ z (u*Δ))
    (hx : |x-p| ≤ 4*γ*Δ) (hy : |y-p| ≤ 4*γ*Δ)
    (hu : u ∈ Ioc (0:ℝ) γ) (hgap : 2*u*Δ ≤ y-x) :
    c*u^P*R/(B+1)^2 ≤ fraction (ρ μ x) - fraction (ρ μ y) ∧
      fraction (ρ μ x) - fraction (ρ μ y) ≤ C*R := by
  let z := (x+y)/2
  have hc := mul_pos hγ hΔ
  have hu' := mul_pos hu.1 hΔ
  obtain ⟨h₁,h₂⟩ := abs_le.mp hx
  obtain ⟨h₃,h₄⟩ := abs_le.mp hy
  have hz : |z-p| ≤ 4*γ*Δ := by unfold z; rw [abs_le]; constructor <;> linarith
  have h₅ : p-10*γ*Δ ≤ x := by linarith only [h₁,hc]
  have h₆ : x ≤ z-u*Δ := by unfold z; linarith only [hgap]
  have h₇ : z+u*Δ ≤ y := by unfold z; linarith only [hgap]
  have h₈ : y ≤ p+10*γ*Δ := by linarith only [h₄,hc]
  have hxy : x ≤ y := by linarith only [hgap,hu']
  have hmean := hp₀.trans_le hp
  have hmx := hmean.trans_le h₅
  have hmy := hmx.trans_le hxy
  have hm := hmx.trans_le h₆
  have hn := hm.trans_le (show z-u*Δ ≤ z+u*Δ by linarith only [hu'])
  have ha := (strictAntiOn_ρ hμ).antitoneOn
  have hl := hlow z hz u hu
  rw [mass_eq hμ hu'.le hm] at hl
  rw [mass_eq hμ (by positivity) hmean] at hup
  obtain ⟨hl',hu''⟩ := fraction_difference (ρ_pos hμ hmy).le (ha hmx hmy hxy)
    (hb x (hp.trans h₅))
  exact ⟨le_trans (div_le_div_of_nonneg_right
    (hl.trans (sub_le_sub (ha hmx hm h₆) (ha hn hmy h₇))) (sq_nonneg _)) hl',
    hu''.trans ((sub_le_sub (ha hmean hmx h₅)
      (ha hmy (hmy.trans_le h₈) h₈)).trans hup)⟩

theorem signed_velocity (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hb : ∀ x, p₀ ≤ x → ρ μ x ≤ B) (hγ : 0 < γ) (hΔ : 0 < Δ)
    (hp : p₀ ≤ p-10*γ*Δ) (hup : mass μ p (10*γ*Δ) ≤ C*R)
    (hlow : ∀ z : ℝ, |z-p| ≤ 4*γ*Δ → ∀ u ∈ Ioc (0:ℝ) γ, c*u^P*R ≤ mass μ z (u*Δ))
    (hσ : |σ| = 1) (hx : |x-p| ≤ 4*γ*Δ) (hy : |y-p| ≤ 4*γ*Δ)
    (hu : u ∈ Ioc (0:ℝ) γ) (hgap : 2*u*Δ ≤ σ*(y-x)) :
    c*u^P*R/(B+1)^2 ≤ σ * (fraction (ρ μ x) - fraction (ρ μ y)) ∧
      σ * (fraction (ρ μ x) - fraction (ρ μ y)) ≤ C*R := by
  rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl | rfl
  · rw [one_mul] at hgap ⊢
    exact ordered_velocity hμ hp₀ hb hγ hΔ hp hup hlow hx hy hu hgap
  rw [neg_one_mul,neg_sub] at hgap ⊢
  exact ordered_velocity hμ hp₀ hb hγ hΔ hp hup hlow hy hx hu hgap

end LPP.Nearby
