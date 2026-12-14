module

public import LPP.Support.TailTests

/-!
# Integral estimates for the continuous extrapolation tests

On the input side only the probability of leaving the box is lost.
On the output side the test is at its floor below the target threshold.
These comparisons hold for every probability law, including laws with
atoms on the boundary of the box or at the threshold.
-/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.Support.Interpolation

variable {n : ℕ} (μ : Measure (Fin n → ℝ)) [IsProbabilityMeasure μ]
    {U : (Fin n → ℝ) → ℝ} {b δ R : ℝ}

theorem integrable_inside (hU : Continuous U) (hb : b ≤ 1) (δ R : ℝ) :
    Integrable (inside U b δ R) μ :=
  integrable_of_le_of_le (continuous_inside hU b δ R).aestronglyMeasurable
    (ae_of_all _ fun _ => (cap_mem hb _).1) (ae_of_all _ fun _ => (cap_mem hb _).2)
    (integrable_const b) (integrable_const 1)

theorem integrable_above (hU : Continuous U) (hb : b ≤ 1) (δ q : ℝ) :
    Integrable (above U b δ q) μ :=
  integrable_of_le_of_le (continuous_above hU b δ q).aestronglyMeasurable
    (ae_of_all _ fun _ => (cap_mem hb _).1) (ae_of_all _ fun _ => (cap_mem hb _).2)
    (integrable_const b) (integrable_const 1)

theorem inside_integral_lower (hU : Continuous U) (hb : b ∈ Ioc (0:ℝ) 1)
    (hδ : 0 < δ) (hR : 0 ≤ R) :
    μ.real {x | 0 < U x} - μ.real {x | ∃ i, R ≤ |x i|} ≤
      ∫ x, inside U b δ R x ∂μ := by
  let A := {x | 0 < U x}
  let B := {x : Fin n → ℝ | ∃ i, R ≤ |x i|}
  have ha : MeasurableSet A := measurableSet_lt measurable_const hU.measurable
  have he : MeasurableSet B := by
    simp only [B,ofPred_exists]
    exact MeasurableSet.iUnion fun i => measurableSet_le measurable_const
      (continuous_abs.measurable.comp (measurable_pi_apply i))
  have hl : μ.real A - μ.real B ≤ μ.real (A \ B) := by
    apply sub_le_iff_le_add.mpr
    refine (measureReal_mono ?_).trans (measureReal_union_le _ _)
    intro x hx
    by_cases h : x ∈ B
    · exact Or.inr h
    · exact Or.inl ⟨hx,h⟩
  refine hl.trans ?_
  rw [← integral_indicator_one (ha.diff he)]
  refine integral_mono ((integrable_const (1:ℝ)).indicator (ha.diff he))
    (integrable_inside μ hU hb.2 δ R) ?_
  intro x
  by_cases h : x ∈ A \ B
  · have hx : ∀ i, |x i| ≤ R := fun i => (not_le.mp fun hi => h.2 ⟨i,hi⟩).le
    rw [indicator_of_mem h,inside_eq_one hb.2 hδ hR hx (le_of_lt h.1)]
    exact le_rfl
  · rw [indicator_of_notMem h]
    exact hb.1.le.trans (cap_mem hb.2 _).1

theorem above_integral_upper (hU : Continuous U) (hb : b ∈ Ioc (0:ℝ) 1)
    (hδ : 0 < δ) (q : ℝ) :
    (∫ x, above U b δ q x ∂μ) ≤ b + μ.real {x | q < U x} := by
  let A := {x | q < U x}
  have ha : MeasurableSet A := measurableSet_lt measurable_const hU.measurable
  have hi : Integrable (A.indicator (1 : (Fin n → ℝ) → ℝ)) μ :=
    (integrable_const (1:ℝ)).indicator ha
  have h : (∫ x, above U b δ q x ∂μ) ≤ ∫ x, b + A.indicator 1 x ∂μ := by
    refine integral_mono (integrable_above μ hU hb.2 δ q) ((integrable_const b).add hi) ?_
    intro x
    change above U b δ q x ≤ b + A.indicator 1 x
    by_cases hx : x ∈ A
    · rw [indicator_of_mem hx]
      exact (cap_mem hb.2 _).2.trans (le_add_of_nonneg_left hb.1.le)
    · have hn := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (not_lt.mp hx)) hδ.le
      rw [indicator_of_notMem hx,add_zero,above,cap]
      exact max_le le_rfl ((min_le_right ..).trans (hn.trans hb.1.le))
  rw [integral_add (integrable_const b) hi, integral_const, probReal_univ,
    one_smul, integral_indicator_one ha] at h
  exact h

end LPP.Support.Interpolation
