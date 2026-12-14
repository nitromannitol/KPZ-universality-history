module

public import LPP.LocalKernel.BarrierProbability
public import LPP.LocalKernel.BarrierPower
public import LPP.Slab.RecordLarge
import Mathlib.Tactic.Positivity

/-! # Failure probability of the unrestricted block replacement, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LocalKernel
open Layer Stationary Directional Contact LowerTail Slab Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B δ D ℓ : ℝ}

/-- Uniformly over all cuts and intercepts, the probability that some
geodesic between inner stations exits the tube decays faster than any
given power of the block length divided by the record height. -/
theorem bad_probability (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hδ : 0 < δ) (_hD : δ < D) (hℓ : 0 < ℓ) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {h : ℤ}, 0 < h → h ≤ T → ∀ (u : ℤ) (c₀ : ℝ),
        (iid μ).real (Bad μ p hT c₀ D δ u h) ≤ C*((h:ℝ)/T)^ℓ := by
  obtain ⟨K,c,χ,hK,hc,hχ,ht⟩ := bad_stretched hμ hp₀ hI
  obtain ⟨κ,_,C,hκ,_,hC,hscale⟩ := record_height_power hμ hp₀ hI hα hB
  obtain ⟨T₀,hT₀,hlarge⟩ := width_large hμ hp₀ hI (4/δ)
  obtain ⟨F,hF,hpow⟩ := barrier_power hK hc hχ (div_pos hℓ hκ.1)
  refine ⟨F*(4/δ*C)^(ℓ/κ),T₀,by positivity,hT₀,?_⟩
  intro p hp T hT hn hrec h hh hle u c₀
  have hw : 0 < (width μ p hh:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hr := div_pos (Int.cast_pos.mpr hh : (0:ℝ) < h) (Int.cast_pos.mpr hT)
  have hwidth := (le_max_left ..).trans (hscale p hp hh hT hle hrec).2
  refine barrier_ratio hδ (hlarge p hp hT hn) hw hκ.1 hℓ hr hC hF hwidth ?_
  intro z hz hfit
  exact hpow hz measureReal_le_one (fun h₁ => ht p hp hT hh h₁ hfit u c₀ D)

end LPP.LocalKernel
