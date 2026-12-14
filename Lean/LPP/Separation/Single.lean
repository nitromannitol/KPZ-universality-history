module

public import LPP.Separation.Translate
public import LPP.Separation.Score
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Small probability of a short pair of nearly optimal paths, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Separation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation CloseLists ShortSegments
open scoped Classical


open Approximation

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B D γ : ℝ}

theorem short_small (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) (hg : 0 < γ) :
    ∃ (ε δ : ℝ) (H₀ : ℤ), ε ∈ Ioc (0:ℝ) 1 ∧ δ ∈ Ioc (0:ℝ) 1 ∧ 0 < H₀ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
    ∀ (s : ℤ) (c : ℝ),
      ((iid μ).prod (iid μ)).real (shortHit s H (Shape.slope μ p) (price μ p)
        (costScale μ p hH) (fraction (ρ μ p)) c (width μ p hH) D ε δ) ≤ γ := by
  obtain ⟨θ,_,h⟩ := endpoint_control hμ hp₀ hI hα hB
  obtain ⟨X,_,hx⟩ := h hD (half_pos hg)
  obtain ⟨ε,δ,H₀,he,hd,hH₀,h₁⟩ := lemma_7_7 hμ hp₀ hI hα hB
    (hD.trans (le_max_left D (X+1))) (half_pos hg)
  refine ⟨ε,δ,H₀,he,hd,hH₀,?_⟩
  intro p hp H hH ht hrec s c
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hH
  refine (short_translate ..).trans ((short_zero (X:=X) (θ:=θ) hD hA he.2).trans ?_)
  exact (add_le_add (h₁ p hp hH ht hrec _ le_rfl le_rfl)
    (hx p hp hH hrec _)).trans_eq (add_halves _)

end LPP.Separation
