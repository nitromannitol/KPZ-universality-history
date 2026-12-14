module

public import LPP.Layer.StationaryWindow
public import LPP.Layer.Mesh
public import LPP.Directional.Proposition
public import LPP.Slab.LocalizationUnion

/-! # Both tests on a single comparison field, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape Stationary Directional Slab LowerTail Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Use the same directional field for the paths leaving the window
and the increments across the window. The law comes from Proposition 4.1. -/
theorem stationary_mesh (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ K D c χ : ℝ, 0 < θ ∧ 0 < K ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ p' ∈ Icc p₀ p₁, ∃ ν : ProbabilityMeasure State,
      RecoveringLaw (iidLaw μ) ν ∧
      ∀ {T U : ℤ} (hT : 0 < T) (hU : 0 < U) {L : ℝ},
      ComparableScales μ p p' hT hU L → IsRecord μ p' hU α B →
      ∀ {R σ : ℝ}, 2 ≤ R → |σ| = 1 →
        100*R*max (width μ p hT:ℝ)
          (width μ p' (mul_pos (show (0:ℤ)<4 by decide) hT):ℝ) ≤
          σ*(fraction (ρ μ p') - fraction (ρ μ p))*T/R →
      ∀ (s₀ : ℤ) (c₀ : ℝ),
        let v := fraction (ρ μ p)
        let W := (width μ p hT:ℝ)
        let A := costScale μ p hT
        (ν : Measure State).real {s | ¬ Beyond s v c₀ W R s₀ T σ ∨
          ∃ a, inWindow v c₀ W R s₀ T a ∧ ∃ z, inWindow v c₀ W R s₀ T z ∧
            (K*L^5*R^(2+θ))*R*(delta v c₀ W T a z)^θ <
              |Z μ p' A z s - Z μ p' A a s|} ≤ D * Real.exp (-c*R^χ) := by
  obtain ⟨C,hC,h⟩ := directional_field hμ hp₀ hI
  obtain ⟨θ,K,D,c,χ,hθ,hK,hD,hc,hχ,hw⟩ := stationary_window hμ hp₀ hI hC hα hB
  obtain ⟨F,b,ξ,hF,hb,hξ,hm'⟩ := mesh hμ hp₀ hI hC
  refine ⟨θ,K,F+D,min b c,min ξ χ,hθ,hK,add_pos hF hD,lt_min hb hc,lt_min hξ hχ,?_⟩
  intro p hp p' hp'
  obtain ⟨ν,_,hν,_,_,_,hd,_,_,hmax⟩ := h p' hp'
  refine ⟨ν,hν,?_⟩
  intro T U hT hU L hL hr R σ hR hσ hg s₀ c₀ v W A
  have hR' : 1 ≤ R := le_trans (by norm_num) hR
  have hW : 1 ≤ W := by
    unfold W
    exact_mod_cast widthAt_pos hμ (hp₀.trans_le hp.1) (hm := hT) le_rfl
  have h₁ := hm' p' hp' hν hd hmax hT hR hW hσ hg s₀ c₀
  have h₂ := hw p hp p' hp' hν hd hmax hT hU hL hr c₀ s₀ hR' R hR'
  let E := {s | ¬ Beyond s v c₀ W R s₀ T σ}
  let F' := {s | ∃ a, inWindow v c₀ W R s₀ T a ∧ ∃ z, inWindow v c₀ W R s₀ T z ∧
    (K*L^5*R^(2+θ))*R*(delta v c₀ W T a z)^θ < |Z μ p' A z s - Z μ p' A a s|}
  have hbc := (lt_min hb hc).le
  rw [add_mul F]
  refine (measureReal_union_le E F').trans (add_le_add (h₁.trans ?_) (h₂.trans ?_))
  · exact mul_le_mul_of_nonneg_left
      (exp_power_mono hbc (min_le_left ..) (min_le_left ..) hR') hF.le
  · exact mul_le_mul_of_nonneg_left
      (exp_power_mono hbc (min_le_right ..) (min_le_right ..) hR') hD.le

end LPP.Layer
