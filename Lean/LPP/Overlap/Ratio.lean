module

public import Mathlib.MeasureTheory.Measure.Decomposition.Lebesgue

/-!
# Report density ratios and the singular mass

Proved for the refinement identity (9.8), pp. 114–115 and the change of
measure on pp. 131–132 of the 173-page manuscript. For one fixed coarse
report, `M` is the reference law of the added data, `a` and `b` are the two
refined densities. The coarse masses `A` and `B` enter via (9.8).

The loss in one refinement is exactly the displaced mass on `{a = 0}`
divided by `A`. In particular the conditional comparison can be strict.
-/

@[expose] public section

open MeasureTheory Set
open scoped ENNReal MeasureTheory

noncomputable section

namespace LPP.Overlap

variable {E : Type*} [MeasurableSpace E] {M : Measure E} {a b : E → ℝ≥0∞}

/-- The displaced-to-ordinary ratio, set to zero wherever the ordinary
density vanishes. -/
def ratio (a b : E → ℝ≥0∞) : E → ℝ≥0∞ :=
  {x | a x = 0}ᶜ.indicator (fun x ↦ b x / a x)

@[fun_prop]
theorem measurable_ratio (ha : Measurable a) (hb : Measurable b) :
    Measurable (ratio a b) :=
  (hb.div ha).indicator (ha (measurableSet_singleton 0)).compl

theorem withDensity_ratio (ha : Measurable a) (hb : Measurable b)
    (hfin : ∀ᵐ x ∂M, a x < ∞) :
    (M.withDensity a).withDensity (ratio a b) =
      (M.withDensity b).restrict {x | a x = 0}ᶜ := by
  have ht : MeasurableSet {x | a x = 0} := ha (measurableSet_singleton 0)
  rw [← withDensity_mul M ha (measurable_ratio ha hb),
    restrict_withDensity ht.compl, ← withDensity_indicator ht.compl]
  refine withDensity_congr_ae ?_
  filter_upwards [hfin] with x hx
  by_cases hz : a x = 0
  · simp [ratio, hz]
  · simp [ratio, hz, ENNReal.mul_div_cancel hz hx.ne]

theorem density_decomposition (ha : Measurable a) (hb : Measurable b)
    (hfin : ∀ᵐ x ∂M, a x < ∞) :
    M.withDensity b = (M.withDensity b).restrict {x | a x = 0} +
      (M.withDensity a).withDensity (ratio a b) := by
  have ht : MeasurableSet {x | a x = 0} := ha (measurableSet_singleton 0)
  rw [withDensity_ratio ha hb hfin, Measure.restrict_add_restrict_compl ht]

theorem zero_density_mutuallySingular (M : Measure E) (ha : Measurable a) (b : E → ℝ≥0∞) :
    (M.withDensity b).restrict {x | a x = 0} ⟂ₘ M.withDensity a := by
  have ht : MeasurableSet {x | a x = 0} := ha (measurableSet_singleton 0)
  symm
  refine ⟨_, ht, ?_, ?_⟩
  · rw [withDensity_apply _ ht, lintegral_eq_zero_iff ha]
    exact (ae_restrict_mem ht).mono fun _ hx ↦ hx
  · rw [Measure.restrict_apply ht.compl, compl_inter_self, measure_empty]

theorem singularPart_eq_zero_density (ha : Measurable a) (hb : Measurable b)
    (hfin : ∀ᵐ x ∂M, a x < ∞) :
    (M.withDensity b).singularPart (M.withDensity a) =
      (M.withDensity b).restrict {x | a x = 0} :=
  (Measure.eq_singularPart (measurable_ratio ha hb)
    (zero_density_mutuallySingular M ha b) (density_decomposition ha hb hfin)).symm

theorem ratio_eq_rnDeriv (ha : Measurable a) (hb : Measurable b)
    (hfin : (∫⁻ x, a x ∂M) ≠ ∞) :
    ratio a b =ᵐ[M.withDensity a] (M.withDensity b).rnDeriv (M.withDensity a) := by
  have := isFiniteMeasure_withDensity hfin
  exact Measure.eq_rnDeriv (measurable_ratio ha hb) (zero_density_mutuallySingular M ha b)
    (density_decomposition ha hb (ae_lt_top ha hfin))

