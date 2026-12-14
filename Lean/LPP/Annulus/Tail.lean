module

public import LPP.Annulus.Recover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform probability bound for one tilted test, p. 111 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Contact
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

theorem track_tail (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m), ∀ n : ℕ, (n:ℤ) ≤ m →
      ∀ a : Site, ∀ z : ℝ, 1 ≤ z →
      (iid μ).real (track a n (fraction (ρ μ p)) (z*width μ p hm))ᶜ ≤
        D * Real.exp (-c * z^χ) := by
  obtain ⟨C,hC,h⟩ := directional_field hμ hp₀ hI
  obtain ⟨D,c,χ,hD,hc,hχ,hl⟩ := localization hμ hp₀ hI hC 1
  refine ⟨D,c,χ,hD,hc,hχ,?_⟩
  intro p hp m hm n hn a z hz
  obtain ⟨ν,_,hν,_,_,_,hs,_,_,hx⟩ := h p hp
  have hp' := hp₀.trans_le hp.1
  have hw : 0 < width μ p hm := widthAt_pos hμ hp' le_rfl
  have hw' : 1 ≤ (width μ p hm:ℝ) := by exact_mod_cast hw
  let j := ⌊ρ μ p*m⌋
  have hj : |(j:ℝ) - ρ μ p*m| ≤ 1 * width μ p hm := by
    rw [one_mul]
    refine le_trans (abs_le.mpr ⟨?_,?_⟩) hw'
    · unfold j
      linarith only [Int.lt_floor_add_one (ρ μ p*m)]
    unfold j
    linarith only [Int.floor_le (ρ μ p*m)]
  let H := track 0 n (fraction (ρ μ p)) (z*width μ p hm)
  have hH : MeasurableSet H := (reads_track ..).1
  have ho : (track a n (fraction (ρ μ p)) (z*width μ p hm))ᶜ ⊆
      translate a ⁻¹' Hᶜ := fun _ ht he => ht (track_shift a he)
  refine (measureReal_mono ho).trans ?_
  rw [(iid_translate μ a).measureReal_preimage hH.compl.nullMeasurableSet,
    ← (hν.weights_preserving rfl).measureReal_preimage hH.compl.nullMeasurableSet]
  refine le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_))
    (hl p hp hν hs hx hm _ (ρ_mem hμ hp') j hj z hz)
  filter_upwards [hs] with s hs'
  exact fun ho hl' => ho (track_of_localized hs' (ρ_pos hμ hp') hm hn hw hl')

end LPP.Annulus
