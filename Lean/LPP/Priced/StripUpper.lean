module

public import LPP.Priced.StripGeometry
public import LPP.Priced.Upper
import Mathlib.Tactic.Linarith

/-! # Applying the upper density estimate on the other half of the sample -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Priced
open Layer BlockDensity Shape Directional LowerTail Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R : ℝ}

theorem strip_upper (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 2 ≤ R) :
    ∃ (C P : ℝ) (T₀ : ℤ), 1 ≤ C ∧ 1 ≤ P ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s → ∀ (l : ℤ) {E : Set ℝ}, MeasurableSet E →
        ∀ {G : Set ArrayEnv}, OnLayers s (midpoint s t) G ∨ OnLayers (midpoint s t) t G →
        iid μ (G ∩ X.stripHit s (midpoint s t) t
          (strip (fraction (ρ μ p)) c (width μ p hT) (midpoint s t) l)
          (Shape.slope μ p) (price μ p) (costScale μ p hT) E) ≤
        ENNReal.ofReal (C*(stripRadius R l)^P)*volume E*iid μ G := by
  obtain ⟨k,hk⟩ := exists_regular hμ
  obtain ⟨C,P,hC,hP,hu⟩ := upper_density hμ hp₀ hI hα hB hk
  refine ⟨C,P,max 1 ⌈2*(k:ℝ)*R⌉,hC,hP,lt_of_lt_of_le zero_lt_one (le_max_left ..),?_⟩
  intro p hp T hT hsize hr s₀ s t c X hw hg l E hE G hG
  have hR' : 0 < R := by linarith
  have hw' : 0 < (width μ p hT : ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hk' : 2 ≤ k := hk.1
  obtain ⟨hm,hn⟩ := midpoint_long hR' (Int.ceil_le.mp ((le_max_right ..).trans hsize)) hg
  obtain ⟨hl,hr'⟩ := midpoint_gap (by omega) hg
  have hx := (stripRadius_bounds hR l).1
  have hx' : (T:ℝ)/stripRadius R l ≤ (T:ℝ)/(3*R) :=
    div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le (by positivity) hx
  have hr'' : 2 ≤ stripRadius R l := by linarith
  apply Prices.strip_density hE hG
  · intro h ξ
    exact hu p hp hT hr _ hr'' (hw.strip hR hw' (by omega) (by omega) h _ _ ξ).1 (hx'.trans hl) hm
  · intro h ξ
    exact hu p hp hT hr _ hr'' (hw.strip hR hw' (by omega) (by omega) h _ _ ξ).2 (hx'.trans hr') hn

end LPP.Priced
