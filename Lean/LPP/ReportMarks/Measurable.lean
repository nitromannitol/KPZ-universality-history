module

public import LPP.ReportMarks.Basic

/-! # Measurability of the two terminal observations -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.ReportMarks
open Profile BlockDensity

variable (μ : Measure ℝ) (t₀ t i : ℤ) (k : ℕ) (o : Site)

@[fun_prop] theorem measurable_rows : Measurable (rows t) := by
  unfold rows
  fun_prop

@[fun_prop] theorem measurable_row : Measurable (row t₀ t) :=
  measurable_Qs_comp (measurable_rows t₀) measurable_fst _

@[fun_prop] theorem measurable_station : Measurable (station t₀ t i) :=
  measurable_ancestor_comp (measurable_rows t) (measurable_row t₀ t) _ i

theorem measurableSet_meeting : MeasurableSet {z | meeting t₀ k o z} := by
  simp only [meeting,ofPred_and]
  have hc (P : Prop) : MeasurableSet {_z : Data | P} := by by_cases h : P <;> simp [h]
  refine (hc _).inter ((hc _).inter
    ((measurableSet_eq_fun (measurable_station t₀ (layer o) 0) measurable_const).inter
      ((measurableSet_eq_fun (measurable_station t₀ (layer o) k) measurable_const).inter ?_)))
  rw [ofPred_forall]
  refine MeasurableSet.iInter fun s => ?_
  rw [ofPred_forall]
  exact MeasurableSet.iInter fun _ =>
    (measurableSet_eq_fun (measurable_station t₀ s 0) (measurable_station t₀ s k)).compl

@[fun_prop] theorem measurable_ordinaryDiff : Measurable (ordinaryDiff t₀ k) := by
  unfold ordinaryDiff
  fun_prop

@[fun_prop] theorem measurable_marks : Measurable (marks μ o) :=
  ((monotone_cdf μ).measurable.comp ((measurable_pi_apply o).comp measurable_snd)).prodMk
    ((monotone_cdf μ).measurable.comp ((measurable_pi_apply (right o)).comp measurable_snd))

@[fun_prop] theorem measurable_markedRow : Measurable (markedRow μ t₀ o) := by
  refine Measurable.of_eval fun i => ?_
  simp only [markedRow,marked,base]
  split_ifs <;> fun_prop


@[fun_prop] theorem measurable_markedStation (j : ℤ) :
    Measurable (markedStation μ t₀ o j) :=
  measurable_ancestor_comp (measurable_rows _) (measurable_markedRow μ t₀ o) _ j

theorem measurableSet_success : MeasurableSet {z | success μ t₀ k o z} :=
  (measurableSet_eq_fun (measurable_markedStation μ t₀ o 0) measurable_const).inter
    (measurableSet_eq_fun (measurable_markedStation μ t₀ o k) measurable_const)

@[fun_prop] theorem measurable_output : Measurable (output μ t₀ o) :=
  measurable_Qs_comp (measurable_rows _) (measurable_markedRow μ t₀ o) _

@[fun_prop] theorem measurable_markedDiff : Measurable (markedDiff μ t₀ k o) := by
  unfold markedDiff
  fun_prop

variable {μ} [IsProbabilityMeasure μ]

theorem measurable_weight (hμ : ConditionB μ) (o : Site) : Measurable (weight μ o) :=
  ((KF_continuous hμ).measurable.comp (measurable_marks μ o)).ennreal_ofReal

theorem measurable_sourcePayoff (hμ : ConditionB μ) (u : ℤ) (m : ℕ) (a : Site)
    {E : Set ℝ} (hE : MeasurableSet E) : Measurable (sourcePayoff μ u m a E) :=
  (measurable_weight hμ a).indicator
    ((measurableSet_success ..).inter (hE.preimage (measurable_markedDiff ..)))

end LPP.ReportMarks

