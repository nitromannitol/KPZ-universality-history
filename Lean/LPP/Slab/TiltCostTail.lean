module

public import LPP.Slab.TiltCost
public import LPP.Slab.TiltCostGeneral

/-! # The one-sided tilted estimate for (6.13), p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Directional Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B c₀ : ℝ}

/-- At a midpoint label attached to the shape sublevel, a positive score
of size DA/4 is unlikely anywhere in an interval of W starts. The constants
are independent of the sublevel parameter D. -/
theorem tilt_score_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hc₀ : 0 < c₀) :
    ∃ ε c C β : ℝ, 0 < ε ∧ 0 < c ∧ 0 < C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ b ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
        IsRecord μ p hH α B → |p-b| ≤ ε → c₀ ≤ |p-b| * width μ p hH / costScale μ p hH →
        ∀ {x D : ℝ}, 0 < x → b = (p + deriv (crossSection μ) x)/2 → 1 ≤ D →
        H*deficit μ p x ≤ D*costScale μ p hH →
        ∀ N : ℕ, N+1 ≤ width μ p hH →
        (iid μ).real {ω | ∃ i : ℕ, i ≤ N ∧ ∃ j : ℕ, D * costScale μ p hH / 4 ≤
          endpointValue (translate (i,0) ω) b (price μ b) hH (Int.natCast_nonneg j)} ≤
          C * Real.exp (-c * D^(1-β)) := by
  obtain ⟨ε,c,C,β,hε,hc,hC,hβ,h⟩ := tilt_cost_midpoint hμ hp₀ hI hα hB hc₀
  obtain ⟨d,E,hd,hE,hs⟩ := tilt_score_general hμ hp₀ hI hβ.2
    (tiltExponent_pos hα hβ.2) hc (zero_lt_one.trans_le hC)
  refine ⟨ε,d,E,β,hε,hd,hE,hβ,?_⟩
  intro p hp b hb H hH hrec he hL x D hx hmid hD hsub N hN
  obtain ⟨ht,hw⟩ := h p hp b hb hH hrec he hL hx hmid hD hsub
  exact hs b hb hH hN hD (le_add_of_nonneg_right (hc₀.le.trans hL))
    (costScale_pos hμ (hp₀.trans_le hp.1) hH) ht hw

end LPP.Slab
