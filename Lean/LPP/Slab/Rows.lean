module

public import LPP.Slab.RowsBounds
public import LPP.Slab.ScaleBasic

/-! # A single comparison step for Lemma 6.2, pp. 72–73

The jump is deterministic for each class and orientation. Its choice is
uniform in the prescribed endpoint and in the incoming interval length.
All estimates are unconditional on the history of earlier comparisons. -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Stationary Directional LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)

include hμ hp₀ hI

/-- The extreme displacements in the cost band produce a new interval
at least as long as the entire width, at any specified slab height. -/
theorem rows_step_width :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ b ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m), ∀ σ : ℝ, |σ| = 1 →
      ∃ d : Site, d.2 = m ∧ ∀ {p : ℝ} {ν : ProbabilityMeasure State},
        RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
        ∀ x : Site, ∀ z t : ℝ, 0 ≤ z → b = p + σ*t →
          (ν : Measure State).real {s |
            (∃ k : ℕ, k ≤ width μ b hm ∧ 2*z + k*t < signedS p σ x k s) ∧
            ¬∃ l : ℕ, width μ b hm ≤ l ∧ l*t < signedS p σ (x+d) l s} ≤
          C * Real.exp (-c * (z / costScale μ b hm)) := by
  obtain ⟨c,C,hc,hC,h⟩ := rowGood_tail hμ hp₀ hI
  refine ⟨c,C,hc,hC,?_⟩
  intro b hb m hm σ hσ
  obtain ⟨a,d,had,he,hw⟩ := costBand_interval hμ (hp₀.trans_le hb.1) (hm := hm) le_rfl
  have ha : a ∈ costBand μ b hm (costScale μ b hm) := he.symm ▸ left_mem_Icc.mpr had
  have hd : d ∈ costBand μ b hm (costScale μ b hm) := he.symm ▸ right_mem_Icc.mpr had
  refine ⟨rowJump σ a d m,rfl,?_⟩
  intro p ν hν hs x z t hz ht
  refine le_trans ?_ (h b hb hm a ha d hd hν x z hz)
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [(hν.preserving x).quasiMeasurePreserving.ae hs] with s hdir
  rintro ⟨⟨k,hk,hg⟩,hn⟩ hgood
  have hg' : 2*z + k*t < signedS p σ 0 k (shift x s) := by
    rw [signedS_shift,zero_add]
    exact hg
  obtain ⟨l,hl,hg''⟩ := rows_signed hdir hσ had hw hk ht hgood hg'
  rw [signedS_shift,add_comm _ x] at hg''
  exact hn ⟨l,hl,hg''⟩

/-- At the first dyadic height of width at least 16r, a comparison from
any incoming length at most 2r produces a length greater than 8r, except
on a single event with exponentially small probability. -/
theorem rows_step :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ b ∈ Icc p₀ p₁, ∀ r : ℕ, 0 < r → ∀ σ : ℝ, |σ| = 1 →
      ∃ d : Site, ∀ {p : ℝ} {ν : ProbabilityMeasure State},
        RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
        ∀ x : Site, ∀ z t : ℝ, 0 ≤ z → b = p + σ*t →
          (ν : Measure State).real {s |
            (∃ k : ℕ, k ≤ 2*r ∧ 2*z + k*t < signedS p σ x k s) ∧
            ¬∃ l : ℕ, 8*r < l ∧ l*t < signedS p σ (x+d) l s} ≤
          C * Real.exp (-c * (z / Λ μ b (16*r))) := by
  obtain ⟨c,C,hc,hC,h⟩ := rows_step_width hμ hp₀ hI
  refine ⟨c,C,hc,hC,?_⟩
  intro b hb r hr σ hσ
  have hw : 16*r ≤ width μ b (height_pos μ b (16*r)) := by
    exact_mod_cast le_width_height hμ (hp₀.trans_le hb.1) (16*r)
  obtain ⟨d,_,hd⟩ := h b hb (height_pos μ b (16*r)) σ hσ
  refine ⟨d,?_⟩
  intro p ν hν hs x z t hz ht
  refine le_trans (measureReal_mono ?_) (hd hν hs x z t hz ht)
  rintro s ⟨⟨k,hk,hg⟩,hn⟩
  refine ⟨⟨k,by omega,hg⟩,?_⟩
  rintro ⟨l,hl,hg'⟩
  exact hn ⟨l,by omega,hg'⟩

end LPP.Slab
