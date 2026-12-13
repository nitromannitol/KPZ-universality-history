module

public import LPP.Overlap.Common
public import Mathlib.Probability.Kernel.Disintegration.StandardBorel
public import Mathlib.Probability.Kernel.Composition.Lemmas

/-!
# Sampling refined reports conditional on the two statistics

Proved for the conditional sampling step on pp. 132–133 of the 173-page
manuscript. Each ordinary kernel gives the joint law of a statistic in `E`
and a refined report. The statistic in the application is the pair of new
densities. The two experiments may have different report spaces.

After the trial on the statistics, the conditional kernels sample the reports
independently. The lifted trial has the prescribed joint marginal laws. Its
failed part is absolutely continuous with respect to the product of these
laws at every history.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal MeasureTheory ProbabilityTheory

noncomputable section

namespace LPP.Overlap

section Parallel

variable {X Y R S : Type*} [MeasurableSpace X] [MeasurableSpace Y]
  [MeasurableSpace R] [MeasurableSpace S]
  (K : Kernel X R) (L : Kernel Y S) [IsMarkovKernel K] [IsMarkovKernel L]

private theorem parallel_fst (μ : Measure (X × Y)) :
    ((K ∥ₖ L) ∘ₘ μ).fst = K ∘ₘ μ.fst := by
  ext s hs
  rw [Measure.fst_apply hs, Measure.bind_apply (measurable_fst hs) (Kernel.aemeasurable _),
    Measure.bind_apply hs K.aemeasurable, Measure.fst,
    lintegral_map (K.measurable_coe hs) measurable_fst]
  refine lintegral_congr fun p ↦ ?_
  rw [← Measure.fst_apply hs, Kernel.parallelComp_apply, Measure.fst_prod]

private theorem parallel_snd (μ : Measure (X × Y)) :
    ((K ∥ₖ L) ∘ₘ μ).snd = L ∘ₘ μ.snd := by
  ext s hs
  rw [Measure.snd_apply hs, Measure.bind_apply (measurable_snd hs) (Kernel.aemeasurable _),
    Measure.bind_apply hs L.aemeasurable, Measure.snd,
    lintegral_map (L.measurable_coe hs) measurable_snd]
  refine lintegral_congr fun p ↦ ?_
  rw [← Measure.snd_apply hs, Kernel.parallelComp_apply, Measure.snd_prod]

private theorem parallel_prod (μ : Measure X) (ν : Measure Y) [SFinite μ] [SFinite ν] :
    (K ∥ₖ L) ∘ₘ (μ.prod ν) = (K ∘ₘ μ).prod (L ∘ₘ ν) := by
  rw [Measure.prod_comp_right, Measure.prod_comp_left, Measure.comp_assoc,
    Kernel.id_parallelComp_comp_parallelComp_id]

end Parallel

variable {H E R S : Type*} [MeasurableSpace H] [MeasurableSpace E]
  [MeasurableSpace R] [MeasurableSpace S]
  [MeasurableSpace.CountableOrCountablyGenerated H E]
  [StandardBorelSpace R] [Nonempty R] [StandardBorelSpace S] [Nonempty S]
  (κ : Kernel H (E × R)) (η : Kernel H (E × S)) [IsMarkovKernel κ] [IsMarkovKernel η]

/-- Keep the given statistic and draw a report from its ordinary conditional law. -/
def restore : Kernel (H × E) (E × R) :=
  Kernel.deterministic Prod.snd measurable_snd ×ₖ κ.condKernel

instance : IsMarkovKernel (restore κ) := by unfold restore; infer_instance

theorem restore_sectR (h : H) :
    (restore κ).sectR h = Kernel.id ×ₖ κ.condKernel.sectR h := by
  ext x : 1
  rw [Kernel.sectR_apply, restore, Kernel.prod_apply, Kernel.prod_apply,
    Kernel.deterministic_apply, Kernel.id_apply, Kernel.sectR_apply]

theorem restore_comp (h : H) : (restore κ).sectR h ∘ₘ κ.fst h = κ h := by
  rw [restore_sectR, ← Measure.compProd_eq_comp_prod, ← Kernel.compProd_apply_eq_compProd_sectR,
    Kernel.disintegrate]

/-- Extend a joint kernel on the statistics using independent conditional
draws of the two reports, given the history and statistics. -/
def liftReports (τ : Kernel H (E × E)) : Kernel H ((E × R) × (E × S)) :=
  ((restore κ ∥ₖ restore η).comap
    (fun p : H × E × E ↦ ((p.1, p.2.1), (p.1, p.2.2))) (by fun_prop)) ∘ₖ
    (Kernel.id ×ₖ τ)

instance (τ : Kernel H (E × E)) [IsMarkovKernel τ] :
    IsMarkovKernel (liftReports κ η τ) := by unfold liftReports; infer_instance

theorem liftReports_apply (τ : Kernel H (E × E)) [IsSFiniteKernel τ] (h : H) :
    liftReports κ η τ h =
      ((restore κ).sectR h ∥ₖ (restore η).sectR h) ∘ₘ τ h := by
  ext s hs
  rw [liftReports, Kernel.comp_apply' _ _ _ hs,
    Kernel.lintegral_id_prod (Kernel.measurable_coe _ hs),
    Measure.bind_apply hs (Kernel.aemeasurable _)]
  refine lintegral_congr fun p ↦ ?_
  rw [Kernel.comap_apply, Kernel.parallelComp_apply, Kernel.parallelComp_apply,
    Kernel.sectR_apply, Kernel.sectR_apply]

