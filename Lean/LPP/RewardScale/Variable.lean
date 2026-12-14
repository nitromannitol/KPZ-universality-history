module

public import LPP.RewardScale.Change

/-! # The random bound (8.3) with a penalty-independent multiplier -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardScale
open Layer LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B α' B' : ℝ}

/-- We allow distinct record parameters at the two heights.  One full-measure
event works for all penalties, all segments and either choice of endpoint. -/
theorem changed_variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hα' : α' ∈ Ioo (0:ℝ) 1) (hB' : 1 ≤ B') :
    ∃ C d D c : ℝ, 1 ≤ C ∧ 0 < d ∧ 0 < D ∧ 0 < c ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ {s : ℤ} (hs : 0 < s), s ≤ T → IsRecord μ p hs α' B' →
      ∀ (s₀ : ℤ) (c₀ : ℝ), ∃ X : (Site → ℝ) → ℝ,
        Measurable X ∧ (∀ ω, 1 ≤ X ω) ∧
        (∀ᵐ ω ∂iid μ, ∀ γ ∈ Ioc (0:ℝ) 1, Changed μ p hT hs s₀ c₀ C d (X ω) γ ω) ∧
        ∀ z : ℝ, 0 ≤ z → (iid μ).real {ω | z < X ω} ≤ D*Real.exp (-c*z) := by
  obtain ⟨_,_,C,hη,_,hC,hscale⟩ := scale_bounds hμ hp₀ hI hα hB
  obtain ⟨_,d,D,c,hθ,hd,hD,hc,h⟩ := upper_variable hμ hp₀ hI hα' hB'
  refine ⟨2+C^2,d,D,c,one_le_two.trans (le_add_of_nonneg_right (sq_nonneg C)),hd,hD,hc,?_⟩
  intro p hp T hT hr s hs hst hr' s₀ c₀
  obtain ⟨X,hX,hX₁,hu,ht⟩ := h p hp hs hr' s₀ c₀
  refine ⟨X,hX,hX₁,?_,ht⟩
  filter_upwards [hu] with ω hω
  intro _ hγ
  exact change_height hμ (hp₀.trans_le hp.1) hη.1 hC hst (hscale p hp hT hr hs hst)
    hω hθ hd (hX₁ ω) hγ

end LPP.RewardScale
