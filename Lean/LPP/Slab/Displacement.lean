module

public import LPP.Slab.Row
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Horizontal displacements of a prescribed length, p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open Stationary Directional Shape Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {n : ℕ} {p q A B K : ℝ} {x y h : ℤ}

theorem row_upper (p q : ℝ) (h : ℤ) (hxy : |x-y| ≤ (n:ℤ)) {T : ℝ}
    (hopp : ∀ σ : ℝ, |σ| = 1 → (ν:Measure State).real
      {s | ∃ k : ℕ, k ≤ n ∧ T < signedS p σ (y,h) k s} ≤ B) :
    (ν:Measure State).real {s | T < centered p q (x,h) (y,h) s} ≤ B := by
  obtain ⟨σ,k,hσ,hk,he⟩ : ∃ (σ : ℝ) (k : ℕ), |σ| = 1 ∧ k ≤ n ∧
      movingEnd σ (y,h) k = (x,h) := by
    obtain ⟨hl₁,hl₂⟩ := abs_le.mp hxy
    rcases le_total x y with hl|hl
    · exact ⟨1,(y-x).toNat,by norm_num,by omega,by simp [movingEnd]; omega⟩
    · exact ⟨-1,(x-y).toNat,by norm_num,by omega,by norm_num [movingEnd]; omega⟩
  refine le_trans (measureReal_mono ?_) (hopp σ hσ)
  intro s hs
  exact ⟨k,hk,by rw [signedS_eq p σ q,he]; exact hs⟩

variable {p₀ p₁ C : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) (hC : 0 < C)
include hμ hp₀ hI hC

theorem row_abs :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → MaxBound μ p ν C →
      ∀ n : ℕ, 0 < n → ∀ x y h : ℤ, |x-y| ≤ (n:ℤ) → ∀ z : ℝ, 1 ≤ z →
        (ν:Measure State).real {s | z * Λ μ p n < |centered p (price μ p) (x,h) (y,h) s|} ≤
          D * Real.exp (-c * z^χ) := by
  obtain ⟨D,c,χ,hD,hc,hχ,ht⟩ := signed_tail hμ hp₀ hI hC
  refine ⟨D+D,c,χ,by positivity,hc,hχ,?_⟩
  intro p hp ν hν hs hm n hn x y h hxy z hz
  have hb := ht p hp hν hs hm n hn
  have h₁ := row_upper p (price μ p) h hxy (fun σ hσ => hb σ hσ _ z hz)
  have h₂ := row_upper p (price μ p) h ((abs_sub_comm y x).le.trans hxy)
    (fun σ hσ => hb σ hσ _ z hz)
  rw [add_mul]
  refine le_trans (measureReal_mono ?_) ((measureReal_union_le _ _).trans (add_le_add h₁ h₂))
  intro s h'
  rw [mem_ofPred,lt_abs] at h'
  rw [mem_union,mem_ofPred,mem_ofPred,centered_swap _ _ _ (x,h) (y,h)]
  exact h'

end LPP.Slab
