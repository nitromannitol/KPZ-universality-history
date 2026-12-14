module

public import LPP.Slab.Signed
public import LPP.Slab.Maximal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
public import LPP.Directional.Proposition

/-! # Lemma 6.2, the stationary maximal inequality, p. 73 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open Stationary Directional Shape Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) (hC : 0 < C)
include hμ hp₀ hI hC

theorem lemma_6_2 :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → MaxBound μ p ν C →
      ∀ n : ℕ, 0 < n → ∀ z : ℝ, 0 ≤ z →
        (ν:Measure State).real {s | z < |rowMaximum p n (Λ μ p n) s|} ≤
          D * Real.exp (-c * (z^χ)) := by
  obtain ⟨D,c,χ,hD,hc,hχ,h⟩ := signed_tail hμ hp₀ hI hC
  obtain ⟨c',D',hc',hD',ht⟩ := rowMaximum_tail hD hc hχ
  refine ⟨D',c',χ,hD',hc',hχ,?_⟩
  intro p hp ν hν hs hmax n hn
  exact ht (Λ_pos hμ (hp₀.trans_le hp.1) _) (h p hp hν hs hmax n hn)

omit hC in
theorem row_family :
    ∃ C D c χ : ℝ, 0 < C ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∃ ν : ProbabilityMeasure State, RecoveringLaw (iidLaw μ) ν ∧
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) ∧ MaxBound μ p ν C ∧
      ∀ n : ℕ, 0 < n → ∀ z : ℝ, 0 ≤ z →
        (ν:Measure State).real {s | z < |rowMaximum p n (Λ μ p n) s|} ≤
          D * Real.exp (-c * (z^χ)) := by
  obtain ⟨M,hM,h⟩ := directional_field hμ hp₀ hI
  obtain ⟨D,c,χ,hD,hc,hχ,ht⟩ := lemma_6_2 hμ hp₀ hI hM
  refine ⟨M,D,c,χ,hM,hD,hc,hχ,?_⟩
  intro p hp
  obtain ⟨ν,_,hν,_,_,_,hs,_,_,hm⟩ := h p hp
  exact ⟨ν,hν,hs,hm,ht p hp hν hs hm⟩

end LPP.Slab
