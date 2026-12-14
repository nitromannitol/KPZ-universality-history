module

public import LPP.Slab.Entrance
public import LPP.Slab.Layer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The simultaneous estimate (6.6) of Lemma 6.3, p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open Stationary Directional Shape Profile

open LowerTail Real

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) (hC : 0 < C)
include hμ hp₀ hI hC

theorem entrance_tail (C₀ : ℝ) :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → MaxBound μ p ν C →
      ∀ {m : ℤ} (hm : 0 < m), ∀ ρ ∈ contacts μ p, ∀ j : ℤ,
        |(j:ℝ)-ρ*m| ≤ C₀ * width μ p hm → ∀ z : ℝ, 0 ≤ z →
          (ν : Measure State).real {s | ∃ γ : ℕ → Site, RecoveringPath s γ ∧ γ 0 = 0 ∧
            ∃ k : ℕ, (∀ i < k, (γ i).2 < m) ∧
              z < |centered p (price μ p) 0 (j,m) s| / costScale μ p hm +
                |((γ k).1 : ℝ) - ρ * (γ k).2| / width μ p hm} ≤ D * exp (-c * z^χ) := by
  obtain ⟨D,c,χ,hD,hc,hχ,hh⟩ := localization hμ hp₀ hI hC C₀
  refine ⟨max D (exp c),c/2^χ,χ,by positivity,by positivity,hχ,?_⟩
  intro p hp ν hν hs hmax m hm ρ hρ j hj z hz
  let P := fun t => (ν : Measure State).real {s | ¬ Localized p (price μ p) ρ m j
    (costScale μ p hm) (width μ p hm) (t/2) s}
  have ht : ∀ t : ℝ, 1 ≤ t → P (2*t) ≤ D * exp (-c*t^χ) := by
    intro t h
    unfold P
    rw [mul_div_cancel_left₀ _ (by norm_num : (2:ℝ) ≠ 0)]
    exact hh p hp hν hs hmax hm ρ hρ j hj t h
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _))
    (rescale_stretched_tail (by norm_num : (0:ℝ) < 2) hc hχ P
      (fun _ => measureReal_le_one) ht z hz)
  rintro s ⟨γ,hγ,h₀,k,hk,hs'⟩ hl
  exact hs'.not_ge ((add_le_add hl.1 (hl.2 γ hγ h₀ k hk)).trans_eq (add_halves z))

end LPP.Slab
