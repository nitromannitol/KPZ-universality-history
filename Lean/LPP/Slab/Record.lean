module

public import LPP.Slab.RecordDyadic
import Mathlib.Tactic.Ring

/-! # Cost and width at the first shorter slab of Lemma 6.4, pp. 74–75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B c : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)

include hμ hp₀ hI

/-- At every shorter height the width is bounded from above uniformly.
A positive fraction of the record's cost also forces a positive fraction
of its width. Only this lower comparison depends on the fraction δ. -/
theorem record_width (hα : 0 < α) (hB : 1 ≤ B) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ δ : ℝ, 0 < δ → ∃ d : ℝ, 0 < d ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H s : ℤ} (hH : 0 < H) (hs : 0 < s),
        IsRecord μ p hH α B → s ≤ H → δ * costScale μ p hH ≤ costScale μ p hs →
        d * width μ p hH ≤ (width μ p hs:ℝ) ∧
        (width μ p hs:ℝ) ≤ C * width μ p hH := by
  obtain ⟨C,hC,hc⟩ := scales_of_height_le hμ hp₀ hI 1
  obtain ⟨D,hD,hd⟩ := record_scale_le hμ hp₀ hI hα.le hB hC
  have hD' := zero_lt_one.trans_le hD
  refine ⟨C,hC,fun δ hδ => ⟨(δ/D)^α⁻¹,by positivity,?_⟩⟩
  intro p hp H s hH hs hr hle ha
  have hp' := hp₀.trans_le hp.1
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hu := (hc p hp hH hs (by rw [one_mul]; exact_mod_cast hle)).1
  refine ⟨?_,hu⟩
  have hh := ((le_div_iff₀ (costScale_pos hμ hp' hH)).mpr ha).trans (hd p hp hH hs hr hu)
  rw [← le_div_iff₀ hW]
  refine (Real.rpow_le_rpow (by positivity) ((div_le_iff₀' hD').mpr hh)
    (inv_nonneg.mpr hα.le)).trans_eq ?_
  rw [← Real.rpow_mul (by positivity), mul_inv_cancel₀ hα.ne', Real.rpow_one]

/-- This choice also applies on p. 75 with l a shorter slab whose cost
is at least c times the record cost. The cutoff δ₀ and the width upper
constant C are fixed before choosing δ. -/
theorem record_dyadic_of_scale (hα : 0 < α) (hB : 1 ≤ B) (hc : 0 < c) :
    ∃ δ₀ C : ℝ, 0 < δ₀ ∧ 1 ≤ C ∧ ∀ δ : ℝ, 0 < δ → δ ≤ δ₀ →
      ∃ (d : ℝ) (H₀ : ℤ), 0 < d ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H l : ℤ} (hH : 0 < H) (hl : 0 < l),
        H₀ ≤ H → IsRecord μ p hH α B → l ≤ H →
        c * costScale μ p hH ≤ costScale μ p hl →
        ∃ s : ℤ, ∃ hs : 0 < s, FirstDyadic μ p (δ * costScale μ p hH) hs ∧
          1 < s ∧ 2*s ≤ l ∧
          δ * costScale μ p hH ≤ costScale μ p hs ∧
          costScale μ p hs ≤ 4*δ * costScale μ p hH ∧
          d * width μ p hH ≤ (width μ p hs:ℝ) ∧
          (width μ p hs:ℝ) ≤ C * width μ p hH := by
  obtain ⟨C,hC,hw⟩ := record_width hμ hp₀ hI hα hB
  have hF := Growth.slopeFactor_pos
  refine ⟨c/(4*Growth.slopeFactor),C,by positivity,hC,?_⟩
  intro δ hδ hδ'
  obtain ⟨d,hd,hwidth⟩ := hw δ hδ
  obtain ⟨H₀,hH₀,hs⟩ := first_cost_small hμ hp₀ hI hδ
  refine ⟨d,H₀,hd,hH₀,?_⟩
  intro p hp H l hH hl h₀ hrec hle ha
  have hp' := hp₀.trans_le hp.1
  have ht : 4*Growth.slopeFactor * (δ * costScale μ p hH) ≤ costScale μ p hl := by
    rw [← mul_assoc]
    exact (mul_le_mul_of_nonneg_right ((le_div_iff₀' (by positivity)).mp hδ')
      (costScale_pos hμ hp' hH).le).trans ha
  obtain ⟨s,hpos,hfirst,hs₁,hsl,hlow,hhigh⟩ :=
    firstDyadic_exists hμ hp' hl (hs p hp hH h₀) ht
  rw [← mul_assoc] at hhigh
  exact ⟨s,hpos,hfirst,hs₁,hsl,hlow,hhigh,hwidth p hp hH hpos hrec (by omega) hlow⟩

/-- The first height s used for (6.9) at the bottom of p. 74. -/
theorem record_dyadic (hα : 0 < α) (hB : 1 ≤ B) :
    ∃ δ₀ C : ℝ, 0 < δ₀ ∧ 1 ≤ C ∧ ∀ δ : ℝ, 0 < δ → δ ≤ δ₀ →
      ∃ (d : ℝ) (H₀ : ℤ), 0 < d ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
        ∃ s : ℤ, ∃ hs : 0 < s, FirstDyadic μ p (δ * costScale μ p hH) hs ∧
          1 < s ∧ 2*s ≤ H ∧
          δ * costScale μ p hH ≤ costScale μ p hs ∧
          costScale μ p hs ≤ 4*δ * costScale μ p hH ∧
          d * width μ p hH ≤ (width μ p hs:ℝ) ∧
          (width μ p hs:ℝ) ≤ C * width μ p hH := by
  obtain ⟨δ₀,C,hδ₀,hC,h⟩ := record_dyadic_of_scale hμ hp₀ hI hα hB zero_lt_one
  refine ⟨δ₀,C,hδ₀,hC,?_⟩
  intro δ hδ hδ'
  obtain ⟨d,H₀,hd,hH₀,h'⟩ := h δ hδ hδ'
  exact ⟨d,H₀,hd,hH₀,fun p hp _ hH h₀ hr =>
    h' p hp hH hH h₀ hr le_rfl (by rw [one_mul])⟩

end LPP.Slab
