module

public import LPP.Slab.RecordBasic

/-! # Growth above a large record at a multiple of its height, pp. 79–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Slab LowerTail

/-- The estimate obtained from the variance comparison at height T = qH. -/
def MultipleGrowth (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ α B : ℝ) : Prop :=
  ∃ (K : ℝ) (H₀ : ℤ), 0 < K ∧ 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
    H₀ ≤ H → IsRecord μ p hH α B → ∀ q : ℕ, 0 < q → ∀ hT : 0 < (q:ℤ)*H,
    (q:ℝ) * (width μ p hH:ℝ) * costScale μ p hH ^ 2 ≤
      K * (width μ p hT:ℝ) * costScale μ p hT ^ 2

end LPP.Record
