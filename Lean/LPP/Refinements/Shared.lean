module

public import LPP.Refinements.Law
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A common measure from the admissible interval of the scalar threshold -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

/-- The prefix law has already been restricted to successful full prefixes.
It may include independent auxiliary randomness. The reference densities
can vary with the prefix and the threshold, but are shared by both reports. -/
structure Prefix (Ω : Type*) [MeasurableSpace Ω] where
  law : Measure Ω
  finite : IsFiniteMeasure law
  m : Ω → ℝ
  measurable_m : Measurable m
  values : Ω × ℝ → Pair
  measurable_values : Measurable values

namespace Prefix

variable {Ω : Type*} [MeasurableSpace Ω] (P : Prefix Ω)
attribute [instance] Prefix.finite

def band (δ : ℝ) : Set (Ω × ℝ) :=
  {w | w.2 ∈ Ioc (P.m w.1 - δ) (P.m w.1)}

theorem measurable_band (δ : ℝ) : MeasurableSet (P.band δ) :=
  (measurableSet_lt ((P.measurable_m.comp measurable_fst).sub_const δ) measurable_snd).inter
    (measurableSet_le measurable_snd (P.measurable_m.comp measurable_fst))

def shared (δ : ℝ) : Measure Pair :=
  ((P.law.prod volume).restrict (P.band δ)).map P.values

theorem shared_mass (δ : ℝ) : P.shared δ univ = ENNReal.ofReal δ * P.law univ := by
  rw [shared,Measure.map_apply P.measurable_values MeasurableSet.univ,preimage_univ,
    Measure.restrict_apply_univ,Measure.prod_apply (P.measurable_band δ)]
  calc
    _ = ∫⁻ _ : Ω, ENNReal.ofReal δ ∂P.law := by
      refine lintegral_congr fun u => ?_
      change volume (Ioc (P.m u - δ) (P.m u)) = _
      rw [Real.volume_Ioc,sub_sub_cancel]
    _ = _ := lintegral_const _

theorem shared_test (δ : ℝ) {φ : Pair → ℝ≥0∞} (hφ : Measurable φ) :
    ∫⁻ x, φ x ∂P.shared δ =
      ∫⁻ u, ∫⁻ q in Ioc (P.m u - δ) (P.m u), φ (P.values (u,q)) ∂volume ∂P.law := by
  rw [shared,lintegral_map hφ P.measurable_values,← lintegral_indicator (P.measurable_band δ)]
  erw [lintegral_prod _ ((hφ.comp P.measurable_values).indicator (P.measurable_band δ)).aemeasurable]
  refine lintegral_congr fun u => ?_
  rw [← lintegral_indicator measurableSet_Ioc]
  refine lintegral_congr fun q => ?_
  by_cases h : q ∈ Ioc (P.m u - δ) (P.m u)
  · exact (indicator_of_mem (show (u,q) ∈ P.band δ from h) _).trans (indicator_of_mem h (fun t => φ (P.values (u,t)))).symm
  exact (indicator_of_notMem (show (u,q) ∉ P.band δ from h) _).trans (indicator_of_notMem h (fun t => φ (P.values (u,t)))).symm

end Prefix

end LPP.Refinements
