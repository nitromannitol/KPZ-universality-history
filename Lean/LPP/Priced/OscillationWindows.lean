module

public import LPP.Priced.OscillationConditional
import Mathlib.Tactic.Linarith

/-! # Radius formulation of the oscillation estimate under the conditional law -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity Shape LowerTail Directional Contact Slab

/-- Test every point of both windows, including unlisted sites.
Communication is part of the event. -/
def Prices.CloseOnWindows (X : Prices) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p : ℝ) {T : ℤ} (hT : 0 < T) (s₀ s t : ℤ) (c R ν ξ u z : ℝ) (ω : ArrayEnv) : Prop :=
  let v := fraction (ρ μ p)
  let W : ℝ := width μ p hT
  let A := costScale μ p hT
  ∀ i j : ℤ, inWindow v c W R s₀ T (site i s) → inWindow v c W R s₀ T (site j t) →
    |x v c W (site i s)-u| ≤ ν → |x v c W (site j t)-z| ≤ ν →
    ∃ h : site i s ≤ site j t,
      |K ω (Shape.slope μ p) (price μ p) h/A -
        X.Yreal s t (Shape.slope μ p) (price μ p) A ω| ≤ ξ

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem Prices.measurableSet_closeOnWindows (X : Prices) (μ : Measure ℝ)
    [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ} (hT : 0 < T) (s₀ s t : ℤ) (c R ν ξ u z : ℝ) :
    MeasurableSet {ω | X.CloseOnWindows μ p hT s₀ s t c R ν ξ u z ω} := by
  simp only [Prices.CloseOnWindows,ofPred_forall,ofPred_exists]
  repeat' (apply MeasurableSet.iInter; intro)
  apply MeasurableSet.iUnion
  intro h
  exact measurableSet_le (continuous_abs.measurable.comp
    (((measurable_K _ _ h).div_const _).sub (X.measurable_Yreal ..))) measurable_const

variable {p₀ p₁ α B R D ξ ε : ℝ}

private theorem lower_of_failure {H F G : Set ArrayEnv} (hp : 0 < (iid μ).real H)
    (hf : (iid μ).real (F ∩ H) / (iid μ).real H ≤ ε)
    (hg : ∀ ω, ω ∉ F → ω ∈ G) :
    1-ε ≤ (iid μ).real (G ∩ H) / (iid μ).real H := by
  have hs : H ⊆ (F ∩ H) ∪ (G ∩ H) := by
    intro ω hω
    by_cases h : ω ∈ F
    · exact .inl ⟨h,hω⟩
    exact .inr ⟨hg ω h,hω⟩
  have h := (measureReal_mono hs (measure_ne_top (iid μ) _)).trans (measureReal_union_le _ _)
  rw [le_div_iff₀ hp]
  linarith only [h,(div_le_iff₀ hp).mp hf]

theorem oscillation_windows_of (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 2 ≤ R)
    (ho :
    ∃ (ν : ℝ) (T₀ : ℤ), 0 < ν ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s →
        ∀ {E : Set ℝ}, MeasurableSet E → E ⊆ Icc (-D) D → 0 < volume E →
        let H := X.hit s t (Shape.slope μ p) (price μ p) (costScale μ p hT) E
        0 < (iid μ).real H ∧
          (iid μ).real ({ω | ¬ X.Oscillation μ p hT s₀ s t c R ν ξ ω} ∩ H) /
            (iid μ).real H ≤ ε) :
    ∃ (ν : ℝ) (T₀ : ℤ), 0 < ν ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s →
        ∀ {E : Set ℝ}, MeasurableSet E → E ⊆ Icc (-D) D → 0 < volume E →
        ∀ u z : ℝ,
        (∀ i ∈ X.input, |x (fraction (ρ μ p)) c (width μ p hT) (site i s)-u| ≤ ν) →
        (∀ j ∈ X.output, |x (fraction (ρ μ p)) c (width μ p hT) (site j t)-z| ≤ ν) →
        let H := X.hit s t (Shape.slope μ p) (price μ p) (costScale μ p hT) E
        0 < (iid μ).real H ∧ 1-ε ≤
          (iid μ).real ({ω | X.CloseOnWindows μ p hT s₀ s t c R ν ξ u z ω} ∩ H) /
            (iid μ).real H := by
  obtain ⟨ν,N,hν,hN,h⟩ := ho
  obtain ⟨K,P,_,_,_,_,_,_,_,_,_,_,hpair⟩ := uniform_pairs hμ hp₀ hI hα hB
  obtain ⟨M,hM⟩ := exists_int_gt (K*R^P)
  refine ⟨ν,max N M,hν,hN.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hlarge hr s₀ s t c X hw hg E hE hsub hv u z hu hz
  obtain ⟨hn,hm⟩ := max_le_iff.mp hlarge
  have hc := (hpair p hp hT hr R hR (hM.le.trans (Int.cast_le.mpr hm)) s₀ c).1
  obtain ⟨hp',hf⟩ := h p hp hT hn hr hw hg hE hsub hv
  refine ⟨hp',lower_of_failure hp' hf ?_⟩
  intro ω hω i j hi hj hi' hj'
  have hij := hc _ _ hi hj (by simpa only [layer_site] using hg)
  have hh : X.Oscillation μ p hT s₀ s t c R ν ξ ω := not_not.mp hω
  exact ⟨hij,hh.at_centers hu hz hi hj hi' hj' hij⟩

end LPP.Priced
