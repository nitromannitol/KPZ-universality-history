module

public import LPP.Slab.EntranceColumn
public import LPP.Slab.Localization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Localization at all deterministic columns in (6.6), p. 74 -/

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

theorem localization (C₀ : ℝ) :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → MaxBound μ p ν C →
      ∀ {m : ℤ} (hm : 0 < m), ∀ ρ ∈ contacts μ p, ∀ j : ℤ,
        |(j:ℝ)-ρ*m| ≤ C₀ * width μ p hm → ∀ z : ℝ, 1 ≤ z →
          (ν : Measure State).real {s | ¬ Localized p (price μ p) ρ m j
            (costScale μ p hm) (width μ p hm) z s} ≤ D * exp (-c * z^χ) := by
  obtain ⟨B,hB,hcol⟩ := column_radius hμ hp₀ hI C₀
  obtain ⟨D,c,χ,hD,hc,hχ,hl⟩ := localization_firstMin hμ hp₀ hI hC
  obtain ⟨E,b,ξ,hE,hb,hξ,hr⟩ := row_abs hμ hp₀ hI hC
  let d := min c b
  let η := min χ ξ
  have hd : 0 < d := lt_min hc hb
  have hη : 0 < η := lt_min hχ hξ
  refine ⟨max (D+E) (exp d),d/(1+B)^η,η,by positivity,by positivity,hη,?_⟩
  intro p hp ν hν hs hm m hpos ρ hρ j hj z hz
  obtain ⟨n,hn,hij,hscale⟩ := hcol p hp hpos ρ hρ j hj
  let P := fun t => (ν : Measure State).real {s | ¬ Localized p (price μ p) ρ m j
    (costScale μ p hpos) (width μ p hpos) t s}
  refine rescale_stretched_tail (show 0 < 1+B by positivity) hd hη P
    (fun _ => measureReal_le_one) ?_ z (zero_le_one.trans hz)
  intro u hu
  have h₁ := (hl p hp hν hs hm hpos ρ hρ u hu).trans (mul_le_mul_of_nonneg_left
    (exp_power_mono hd.le (show d ≤ c from min_le_left ..) (show η ≤ χ from min_le_left ..) hu) hD.le)
  have h₂ := (hr p hp hν hs hm n hn _ _ m hij u hu).trans (mul_le_mul_of_nonneg_left
    (exp_power_mono hd.le (show d ≤ b from min_le_right ..) (show η ≤ ξ from min_le_right ..) hu) hE.le)
  rw [add_mul D E]
  unfold P
  refine le_trans (measureReal_mono (μ := (ν:Measure State)) ?_ (measure_ne_top _ _)) ((measureReal_union_le _ _).trans (add_le_add h₁ h₂))
  intro s hbad
  by_contra hout
  simp only [mem_union,mem_ofPred,not_or,not_not,not_lt] at hout
  have hu' := zero_le_one.trans hu
  exact hbad (hout.1.move (costScale_pos hμ (hp₀.trans_le hp.1) hpos) hB.le hu'
    (hout.2.trans (mul_le_mul_of_nonneg_left hscale hu')))

end LPP.Slab
