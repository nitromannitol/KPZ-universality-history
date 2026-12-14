module

public import LPP.Connection.Exposure

/-! # Conditional assembly of two disjoint connections -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced Shape Slab LowerTail Directional Contact BlockDensity LocalKernel RewardTubes RewardTrial


/-- The right-hand event may depend arbitrarily on the first reference sample.
Only the resulting target event needs to be measurable. -/
theorem joint {μ : Measure ℝ} [IsProbabilityMeasure μ] {A Z G₀ G₁ : Set ArrayEnv}
    {L R : Side} {U : Set Site} {s t : ℤ} {φ : ArrayEnv} {r m n : ℝ}
    (hr : 0 < r) (hn : 0 ≤ n) (hd : Disjoint (L.sites s t) (R.sites s t))
    (hl : L.sites s t ⊆ U) (hu : R.sites s t ⊆ U)
    (h₀ : Reads (layers s (midpoint s t)) G₀) (h₁ : Reads (layers (midpoint s t) t) G₁)
    (hφ : φ ∈ exterior μ U r G₀ G₁)
    (hZ : MeasurableSet Z)
    (hA : Forces μ s t r m L (G₀ ∩ G₁) A)
    (hafter : ∀ ω ∈ A, ∃ B : Set ArrayEnv, Forces μ s t r n R (G₀ ∩ G₁) B ∧
      ∀ ζ ∈ G₀ ∩ G₁, EqOn ζ ω (L.sites s t) → ζ ∈ A → ζ ∈ B → ζ ∈ Z) :
    m*n ≤ (iid μ).real (test U φ Z) := by
  let V := R.sites s t
  have he₀ := reads_test U φ h₀
  have he₁ := reads_test U φ h₁
  obtain ⟨S,hS,hm,hg⟩ := hA ((reads_tolerable μ V r he₀).mono sdiff_subset)
    ((reads_tolerable μ V r he₁).mono sdiff_subset)
    (exterior_failure hr V he₀ hφ.1) (exterior_failure hr V he₁ hφ.2)
  refine (mul_le_mul_of_nonneg_right hm hn).trans (splice_lower V hS (measurable_test U φ hZ) hn ?_)
  intro ω hω
  obtain ⟨h₀',h₁',hG,hη⟩ := hg ω hω
  obtain ⟨B,hB,hs⟩ := hafter ω (hη ω hG (fun _ _ => rfl))
  obtain ⟨T,_,hn',hgood⟩ := hB (reads_test V ω he₀) (reads_test V ω he₁) h₀' h₁'
  refine hn'.trans (measureReal_mono ?_ (measure_ne_top _ _))
  intro η h
  obtain ⟨ht₀,ht₁,_,hζ⟩ := hgood η h
  let ζ := splice U (φ,splice V (ω,η))
  have hz : ζ ∈ G₀ ∩ G₁ := ⟨ht₀,ht₁⟩
  have hl' : EqOn ζ ω (L.sites s t) := by
    intro a ha
    have hv : a ∉ V := Set.disjoint_left.mp hd ha
    simp only [ζ,splice,hl ha,hv,ite_true,ite_false]
  have hr' : EqOn ζ η V := by
    intro a ha
    simp only [ζ,splice,hu ha,ha,ite_true]
  exact hs ζ hz hl' (hη ζ hz hl') (hζ ζ hz hr')

end LPP.Connection
