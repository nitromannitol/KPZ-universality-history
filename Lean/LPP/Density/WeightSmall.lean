module

public import LPP.Density.WeightLaw
import Mathlib.MeasureTheory.Group.Measure

/-! # Uniformly small probabilities of translated sets of small volume, p. 61 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} (hμ : ConditionB μ)

include hμ

/-- The choice of the threshold does not depend on the set. -/
theorem exists_small_volume (hp : 0 < p) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ S : Set ℝ, volume S ≤ ENNReal.ofReal δ → μ S < ENNReal.ofReal p := by
  let f := fun x => ENNReal.ofReal (f₀ μ x)
  have hi : (∫⁻ x, f x) ≠ ∞ := by
    have h := measure_ne_top μ univ
    rw [withDensity_f₀ hμ, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ] at h
    exact h
  obtain ⟨d, hd, hsmall⟩ := exists_pos_setLIntegral_lt_of_measure_lt hi
    (ENNReal.ofReal_pos.mpr hp).ne'
  obtain ⟨b, hb, hbd⟩ := exists_between hd
  have hb' : b ≠ ∞ := (hbd.trans_le le_top).ne
  refine ⟨b.toReal, ENNReal.toReal_pos hb.ne' hb', ?_⟩
  intro S hS
  rw [ENNReal.ofReal_toReal hb'] at hS
  rw [withDensity_f₀ hμ, withDensity_apply']
  exact hsmall S (hS.trans_lt hbd)

/-- Uniform over translates chosen using the previously exposed weights.
Neither the set nor the shift has to be fixed before choosing δ. -/
theorem exists_small_volume_shift (hp : 0 < p) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ S : Set ℝ, volume S ≤ ENNReal.ofReal δ →
      ∀ z : ℝ, μ {x | z+x ∈ S} < ENNReal.ofReal p ∧
        μ {x | x+z ∈ S} < ENNReal.ofReal p := by
  obtain ⟨δ,hδ,hsmall⟩ := exists_small_volume hμ hp
  refine ⟨δ,hδ,fun S hS z => ?_⟩
  exact ⟨hsmall _ ((measure_preimage_add volume z S).trans_le hS),
    hsmall _ ((measure_preimage_add_right volume z S).trans_le hS)⟩

end LPP.Density
