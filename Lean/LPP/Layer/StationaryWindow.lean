module

public import LPP.Layer.StationaryWindowChain
public import LPP.Layer.Stationary
import Mathlib.Tactic.Ring

/-! # Simultaneous regularity of stationary heights, (7.5) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Stationary Directional Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C α B : ℝ}

/-- Uniform in the origin of the moving frame and the initial layer.
The cost of controlling every pair is a factor R raised to the
resulting Hölder exponent. -/
theorem stationary_window (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ K D c χ : ℝ, 0 < θ ∧ 0 < K ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ p' ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p' s) → Profile.MaxBound μ p' ν C →
      ∀ {T U : ℤ} (hT : 0 < T) (hU : 0 < U) {L : ℝ},
      ComparableScales μ p p' hT hU L → IsRecord μ p' hU α B →
      ∀ (c₀ : ℝ) (s₀ : ℤ) {R : ℝ}, 1 ≤ R → ∀ y : ℝ, 1 ≤ y →
        let v := fraction (Contact.ρ μ p)
        let W := (width μ p hT:ℝ)
        let A := costScale μ p hT
        (ν : Measure State).real {s | ∃ a, inWindow v c₀ W R s₀ T a ∧
          ∃ z, inWindow v c₀ W R s₀ T z ∧
            (K*L^5*R^(2+θ))*y*(delta v c₀ W T a z)^θ <
              |Z μ p' A z s - Z μ p' A a s|} ≤ D * Real.exp (-c*y^χ) := by
  obtain ⟨θ,K,D,c,χ,hθ,hK,hD,hc,hχ,h⟩ := stationary_pair hμ hp₀ hI hC hα hB
  obtain ⟨J,F,b,hJ,hF,hb,hw⟩ := window_chain (Ω := State) hθ hχ hc hD
  refine ⟨θ/2,J*K,F,b,χ,half_pos hθ,mul_pos hJ hK,hF,hb,hχ,?_⟩
  intro p hp p' hp' ν hν hd hm T U hT hU L hL hr c₀ s₀ R hR y hy v W A
  have hW : 0 < W := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hLp := zero_lt_one.trans_le hL.one_le
  have hRp := zero_lt_one.trans_le hR
  have he : J*K*L^5*R^(2+θ/2) = J*(K*L^5*R^2)*R^(θ/2) := by
    rw [Real.rpow_add hRp,Real.rpow_two]
    ring
  rw [he]
  exact hw (ν : Measure State) (Z μ p' A) v c₀ W R (K*L^5*R^2) s₀ T hW hR
    (by positivity) hT (h p hp p' hp' hν hd hm hT hU hL hr c₀ hR) y hy

end LPP.Layer
