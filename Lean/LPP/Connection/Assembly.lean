module

public import LPP.Connection.Success
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Combining an initial flat window with a priced prescription -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced Shape Slab LowerTail Directional Contact BlockDensity LocalKernel RewardTubes RewardTrial


theorem success_of_robust {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {s t : ℤ} {L R : Side} {U : Set Site} {G₀ G₁ : Set ArrayEnv}
    {d q F ξ b r : ℝ} {φ : ArrayEnv}
    (hL : Robust μ L s t d q F ξ b r) (hR : Robust μ R s t d q F ξ b r)
    (hF : 0 < F) (hξ : ξ ∈ Ioc (0:ℝ) 1) (hb : 0 < b) (hr : 0 < r)
    (hi : L.input.Nonempty) (hj : L.output.Nonempty)
    (hi' : R.input.Nonempty) (hj' : R.output.Nonempty)
    (hd : Disjoint (L.sites s t) (R.sites s t))
    (hl : L.sites s t ⊆ U) (hu : R.sites s t ⊆ U)
    (h₀ : Reads (layers s (midpoint s t)) G₀) (h₁ : Reads (layers (midpoint s t) t) G₁)
    (hf₀ : (iid μ).real G₀ᶜ ≤ r) (hf₁ : (iid μ).real G₁ᶜ ≤ r)
    (hs : ∀ ω ∈ G₀ ∩ G₁, L.Escape s t d q F ω ∧ R.Escape s t d q F ω)
    (hφ : φ ∈ exterior μ U r G₀ G₁) :
    Success μ s t d q F ξ ((b/2)^2) L R U (G₀ ∩ G₁) φ := by
  intro y hy
  have hA : Forces μ s t r (b/2*ξ) L (G₀ ∩ G₁)
      {ω | L.Agree s t d q ω ∧ L.Flat s t d q F ξ y ω} := by
    intro _ _ h₀' h₁' hf₀' hf₁'
    exact hL.constant hF hξ hb h₀ h₁ hf₀ hf₁ (fun ω hω => (hs ω hω).1) hi hj hy h₀' h₁' hf₀' hf₁'
  constructor
  · intro z hz
    have hB : Forces μ s t r (b/2*ξ) R (G₀ ∩ G₁)
        {ω | R.Agree s t d q ω ∧ R.Flat s t d q F ξ z ω} := by
      intro _ _ h₀' h₁' hf₀' hf₁'
      exact hR.constant hF hξ hb h₀ h₁ hf₀ hf₁ (fun ω hω => (hs ω hω).2) hi' hj' hz h₀' h₁' hf₀' hf₁'
    rw [show (b/2)^2*ξ^2 = (b/2*ξ)*(b/2*ξ) by ring]
    refine joint hr (mul_nonneg (half_pos hb).le hξ.1.le) hd hl hu h₀ h₁ hφ ?_ hA ?_
    · exact (h₀.1.inter h₁.1).inter ((L.measurableSet_agree ..).inter
        ((R.measurableSet_agree ..).inter ((L.measurableSet_flat ..).inter
          (R.measurableSet_flat ..))))
    intro ω _
    exact ⟨_,hB,fun ζ hζ _ ha hb => ⟨hζ,ha.1,hb.1,ha.2,hb.2⟩⟩
  intro ℓ hℓ Z hZ hh
  rw [show (b/2)^2*ξ*(ℓ/F) = (b/2*ξ)*(b/2*(ℓ/F)) by ring]
  refine joint hr (by positivity) hd hl hu h₀ h₁ hφ hZ hA ?_
  intro ω hω
  obtain ⟨X,E,hX,he,hE,hvol,huse⟩ := hh ω (hω.1.restricted hω.2)
  refine ⟨{η | R.Agree s t d q η ∧ R.PricedHit s t d q F ξ X E η},?_,?_⟩
  · apply hR.force hF hξ h₀ h₁ hf₀ hf₁ (fun ω hω => (hs ω hω).2) hX he hE (hℓ.trans_le hvol)
    · exact mul_le_mul (half_le_self hb.le) (div_le_div_of_nonneg_right hvol hF.le)
        (by positivity) hb.le
    exact fun η ha hp _ => ⟨ha,hp⟩
  intro ζ hζ heq ha hb'
  exact huse ζ (fun _ h => heq h) hζ ha.1 hb'.1 ha.2 hb'.2

end LPP.Connection
