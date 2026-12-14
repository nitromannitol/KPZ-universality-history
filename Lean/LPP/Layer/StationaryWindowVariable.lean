module

public import LPP.Layer.StationaryWindow
public import LPP.Layer.Multiplier
import Mathlib.Tactic.Ring

/-! # A common multiplier for all stationary increments in (7.5) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Stationary Directional Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C α B : ℝ}

/-- One measurable multiplier controls all the comparisons, with a
stretched-exponential bound independent of the two reference scales. -/
theorem stationary_window_variable (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ D c χ : ℝ, 0 < θ ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ p' ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p' s) → Profile.MaxBound μ p' ν C →
      ∀ {T U : ℤ} (hT : 0 < T) (hU : 0 < U) {L : ℝ},
      ComparableScales μ p p' hT hU L → IsRecord μ p' hU α B →
      ∀ (c₀ : ℝ) (s₀ : ℤ) {R : ℝ}, 1 ≤ R →
        let v := fraction (Contact.ρ μ p)
        let W := (width μ p hT:ℝ)
        let A := costScale μ p hT
        ∃ X : State → ℝ, Measurable X ∧ (∀ s, 1 ≤ X s) ∧
        (∀ᵐ s ∂(ν : Measure State), ∀ a, inWindow v c₀ W R s₀ T a →
          ∀ z, inWindow v c₀ W R s₀ T z →
            |Z μ p' A z s - Z μ p' A a s| ≤
              X s*L^5*R^(2+θ)*(delta v c₀ W T a z)^θ) ∧
        ∀ y : ℝ, 0 ≤ y → (ν : Measure State).real {s | y < X s} ≤
          D*Real.exp (-c*y^χ) := by
  obtain ⟨θ,K,D,c,χ,hθ,_,hD,hc,hχ,h⟩ := stationary_window hμ hp₀ hI hC hα hB
  refine ⟨θ,max D (Real.exp c),c/(2*max 1 K)^χ,χ,hθ,by positivity,by positivity,hχ,?_⟩
  intro p hp p' hp' ν hν hd hm T U hT hU L hL hr c₀ s₀ R hR v W A
  let P (y : ℝ) (s : State) := ∀ a, inWindow v c₀ W R s₀ T a →
    ∀ z, inWindow v c₀ W R s₀ T z →
      |Z μ p' A z s - Z μ p' A a s| ≤ y*L^5*R^(2+θ)*(delta v c₀ W T a z)^θ
  refine multiplier (K := K) (ν : Measure State) P hD hc hχ ?_ ?_
  · intro s y y' hy hs a ha z hz
    have hl := zero_lt_one.trans_le hL.one_le
    have hr' := zero_lt_one.trans_le hR
    have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
    have hδ : 0 ≤ delta v c₀ W T a z := by unfold delta; positivity
    exact (hs a ha z hz).trans (by gcongr)
  · intro y hy
    refine le_trans (measureReal_mono ?_ (measure_ne_top _ _))
      (h p hp p' hp' hν hd hm hT hU hL hr c₀ s₀ hR y hy)
    intro s hs
    change ¬ P (K*y) s at hs
    unfold P at hs
    push Not at hs
    obtain ⟨a,ha,z,hz,hbad⟩ := hs
    refine ⟨a,ha,z,hz,?_⟩
    rw [show K*L^5*R^(2+θ)*y = K*y*L^5*R^(2+θ) by ring]
    exact hbad

end LPP.Layer
