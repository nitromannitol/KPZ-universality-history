module

public import LPP.Support.QuantileSequence
public import LPP.Support.QuantileLaw
public import LPP.Support.TailProbability

/-!
# Upper support of weak limits of affine maxima, Lemma 5.1

We use the logarithmic heat comparison in place of the Brownian coupling
on pp. 64–65. Its one-dimensional form tensorizes with unchanged exponent.
Thus the proof needs no bound on the number of affine functions.
-/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter Topology

namespace LPP.Support
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {N : ℕ → ℕ} {ε : ℕ → ℝ}
  {ι : ℕ → Type*} [∀ n, Fintype (ι n)] [∀ n, Nonempty (ι n)]
  {P : ℕ → ProbabilityMeasure ℝ} {Q : ProbabilityMeasure ℝ}

theorem affine_transfer (hμ : ConditionB μ)
    (hε : ∀ n, 0 ≤ ε n) (h : Tendsto (fun n => ε n * Real.log (2+(N n:ℝ))) atTop (𝓝 0))
    (a : ∀ n, ι n → Fin (N n) → ℝ) (b : ∀ n, ι n → ℝ)
    (ha : ∀ n j i, a n j i ∈ Icc (0:ℝ) (ε n))
    (hP : ∀ n, (P n : Measure ℝ) =
      (Measure.pi (fun _ : Fin (N n) => μ)).map (affineMax (a n) (b n))) :
    UpperTransfer P := by
  obtain ⟨R,K,hR,hK,he,hbox,hY⟩ := quantileMax_sequence hμ hε h a b ha
  exact Interpolation.transfer (Y := fun n => quantileMax hμ gaussianLog (a n) (b n))
    (fun n => (hP n).trans (quantileMax_map hμ (a n) (b n)).symm)
    (fun n => continuous_gaussianMax hμ (a n) (b n)) hY hR hK he hbox

/-- Lemma 5.1, including variable input dimensions and variable, finite,
nonempty sets of affine functions. -/
theorem lemma_5_1 (hμ : ConditionB μ)
    (hε : ∀ n, 0 ≤ ε n) (h : Tendsto (fun n => ε n * Real.log (2+(N n:ℝ))) atTop (𝓝 0))
    (a : ∀ n, ι n → Fin (N n) → ℝ) (b : ∀ n, ι n → ℝ)
    (ha : ∀ n j i, a n j i ∈ Icc (0:ℝ) (ε n))
    (hP : ∀ n, (P n : Measure ℝ) =
      (Measure.pi (fun _ : Fin (N n) => μ)).map (affineMax (a n) (b n)))
    (hlim : Tendsto P atTop (𝓝 Q))
    (hQ : ¬ ∃ a : ℝ, ∀ᵐ x ∂(Q : Measure ℝ), x = a) :
    ¬ BddAbove (Q : Measure ℝ).support ∧ ∀ s : ℝ, 0 < (Q : Measure ℝ).real (Ioi s) := by
  have hu := affine_transfer hμ hε h a b ha hP
  exact ⟨hu.not_bddAbove hlim hQ,hu.upper_pos hlim hQ⟩

end LPP.Support
