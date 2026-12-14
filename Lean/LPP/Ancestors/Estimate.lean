module

public import LPP.Ancestors.Tail
public import LPP.HighPaths.Tail

/-! # Uniform count and moment bounds for the ancestors, Lemma 7.4(iii) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail HighPaths Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B C R : ℝ}

/-- Part (iii), also valid in translated windows and for any subset of
the output stations. -/
theorem count_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R) :
    ∃ L a b : ℝ, 0 < L ∧ 0 < a ∧ 0 < b ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → ∀ (r : ℤ) (c : ℝ)
      {I : Finset ℤ}, (∀ i ∈ I, |x (fraction (ρ μ p)) c (width μ p hT) (site i (r+T))| ≤ R) →
      ∀ k : ℕ, 1 ≤ k →
        (ν : Measure State).real {s | k ≤ count I r T s} ≤ L*Real.exp (-a*(k:ℝ)^b) :=
  count_tail_of_many hμ hp₀ hI hC hα hB hR (many_tail hμ hp₀ hI hα hB)

theorem count_mean (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R) :
    ∃ K : ℝ, 0 < K ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → ∀ (r : ℤ) (c : ℝ)
      {I : Finset ℤ}, (∀ i ∈ I, |x (fraction (ρ μ p)) c (width μ p hT) (site i (r+T))| ≤ R) →
      Integrable (fun s => (count I r T s:ℝ)) (ν : Measure State) ∧
        (∫ s, (count I r T s:ℝ) ∂(ν : Measure State)) ≤ K :=
  count_mean_of_many hμ hp₀ hI hC hα hB hR (many_tail hμ hp₀ hI hα hB)

end LPP.Ancestors
