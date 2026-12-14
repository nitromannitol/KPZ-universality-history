module

public import LPP.Slab.RepeatScaleCost
public import LPP.Slab.RepeatScaleHeight
import Mathlib.Tactic.Linarith

/-! # Selecting the shorter record for repetition, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The record constant at the chosen height and the power-law lower
bound for its cost are independent of K. For each fixed K the width
fraction stays positive and the height exceeds any prescribed M once
the original height is large enough. -/
theorem repeat_scale (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : 0 < α) (hB : 1 ≤ B) :
    ∃ K₀ B' c C β : ℝ, 1 ≤ K₀ ∧ 1 ≤ B' ∧ 0 < c ∧ 1 ≤ C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ K ≥ K₀, ∃ d : ℝ, 0 < d ∧ ∀ M : ℤ, ∃ H₀ : ℤ, 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∃ r : ℕ, ∃ m : ℤ, ∃ hm : 0 < m, 0 < r ∧ m = height μ p r ∧
        IsRecord μ p hm (α/2) B' ∧ d * width μ p hH ≤ (r:ℝ) ∧
        (r:ℝ) ≤ width μ p hH / K ∧ r ≤ width μ p hm ∧ (width μ p hm:ℝ) ≤ C*r ∧
        M ≤ m ∧ m ≤ H ∧ (m:ℝ) ≤ C * ((r:ℝ) / width μ p hH) * H ∧
        c * ((r:ℝ) / width μ p hH)^β * costScale μ p hH ≤ costScale μ p hm := by
  obtain ⟨K₀,C,hK₀,hC,ht⟩ := repeat_height hμ hp₀ hI
  obtain ⟨B',hB',hw⟩ := repeat_width hμ hp₀ hI hα hB
  obtain ⟨c,β,hc,hβ,hpow⟩ := repeat_cost hμ hp₀ hI
  refine ⟨K₀,B',c,C,β,hK₀,hB',hc,hC,hβ,?_⟩
  intro K hK
  obtain ⟨d,hd,h⟩ := hw K (hK₀.trans hK)
  refine ⟨d,hd,?_⟩
  intro M
  obtain ⟨H₀,hH₀,hh⟩ := repeat_height_large hμ hp₀ hI K hd M
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH hH' hrec
  obtain ⟨hW,hlarge⟩ := hh p hp hH hH'
  obtain ⟨r,hr,hrec',hl,hu⟩ := h p hp hH hW hrec
  obtain ⟨hw₁,hw₂,h₁,h₂⟩ := ht K hK p hp hH r hr hu
  refine ⟨r,height μ p r,height_pos μ p r,hr,rfl,hrec',hl,hu,hw₁,hw₂,hlarge r hl,h₁,h₂,?_⟩
  exact hpow p hp hH r (by exact_mod_cast (show 1 ≤ r from hr))
    (hu.trans (div_le_self (Nat.cast_nonneg _) (hK₀.trans hK)))

end LPP.Slab
