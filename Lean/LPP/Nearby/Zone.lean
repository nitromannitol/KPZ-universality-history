module

public import LPP.Nearby.UpperMass
public import LPP.Nearby.LowerMass
public import LPP.Nearby.Record
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform record and mass estimates in a neighborhood of a label, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Nearby
open Directional Shape Contact LowerTail Slab Growth Frequency
open scoped Classical

structure Zone (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {H : ℤ} (hH : 0 < H)
    (α a b γ S D c C P : ℝ) : Prop where
  mem : p ∈ Icc a b
  left : a ≤ p - 10*γ*costPerWidth μ p hH
  upper : mass μ p (10*γ*costPerWidth μ p hH) ≤ C*((width μ p hH:ℝ)/H)
  nearby : ∀ z : ℝ, |z-p| ≤ 4*γ*costPerWidth μ p hH →
    z ∈ Icc a b ∧ a ≤ z-γ*costPerWidth μ p hH ∧ IsRecord μ z hH α D ∧
    costScale μ z hH ≤ S*costScale μ p hH ∧ costScale μ p hH ≤ S*costScale μ z hH ∧
    (width μ z hH:ℝ) ≤ S*width μ p hH ∧ (width μ p hH:ℝ) ≤ S*width μ z hH
  lower : ∀ z : ℝ, |z-p| ≤ 4*γ*costPerWidth μ p hH → ∀ u ∈ Ioc (0:ℝ) γ,
    c*u^P*((width μ p hH:ℝ)/H) ≤ mass μ z (u*costPerWidth μ p hH)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

theorem zone (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ a b γ S D c C P : ℝ, (∫ x, x ∂μ) < a ∧ a ≤ b ∧ 0 < γ ∧ 1 ≤ S ∧ 1 ≤ D ∧
      0 < c ∧ 0 < C ∧ 0 < P ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
        IsRecord μ p hH α B → Zone μ p hH α a b γ S D c C P := by
  let δ := (p₀-(∫ x, x ∂μ))/2
  have hδ := half_pos (sub_pos.mpr hp₀)
  have ha : (∫ x, x ∂μ) < p₀-δ := by unfold δ; linarith
  have hab : p₀-δ ≤ p₁+δ := by unfold δ; linarith
  obtain ⟨γ₀,S,D,hγ₀,hS,hD,hn⟩ := nearby_record hμ ha hab hα hB
  obtain ⟨γ,C,hγ,hγ',hγ₁,hC,hu⟩ := upper_mass hμ hp₀ hI hγ₀ hδ ha
  obtain ⟨c,P,hc,hP,hl⟩ := lower_mass_compare hμ ha hab hα hD hS
  refine ⟨_,_,γ,S,D,c,C,P,ha,hab,hγ,hS,hD,hc,hC,hP,?_⟩
  intro p hp H hH hr
  let Δ := costPerWidth μ p hH
  have hΔ : 0 < Δ := div_pos (costScale_pos hμ (hp₀.trans_le hp.1) hH)
    (Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl))
  obtain ⟨ht,hm⟩ := hu p hp hH
  change 10*γ*Δ ≤ δ at ht
  have hp' : p ∈ Icc (p₀-δ) (p₁+δ) :=
    ⟨by linarith [hp.1,mul_pos hγ hΔ],by linarith [hp.2,mul_pos hγ hΔ]⟩
  have hz (z : ℝ) (hz : |z-p| ≤ 4*γ*Δ) :
      z ∈ Icc (p₀-δ) (p₁+δ) ∧ p₀-δ ≤ z-γ*Δ ∧ |z-p| ≤ 4*γ₀*Δ := by
    obtain ⟨h₁,h₂⟩ := abs_le.mp hz
    have hx := mul_pos hγ hΔ
    exact ⟨⟨by linarith [hp.1],by linarith [hp.2]⟩,by linarith [hp.1],
      hz.trans (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left hγ' (by norm_num)) hΔ.le)⟩
  refine ⟨hp',by change _ ≤ p-10*γ*Δ; linarith only [hp.1,ht],hm,?_,?_⟩
  · intro z hzp
    obtain ⟨hz',hleft,hclose⟩ := hz z hzp
    obtain ⟨hr',h₁,h₂,h₃,h₄,_⟩ := hn p hp' z hz' hH hr hclose
    exact ⟨hz',hleft,hr',h₁,h₂,h₃,h₄⟩
  · intro z hzp u hU
    obtain ⟨hz',hleft,hclose⟩ := hz z hzp
    obtain ⟨hr',_,_,_,hw,hd⟩ := hn p hp' z hz' hH hr hclose
    exact hl z hz' hH hr' p hw ((div_le_iff₀ hΔ).mp hd) u ⟨hU.1,hU.2.trans hγ₁⟩
      ((ha.trans_le hleft).trans_le (sub_le_sub_left (mul_le_mul_of_nonneg_right hU.2 hΔ.le) z))

end LPP.Nearby