/-- The ordinary conditional law at a coarse report of mass `A`. -/
def refinementLaw (M : Measure E) (a : E → ℝ≥0∞) (A : ℝ≥0∞) : Measure E :=
  A⁻¹ • M.withDensity a

variable {A B : ℝ≥0∞}

theorem refinementLaw_eq_withDensity (M : Measure E) (ha : Measurable a) (A : ℝ≥0∞) :
    refinementLaw M a A = M.withDensity (fun x ↦ a x / A) := by
  simp_rw [ENNReal.div_eq_inv_mul]
  exact (withDensity_smul _ ha).symm

theorem refinementLaw_isProbabilityMeasure (hA : (∫⁻ x, a x ∂M) = A)
    (hpos : 0 < A) (hfin : A < ∞) : IsProbabilityMeasure (refinementLaw M a A) := by
  constructor
  rw [refinementLaw, smul_apply, smul_eq_mul, withDensity_apply _ .univ,
    setLIntegral_univ, hA, ENNReal.inv_mul_cancel hpos.ne' hfin.ne]

/-- Exact one-step loss, with both mass equalities from (9.8) explicit. -/
theorem refinement_ratio_add_loss (ha : Measurable a) (hb : Measurable b)
    (hA : (∫⁻ x, a x ∂M) = A) (hB : (∫⁻ x, b x ∂M) = B) (hfin : A < ∞) :
    (∫⁻ x, ratio a b x ∂refinementLaw M a A) + (∫⁻ x in {x | a x = 0}, b x ∂M) / A =
      B / A := by
  have ht : MeasurableSet {x | a x = 0} := ha (measurableSet_singleton 0)
  have h := density_decomposition ha hb (ae_lt_top ha (hA ▸ hfin.ne : (∫⁻ x, a x ∂M) ≠ ∞))
  have hm := congrArg (fun μ : Measure E ↦ μ univ) h
  simp only [add_apply, Measure.restrict_apply MeasurableSet.univ, univ_inter,
    withDensity_apply _ MeasurableSet.univ, setLIntegral_univ, withDensity_apply _ ht, hB] at hm
  rw [refinementLaw, lintegral_smul_measure, smul_eq_mul, ENNReal.div_eq_inv_mul,
    ENNReal.div_eq_inv_mul, ← mul_add, add_comm, ← hm]

/-- The one-step supermartingale inequality at a positive-mass coarse report. -/
theorem refinement_ratio_le (ha : Measurable a) (hb : Measurable b)
    (hA : (∫⁻ x, a x ∂M) = A) (hB : (∫⁻ x, b x ∂M) = B) (hpos : 0 < A) (hfin : A < ∞) :
    IsProbabilityMeasure (refinementLaw M a A) ∧
      (∫⁻ x, ratio a b x ∂refinementLaw M a A) ≤ B / A :=
  ⟨refinementLaw_isProbabilityMeasure hA hpos hfin,
    (self_le_add_right _ _).trans_eq (refinement_ratio_add_loss ha hb hA hB hfin)⟩

/-- Two refinements with disjoint supports give a strict drop from one to zero. -/
theorem strict_loss_example :
    ∃ (M : Measure Bool) (a b : Bool → ℝ≥0∞),
      Measurable a ∧ Measurable b ∧ (∫⁻ x, a x ∂M) = 1 ∧ (∫⁻ x, b x ∂M) = 1 ∧
      a true = 0 ∧ b true = 1 ∧ (∫⁻ x, ratio a b x ∂refinementLaw M a 1) = 0 := by
  let a : Bool → ℝ≥0∞ := fun x ↦ if x then 0 else 1
  let b : Bool → ℝ≥0∞ := fun x ↦ if x then 1 else 0
  have hz : ratio a b = 0 := by
    funext x
    cases x <;> simp [ratio, a, b]
  refine ⟨Measure.dirac false + Measure.dirac true, a, b,
    measurable_of_finite a, measurable_of_finite b, ?_, ?_, rfl, rfl, ?_⟩
  · simp [a, lintegral_add_measure]
  · simp [b, lintegral_add_measure]
  · simp [hz]

end LPP.Overlap
