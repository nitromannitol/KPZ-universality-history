module

public import LPP.Variation.Fixed
public import LPP.Variation.Selection
public import LPP.Contact.Basic
public import LPP.LowerTail.ScalesWidth

/-! # Variation of the recorded positions of high paths, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Variation
open Layer Shape LowerTail Directional Contact

/-- Uniformly over the initial moving window, all high paths use a
deterministic collection of at most exponentially many index lists and have
total index variation O(M), except on an event of probability at most e⁻ᴹ. -/
theorem variation_bound {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ B K : ℝ}
    (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁) (hB : 1 ≤ B) (_hK : 1 ≤ K) :
    ∃ D C : ℝ, 1 ≤ D ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
    ∀ (T : ℤ) (M : ℕ), 0 < M → (M:ℤ)*H ≤ T → T ≤ (M:ℤ)*H+H →
    ∀ (A W c : ℝ), 0 < A → 0 < W →
    A / costScale μ p hH ≤ K*M → W / width μ p hH ≤ K*M →
    ∃ S : Finset (Fin (M+1) → ℤ), (S.card:ℝ) ≤ Real.exp (C*M) ∧
      (∀ k ∈ S, Record.variation k ≤ D*M) ∧
      (iid μ).real (offList T H M (Shape.slope μ p) (price μ p) A
        (fraction (ρ μ p)) c W (width μ p hH) B S) ≤ Real.exp (-(M:ℝ)) := by
  obtain ⟨e,C,he,hC,ht⟩ := Layer.layer_tail hμ hp₀ hI
  let a := e/2*e
  let L := e/2*B*K + 2*C + 2*a + a*(K*B+1)
  obtain ⟨D,G,hD,hG,h⟩ := select_lists (show 0 < a from mul_pos (half_pos he) he) L
  refine ⟨D,G,hD,hG,?_⟩
  intro p hp H hH T M hM h₁ h₂ A W c _ hW hA hu
  have hp' := hp₀.trans_le hp.1
  have hw : 0 < width μ p hH := widthAt_pos hμ hp' le_rfl
  have hF := costScale_pos hμ hp' hH
  obtain ⟨S,hcard,hvar,hprob⟩ := h M hM
  refine ⟨S,hcard,hvar,?_⟩
  let E := fixed T H M (Shape.slope μ p) (price μ p) A (fraction (ρ μ p)) c W (width μ p hH) B
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (hprob (iid μ) E
    (fun k => fixed_bound he hC hB hH hw hF hM h₁ h₂ hW hA hu (ht p hp hH) c k))
  rintro ω ⟨x,z,π,hx,hz,hy,hscore,hk⟩
  exact Set.mem_iUnion.mpr ⟨_,⟨x,z,π,hx,hz,hy,hscore,rfl⟩,hk⟩

end LPP.Variation
