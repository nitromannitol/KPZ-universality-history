module

public import LPP.SeparationPosition.Pair
import Mathlib.Tactic.Linarith

/-! # Probability of a coarse diameter failure for a prescribed pair -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.SeparationPosition
open Layer Shape Stationary Directional Slab LowerTail Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

theorem pair_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) :
    ∃ K P D c χ : ℝ, 0 < K ∧ 0 < P ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
        RecoveringLaw (iidLaw μ) ν →
        (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
        ∀ {T : ℤ} (hT : 0 < T), ∀ a b : Site, layer b - layer a = T →
        ∀ t : ℝ, 1 ≤ t →
          (ν : Measure State).real {s | ∃ π : Path a b, Close p (price μ p) t π s ∧
            K*t^P < diam (fraction (ρ μ p)) (width μ p hT) π} ≤ D*Real.exp (-c*t^χ) := by
  obtain ⟨c,D,hc,hD,h⟩ := Layer.layer_tail hμ hp₀ hI
  obtain ⟨E,d,χ,hE,hd,hχ,h'⟩ := stationary_increments hμ hp₀ hI hC
  obtain ⟨B,β,hB,hβ,hscale⟩ := pair_scales hμ hp₀ hI
  obtain ⟨a₀,_,ha₀,_,hcost⟩ := scale_bounds hμ hp₀ hI
  obtain ⟨K,P,hK,hP,hk⟩ := diameter_control ha₀ hc hB hβ
  have hc' := lt_min hc hd
  refine ⟨K,P,D+E,min c d,min 1 χ,hK,hP,by positivity,hc',lt_min zero_lt_one hχ,?_⟩
  intro p hp ν hν hs hmax T hT a b hab t ht
  let v := fraction (ρ μ p)
  let W := width μ p hT
  let A := costScale μ p hT
  let q := price μ p
  let V := B*(1+residual v W a b)^β*A
  have hA : a₀ ≤ A := (hcost p hp hT hT le_rfl).1
  have hV : 0 ≤ V := by
    have hr : 0 ≤ residual v W a b := abs_nonneg _
    have hA' := ha₀.trans_le hA
    unfold V
    positivity
  have hal : layer a ≤ layer b := by omega
  have h₁ := hscale p hp hT a b hab
  have h₂ := h' p hp hν hs hmax hal hV h₁.1 h₁.2 t ht
  let z := (b.1:ℝ)-v*layer b
  let E₁ := layerAlarm (layer a) T v z W (p-q) q A c t
  let g := (halfTurn 0) ∘ weights
  have hg : MeasurePreserving g (ν : Measure State) (iid μ) :=
    (iid_halfTurn μ 0).comp (hν.weights_preserving rfl)
  have hm : MeasurableSet E₁ := measurableSet_layerAlarm ..
  have he₁ : (ν : Measure State).real (g ⁻¹' E₁) ≤ D*Real.exp (-c*t) := by
    rw [hg.measureReal_preimage hm.nullMeasurableSet]
    exact h p hp hT (layer a) z t (zero_le_one.trans ht)
  have hz : |x v z W b| ≤ 1 := by simp [x,z]
  have hz' := exp_power_mono hc'.le (min_le_left ..) (min_le_left (1:ℝ) χ) ht
  rw [Real.rpow_one] at hz'
  rw [add_mul]
  apply le_trans _ (add_le_add
    (he₁.trans (mul_le_mul_of_nonneg_left hz' hD.le))
    (h₂.trans (mul_le_mul_of_nonneg_left
      (exp_power_mono hc'.le (min_le_right ..) (min_le_right (1:ℝ) χ) ht) hE.le)))
  apply le_trans _ (measureReal_union_le _ _)
  refine measureReal_mono ?_
  rintro s ⟨π,hπ,hbad⟩
  by_contra hx
  obtain ⟨h₃,h₄⟩ := not_or.mp (show ¬(s ∈ g ⁻¹' E₁ ∨ 2*t*V <
    |centered p q (-b) (-a) s|) from hx)
  have hp' : Pair p q v A W B β c t a b s := by
    refine ⟨le_of_not_gt h₄,?_⟩
    intro τ
    exact le_of_not_gt fun he => h₃ ⟨a,b,τ,le_rfl,by omega,Or.inr hz,he⟩
  exact hbad.not_ge (hk hA ht hp' π hπ)

end LPP.SeparationPosition