/-- Reading the statistics after lifting recovers their entire joint law. -/
theorem liftReports_statistics (τ : Kernel H (E × E)) [IsSFiniteKernel τ] (h : H) :
    (liftReports κ η τ h).map (Prod.map Prod.fst Prod.fst) = τ h := by
  have hmap : (((restore κ).sectR h ∥ₖ (restore η).sectR h).map
      (Prod.map Prod.fst Prod.fst)) = Kernel.id := by
    ext p : 1
    rw [Kernel.map_apply _ (measurable_fst.prodMap measurable_fst),
      Kernel.parallelComp_apply, ← Measure.map_prod_map _ _ measurable_fst measurable_fst,
      ← Kernel.fst_apply, ← Kernel.fst_apply, restore_sectR, restore_sectR,
      Kernel.fst_prod, Kernel.fst_prod, Kernel.id_apply, Kernel.id_apply,
      Measure.dirac_prod_dirac, Kernel.id_apply]
  rw [liftReports_apply, Measure.map_comp _ _ (measurable_fst.prodMap measurable_fst),
    hmap, Measure.id_comp]

/-- A complete trial on refined reports including their statistics. -/
def reportTrial : Kernel H ((E × R) × (E × S)) :=
  liftReports κ η (trial κ.fst η.fst)

instance : IsMarkovKernel (reportTrial κ η) := by unfold reportTrial; infer_instance

theorem reportTrial_fst (h : H) : (reportTrial κ η h).fst = κ h := by
  rw [reportTrial, liftReports_apply, parallel_fst, trial_fst, restore_comp]

theorem reportTrial_snd (h : H) : (reportTrial κ η h).snd = η h := by
  rw [reportTrial, liftReports_apply, parallel_snd, trial_snd, restore_comp]

theorem reportTrial_agree [MeasurableEq E] (h : H) :
    reportTrial κ η h {p | p.1.1 = p.2.1} = common κ.fst η.fst h univ := by
  rw [← trial_diagonal, ← liftReports_statistics κ η (trial κ.fst η.fst) h,
    Measure.map_apply (measurable_fst.prodMap measurable_fst) measurableSet_diagonal]
  rfl

theorem lifted_failure_absolutelyContinuous (h : H) :
    liftReports κ η (failure κ.fst η.fst) h ≪ (κ h).prod (η h) := by
  rw [liftReports_apply]
  have hac := (failure_absolutelyContinuous κ.fst η.fst h).comp_right
    ((restore κ).sectR h ∥ₖ (restore η).sectR h)
  rwa [parallel_prod, restore_comp, restore_comp] at hac

theorem liftReports_add (τ υ : Kernel H (E × E)) [IsSFiniteKernel τ] [IsSFiniteKernel υ] :
    liftReports κ η (τ + υ) = liftReports κ η τ + liftReports κ η υ := by
  ext h : 1
  rw [add_apply, liftReports_apply, liftReports_apply, liftReports_apply, add_apply,
    Measure.comp_add]

/-- A mismatch of the two statistics selects exactly the residual branch. -/
theorem reportTrial_restrict_disagree [MeasurableEq E] (h : H) :
    (reportTrial κ η h).restrict {p | p.1.1 ≠ p.2.1} =
      liftReports κ η (failure κ.fst η.fst) h := by
  let σ := (common κ.fst η.fst).map (fun x ↦ (x, x))
  let τ := failure κ.fst η.fst
  let A : Set ((E × R) × (E × S)) := {p | p.1.1 = p.2.1}
  have hσ : liftReports κ η σ h Aᶜ = 0 := by
    change liftReports κ η σ h (Prod.map Prod.fst Prod.fst ⁻¹' (diagonal E)ᶜ) = 0
    rw [← Measure.map_apply (measurable_fst.prodMap measurable_fst) measurableSet_diagonal.compl,
      liftReports_statistics, Kernel.map_apply' _ (measurable_id'.prodMk measurable_id')
        _ measurableSet_diagonal.compl]
    simp [diagonal]
  have hτ : liftReports κ η τ h A = 0 := by
    change liftReports κ η τ h (Prod.map Prod.fst Prod.fst ⁻¹' diagonal E) = 0
    rw [← Measure.map_apply (measurable_fst.prodMap measurable_fst) measurableSet_diagonal,
      liftReports_statistics, failure_diagonal]
  change (liftReports κ η (σ + τ) h).restrict Aᶜ = liftReports κ η τ h
  rw [liftReports_add, add_apply, Measure.restrict_add, Measure.restrict_eq_zero.mpr hσ,
    zero_add]
  exact Measure.restrict_eq_self_of_ae_mem (measure_eq_zero_iff_ae_notMem.mp hτ)

/-- The joint law on histories with no success remains absolutely continuous
through a single trial, as required to use the almost-everywhere overlap bound. -/
theorem reportTrial_disagree_absolutelyContinuous [MeasurableEq E] (h : H) :
    (reportTrial κ η h).restrict {p | p.1.1 ≠ p.2.1} ≪ (κ h).prod (η h) := by
  rw [reportTrial_restrict_disagree]
  exact lifted_failure_absolutelyContinuous κ η h

end LPP.Overlap
