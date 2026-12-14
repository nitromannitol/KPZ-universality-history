module

public import LPP.Priced.Increments
public import LPP.Priced.Secants
public import LPP.Priced.Concavity
public import LPP.Priced.Uniform
public import LPP.LowScore.Proposition
public import LPP.Priced.Positive
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Lower density bound for fixed prices, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail Shape Directional Contact Layer Slab
open scoped Classical


open ProbabilityTheory

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B R c₀ A d q D : ℝ}
  {s₀ s t T : ℤ} {hT : 0 < T} {X : Prices}

theorem Prices.cdf_law (h : X.Feasible s t) (x : ℝ) :
    cdf (X.law μ s t d q A) x = probLE (iid μ) (X.Yreal s t d q A) x := by
  let := X.law_probability μ s t d q A h
  rw [cdf_eq_real,X.law_real_apply μ s t d q A measurableSet_Iic,
    Prices.hit_eq_preimage _ _ _ h]
  rfl

theorem Prices.lower_of_gap (hμ : ConditionB μ)
    (h : X.Feasible s t) (hA : 0 < A) {L ε c : ℝ} (hD : 0 ≤ D)
    (hL : D < L) (hε : 0 < ε) (hc : 0 < c)
    (hl : ε ≤ probLE (iid μ) (X.Yreal s t d q A) (-D))
    (hp : c ≤ (iid μ).real {ω | D < X.Yreal s t d q A ω})
    (hu : 1-c/2 ≤ probLE (iid μ) (X.Yreal s t d q A) L) :
    ENNReal.ofReal (ε*(c/2)/(L+D)) • (volume : Measure ℝ).restrict (Icc (-D) D) ≤
      X.law μ s t d q A := by
  let := X.law_probability μ s t d q A h
  have hL' := hD.trans_lt hL
  refine law_lower (by positivity) (neg_le_self hD) ?_
  intro a b ha hab hb
  rw [Prices.cdf_law h,Prices.cdf_law h]
  refine increment_lower (Prices.cdf_Yreal hμ h d q hA) hD hL hε hl ?_ ha hab hb
  have he : probLE (iid μ) (X.Yreal s t d q A) D =
      1 - (iid μ).real {ω | D < X.Yreal s t d q A ω} := by
    unfold probLE
    rw [← probReal_compl_eq_one_sub
      (measurableSet_lt measurable_const (X.measurable_Yreal ..))]
    simp only [Set.compl_ofPred,not_lt]
  linarith only [hp,he,hu]

theorem Prices.InWindow.ends {v W : ℝ} (h : X.InWindow v c₀ W R s₀ T s t) :
    s₀ ≤ s ∧ t ≤ s₀+T := by
  obtain ⟨i,hi⟩ := X.input_ne
  obtain ⟨j,hj⟩ := X.output_ne
  exact ⟨by simpa only [layer_site] using (h.1 i hi).1,
    by simpa only [layer_site] using (h.2 j hj).2.1⟩

theorem Prices.InWindow.low (hw : X.InWindow (fraction (ρ μ p)) c₀
    (width μ p hT) R s₀ T s t) (hf : X.Feasible s t) (hA : 0 < costScale μ p hT)
    {S : ℝ} (hS : R ≤ S) :
    (iid μ).real (LowScore.event μ p hT s₀ c₀ S s t) ≤
      probLE (iid μ) (X.Yreal s t (Shape.slope μ p) (price μ p) (costScale μ p hT)) (-S) := by
  refine measureReal_mono ?_ (measure_ne_top _ _)
  intro ω hω
  exact Prices.Yreal_le _ _ _ ω hf hA fun i hi j hj h =>
    hω _ _ ((hw.1 i hi).mono hS) ((hw.2 j hj).mono hS) (layer_site ..) (layer_site ..) h

/-- Lower domination on a fixed compact interval, uniform in the lists,
prices, direction and height. -/
theorem lower_density (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hD : 2 ≤ D) :
    ∃ (c : ℝ) (T₀ : ℤ), 0 < c ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s →
        ENNReal.ofReal c • (volume : Measure ℝ).restrict (Icc (-D) D) ≤
          X.law μ s t (Shape.slope μ p) (price μ p) (costScale μ p hT) := by
  obtain ⟨c,L,T₀,hc,hL,hT₀,h⟩ := priced_positive hμ hp₀ hI hα hB hR hD
  obtain ⟨C,P,_,_,hl⟩ := LowScore.low_score hμ hp₀ hI hα hB
  let S := max R D
  have hs : R ≤ S := le_max_left ..
  have hr : 0 < R := by linarith
  have hd : 0 < D := by linarith
  have hL' := hd.trans hL
  refine ⟨Real.exp (-C*S^P)*(c/2)/(L+D),max T₀ ⌈C*S^P⌉,by positivity,
    hT₀.trans_le (le_max_left ..),?_⟩
  intro p hp T hT ht hr' s₀ s t c₀ X hw hg
  obtain ⟨hall,hp',hu⟩ := h p hp hT ((le_max_left ..).trans ht) hr' hg hw
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  refine Prices.lower_of_gap hμ hall.feasible hA hd.le hL (Real.exp_pos _) hc ?_ hp' hu
  have hh := hl p hp hT hr' S (hR.trans hs) (Int.ceil_le.mp ((le_max_right ..).trans ht))
    s₀ c₀ s t ((div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le hr hs).trans hg)
    hw.ends.1 hw.ends.2
  exact (hh.trans (hw.low hall.feasible hA hs)).trans
    (probLE_mono _ _ (neg_le_neg (le_max_right ..)))

end LPP.Priced
