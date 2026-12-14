module

public import LPP.Slab.RowsSigned
public import LPP.Density.ScaleUpper
public import LPP.Tube.Uniform
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Score bounds for a specified endpoint in Lemma 6.2, p. 73 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Stationary Directional LowerTail Shape Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p p₀ p₁ z c : ℝ} {m : ℤ} {hm : 0 < m} {a d : ℕ}

private theorem weight_bound (hν : RecoveringLaw (iidLaw μ) ν) (x : Site)
    {E : Set (Site → ℝ)} (he : MeasurableSet E)
    {S : Set State} (hs : ∀ s ∈ S, weights (shift x s) ∈ E) :
    (ν : Measure State).real S ≤ (iid μ).real E := by
  have hp := (hν.weights_preserving rfl).comp (hν.preserving x)
  rw [← hp.map_eq, map_measureReal_apply hp.measurable he]
  exact measureReal_mono (show S ⊆ (weights ∘ shift x) ⁻¹' E from hs)

/-- Each of the two prescribed test scores has the one-point lower tail. -/
theorem lowScore_tail (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hν : RecoveringLaw (iidLaw μ) ν) (x : Site)
    (ha : a ∈ costBand μ p hm (costScale μ p hm)) (hz : 0 ≤ z) :
    (ν : Measure State).real {s | ¬ lowScore p (price μ p) hm 0 a z (shift x s)} ≤
      Real.exp (1/4) * Real.exp (-(z / costScale μ p hm) / 48) := by
  let A := costScale μ p hm
  let Y (ω : Site → ℝ) := endpointValue ω p (price μ p) hm (Int.natCast_nonneg a)
  have hA : 0 < A := costScale_pos hμ hp hm
  have hY : Measurable Y := measurable_rowValue_of_rows (W := id) p (price μ p) _
    (fun v _ _ => measurable_pi_apply v)
  have he : absMean (iid μ) Y ≤ 3 * A := by
    have h := (Density.endpoint_absMean_bounds hμ hp hm a).1
    change endpointCost μ p hm a ≤ 2 * A at ha
    change absMean (iid μ) Y ≤ _ at h
    unfold A costScale at ha ⊢
    linarith only [ha,h,minCost_nonneg hμ hp hm]
  have ht := (endpoint_bounds hμ p (price μ p) hm (Int.natCast_nonneg a)).2 (z/A/3)
  rw [show -(z/A/3)/16 = -(z/A)/48 by ring] at ht
  refine le_trans (weight_bound hν x (measurableSet_le hY measurable_const) ?_) ht
  intro s hs
  have hl : Y (weights (shift x s)) < -z := by
    change ¬ lowScore p (price μ p) hm 0 a z (shift x s) at hs
    simpa only [lowScore,zero_add,not_le,Y] using hs
  change Y (weights (shift x s)) ≤ -(z/A/3) * absMean (iid μ) Y
  have hh := mul_le_mul_of_nonneg_left he (show 0 ≤ z/A/3 by positivity)
  rw [show z/A/3 * (3*A) = z by field_simp] at hh
  linarith only [hl,hh]

/-- All starts within one width are treated by a single tube deviation. -/
theorem upperScore_deviation (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hν : RecoveringLaw (iidLaw μ) ν) (x : Site) (hm : 0 < m) (hc : 0 < c) (z : ℝ) :
    (ν : Measure State).real {s | ¬ ∀ i : ℤ, |i| ≤ (width μ p hm : ℤ) →
      upperScore p (price μ p) hm i z (shift x s)} ≤
    (iid μ).real (deviation m (outerSlope μ p hm) 0 (width μ p hm)
      p (price μ p) (costScale μ p hm) c (z / costScale μ p hm)) := by
  refine weight_bound hν x (measurableSet_deviation ..) ?_
  intro s hs
  simp only [mem_ofPred_eq,upperScore] at hs
  push Not at hs
  obtain ⟨i,hi,j,hij,hz⟩ := hs
  have hv : ((i,0) : Site) ≤ (j,m-1) := ⟨hij,by dsimp; omega⟩
  let ω := weights (shift x s)
  obtain ⟨a,ha⟩ := exists_optimal_piece ω p (price μ p) hv
  let b : Piece := ⟨(i,0),(j,m-1),a⟩
  refine ⟨b,le_rfl,by dsimp [b]; omega,?_,(i,0),a.visits_start,?_⟩
  · simp only [b,position,Int.cast_zero,mul_zero,sub_zero]
    exact_mod_cast hi
  have he : b.score ω p (price μ p) = endpointValue ω p (price μ p) hm hij := ha
  rw [he]
  exact (div_lt_div_of_pos_right hz (costScale_pos hμ hp hm)).trans_le
    (le_add_of_nonneg_right (by positivity))

/-- Simultaneous control of both lower tests and the entire range of upper
tests. The two test displacements may be any members of the cost band. -/
theorem rowGood_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ b ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      ∀ a ∈ costBand μ b hm (costScale μ b hm), ∀ d ∈ costBand μ b hm (costScale μ b hm),
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      ∀ x : Site, ∀ z : ℝ, 0 ≤ z →
        (ν : Measure State).real {s | ¬rowGood b (price μ b) hm a d (width μ b hm) z
          (shift x s)} ≤ C * Real.exp (-c * (z / costScale μ b hm)) := by
  obtain ⟨_,c,_,hc,hu⟩ := uniform_deviation hμ hp₀ hI
  have hr := restBound_pos
  let c' := min c (1/48)
  refine ⟨c', Real.exp (1/4) + (Real.exp (1/4) + 12*restBound),
    by unfold c'; positivity, by positivity, ?_⟩
  intro b hb m hm a ha d hd ν hν x z hz
  have hp := hp₀.trans_le hb.1
  let u := z / costScale μ b hm
  have hu₀ : 0 ≤ u := div_nonneg hz (costScale_pos hμ hp hm).le
  have hl : Real.exp (1/4) * Real.exp (-u/48) ≤
      Real.exp (1/4) * Real.exp (-c'*u) := by
    apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
    rw [Real.exp_le_exp]
    linarith only [mul_le_mul_of_nonneg_right (show c' ≤ 1/48 from min_le_right ..) hu₀]
  have hh : 12*restBound * Real.exp (-c*u) ≤ 12*restBound * Real.exp (-c'*u) := by
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg (min_le_left ..)) hu₀)
  have ha' := (lowScore_tail hμ hp hν x ha hz).trans hl
  have hd' := (lowScore_tail hμ hp hν x hd hz).trans hl
  have hu' := (upperScore_deviation hμ hp hν x hm hc z).trans
    (((hu b hb hm le_rfl).1 0 u hu₀).trans hh)
  rw [add_mul,add_mul]
  refine le_trans (measureReal_mono ?_) ((measureReal_union_le _ _).trans
    (add_le_add ha' ((measureReal_union_le _ _).trans (add_le_add hd' hu'))))
  intro s hs
  by_cases h₁ : lowScore b (price μ b) hm 0 a z (shift x s)
  · by_cases h₂ : lowScore b (price μ b) hm 0 d z (shift x s)
    · exact Or.inr (Or.inr (fun h => hs ⟨h₁,h₂,h⟩))
    exact Or.inr (Or.inl h₂)
  exact Or.inl h₁

end LPP.Slab
