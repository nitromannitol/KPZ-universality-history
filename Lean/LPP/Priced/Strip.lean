module

public import LPP.Priced.StripNumerator
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Probability on either half conditioned on the priced value, (7.6) -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Priced
open Layer BlockDensity Shape Directional LowerTail Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R D : ℝ}

/-- The threshold and constant are uniform in the prices, station lists,
and Borel sets of positive volume in the prescribed compact interval. -/
theorem half_conditional (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hD : 2 ≤ D) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s → ∀ {E : Set ℝ}, MeasurableSet E → E ⊆ Icc (-D) D →
        0 < volume E → ∀ {G : Set ArrayEnv},
        (OnLayers s (midpoint s t) G ∨ OnLayers (midpoint s t) t G) →
        let H := X.hit s t (Shape.slope μ p) (price μ p) (costScale μ p hT)
        0 < (iid μ).real (H E) ∧
        (iid μ).real (G ∩ H E) / (iid μ).real (H E) ≤ C * Real.sqrt ((iid μ).real G) := by
  obtain ⟨K,T₀,hK,hT₀,hu⟩ := strip_numerator hμ hp₀ hI hα hB hR hD
  obtain ⟨c,T₁,hc,_,hl⟩ := lower_density hμ hp₀ hI hα hB hR hD
  refine ⟨K/c,max T₀ T₁,by positivity,hT₀.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hsize hr s₀ s t c₀ X hw hg E hE he hv G hG H
  have hb := hl p hp hT ((le_max_right ..).trans hsize) hr hw hg E
  rw [smul_apply,smul_eq_mul,Measure.restrict_apply hE,inter_eq_self_of_subset_left he,
    Prices.law_apply _ _ _ _ _ _ _ hE] at hb
  have hb' : c*volume.real E ≤ (iid μ).real (H E) := by
    have h := ENNReal.toReal_mono (measure_ne_top _ _) hb
    rwa [ENNReal.toReal_mul,ENNReal.toReal_ofReal hc.le] at h
  have hv' : 0 < volume.real E := ENNReal.toReal_pos hv.ne'
    (ne_of_lt (lt_of_le_of_lt (measure_mono he) isCompact_Icc.measure_lt_top))
  have hh := (mul_pos hc hv').trans_le hb'
  refine ⟨hh,(div_le_iff₀ hh).mpr ((hu p hp hT ((le_max_left ..).trans hsize)
    hr hw hg hE he hG).trans ?_)⟩
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hb' (by positivity))
  exact le_of_eq (by field_simp)

end LPP.Priced
