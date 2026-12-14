module

public import LPP.Connection.Assembly
public import LPP.Connection.Density
import Mathlib.Tactic.Positivity

/-! # One connection, pp. 106–108 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced Shape Slab LowerTail Directional Contact BlockDensity LocalKernel RewardTubes RewardTrial


/-- Simultaneous flat and priced tests for two disjoint tubes,
with an exceptional set measurable outside the fresh environment. -/
theorem one_connection {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B Q : ℝ}
    (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hQ : 2 ≤ Q) :
    ∃ b r₀ : ℝ, 0 < b ∧ 0 < r₀ ∧
      ∀ ξ ∈ Ioc (0:ℝ) 1, ∃ (ν : ℝ) (H₀ : ℤ), 0 < ν ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ {s t : ℤ}, t-s = H → ∀ {L R : Side} {U : Set Site},
      L.Fits s t (fraction (ρ μ p)) (width μ p hH) Q ν →
      R.Fits s t (fraction (ρ μ p)) (width μ p hH) Q ν →
      Disjoint (L.sites s t) (R.sites s t) →
      L.sites s t ⊆ U → R.sites s t ⊆ U →
      ∀ {r : ℝ}, 0 < r → r ≤ r₀ → ∀ {G₀ G₁ : Set ArrayEnv},
      Reads (layers s (midpoint s t)) G₀ → Reads (layers (midpoint s t) t) G₁ →
      (iid μ).real G₀ᶜ ≤ r^4 → (iid μ).real G₁ᶜ ≤ r^4 →
      (∀ ω ∈ G₀ ∩ G₁, L.Escape s t (Shape.slope μ p) (price μ p) (costScale μ p hH) ω ∧
        R.Escape s t (Shape.slope μ p) (price μ p) (costScale μ p hH) ω) →
      ∃ V : Set ArrayEnv, Reads (layers s t \ U) V ∧ (iid μ).real Vᶜ ≤ 2*r^2 ∧
        ∀ ω ∈ V, Success μ s t (Shape.slope μ p) (price μ p) (costScale μ p hH)
          ξ b L R U (G₀ ∩ G₁) ω := by
  obtain ⟨b,r₀,hb,hr₀,h₁,hres⟩ := robust_test hμ hp₀ hI hα hB hQ
  refine ⟨(b/2)^2,r₀,by positivity,hr₀,?_⟩
  intro ξ hξ
  obtain ⟨ν,H₀,hν,hH₀,hmain⟩ := hres ξ hξ
  refine ⟨ν,H₀,hν,hH₀,?_⟩
  intro p hp H hH hT hrec s t hst L R U hL hR hd hl hu r hr hr' G₀ G₁ hg₀ hg₁ hf₀ hf₁ he
  obtain ⟨hm,hf⟩ := exterior_good (by omega) hr U hg₀ hg₁ hf₀ hf₁
  refine ⟨_,hm,hf,?_⟩
  intro φ hφ
  have hr₁ : r^4 ≤ r := by
    simpa only [pow_one] using pow_le_pow_of_le_one hr.le (hr'.trans h₁)
      (show 1 ≤ (4:ℕ) by decide)
  exact success_of_robust (hmain p hp hH hT hrec hst hL hr') (hmain p hp hH hT hrec hst hR hr')
    (costScale_pos hμ (hp₀.trans_le hp.1) hH) hξ hb hr hL.1 hL.2.1 hR.1 hR.2.1 hd hl hu
    hg₀ hg₁ (hf₀.trans hr₁) (hf₁.trans hr₁) he hφ

end LPP.Connection
