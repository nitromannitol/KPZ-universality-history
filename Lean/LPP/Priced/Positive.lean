module

public import LPP.Priced.PositiveKernel
public import LPP.Priced.Uniform
public import LPP.Layer.Fixed
import Mathlib.Tactic.Linarith

/-! # Uniform separation of two values of the priced CDF, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Priced
open Shape Layer LowerTail Contact Directional Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R D : ℝ}

/-- For the upper quantile it is enough that one listed pair can
communicate. The threshold is uniform over all prices. -/
theorem priced_upper (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (D : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : ℝ, D < L ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices}, (T:ℝ)/R ≤ (t:ℝ)-s →
        X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t → X.Feasible s t →
        1-ε ≤ (iid μ).real {ω | X.Yreal s t (Shape.slope μ p) (price μ p)
          (costScale μ p hT) ω ≤ L} := by
  obtain ⟨θ,F,c,χ,_,_,hc,hχ,h⟩ := fixed_tail hμ hp₀ hI hα hB
  obtain ⟨M,_,hs⟩ := h R hR
  have ht : Tendsto (fun y : ℝ => F*Real.exp (-c*y^χ)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        ((tendsto_rpow_atTop hχ).const_mul_atTop hc)).const_mul F
  obtain ⟨y,hy,hsmall⟩ := ((eventually_ge_atTop 1).and
    (ht.eventually (Iio_mem_nhds hε))).exists
  refine ⟨max (D+1) (M*y),(lt_add_one D).trans_le (le_max_left ..),?_⟩
  intro p hp T hT hr s₀ s t c₀ X hgap hw hf
  let E := {ω | UniformPairs μ p hT s₀ c₀ R θ (M*y) ω}
  have hE : MeasurableSet E := measurableSet_uniformPairs ..
  have hbad : (iid μ).real Eᶜ ≤ ε := (hs p hp hT hr s₀ c₀ y hy).trans hsmall.le
  rw [measureReal_compl hE,probReal_univ] at hbad
  refine le_trans (b := (iid μ).real E) (by linarith only [hbad])
    (measureReal_mono ?_ (measure_ne_top _ _))
  intro ω hω
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  refine le_trans (Prices.Yreal_le _ _ _ ω hf hA ?_) (le_max_right ..)
  intro i hi j hj hij
  exact (le_abs_self _).trans (hω.score _ _ (hw.1 i hi) (hw.2 j hj)
    (by simpa only [layer_site] using hgap) hij)

/-- In the large-height regime the same pair attaining the deterministic
centering works for every sample in the lower bound on the upper tail. -/
theorem priced_positive (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hD : 2 ≤ D) :
    ∃ (c L : ℝ) (T₀ : ℤ), 0 < c ∧ D < L ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices}, (T:ℝ)/R ≤ (t:ℝ)-s →
        X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
        let Y := X.Yreal s t (Shape.slope μ p) (price μ p) (costScale μ p hT)
        X.All s t ∧ c ≤ (iid μ).real {ω | D < Y ω} ∧
          1-c/2 ≤ (iid μ).real {ω | Y ω ≤ L} := by
  obtain ⟨c,T₀,hc,hT₀,hk⟩ := kernel_positive hμ hp₀ hI hα hB hR hD
  obtain ⟨L,hL,hu⟩ := priced_upper hμ hp₀ hI hα hB hR D (half_pos hc)
  refine ⟨c,L,T₀,hc,hL,hT₀,?_⟩
  intro p hp T hT hbig hrec s₀ s t c₀ X hgap hw Y
  have hj (i : ℤ) (hi : i ∈ X.input) (j : ℤ) (hj : j ∈ X.output) :=
    hk p hp hT hbig hrec (hw.1 i hi) (hw.2 j hj)
      (by simpa only [layer_site] using hgap)
  have hall : X.All s t := fun i hi j h => (hj i hi j h).choose
  refine ⟨hall,?_,hu p hp hT hrec hgap hw hall.feasible⟩
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  obtain ⟨i,hi,j,hj',_,hl⟩ :=
    hall.exists_lower (Shape.slope μ p) (price μ p) _ hA
  obtain ⟨_,hb⟩ := hj i hi j hj'
  exact hb.trans (measureReal_mono (fun ω hω => lt_of_lt_of_le hω (hl ω))
    (measure_ne_top _ _))

end LPP.Priced
