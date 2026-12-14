module

public import LPP.ReportCoupling.Step

/-! # Integrating one parent bin over all its children -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Classical ENNReal MeasureTheory ProbabilityTheory

namespace LPP.ReportCoupling
open ReportGrid Reports ReportRatio ReportLaw ReportAges Refinements
open BlockDensity (ArrayEnv)
open ReportMarks (Data)
open Experiment

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {p g : Grid}
    {c d : Cell} {y : Report} {T : Report → ℝ≥0∞}

open Profile (pinnedLaw)

theorem integrate_children (hp : p.Valid) (hg : g.Valid) (hn : g.Nested p)
    (hc : Inside x.t₀ p c) (ht : Measurable T) (j : ℤ) :
    (∫⁻ z, (∫⁻ r, T r ∂step x p g ((false,c,j),z)) *
      score μ x.t₀ x.k (bin x.ℓ j) ordinary p c z
      ∂reference μ (pinnedLaw x.r.ν) x.t₀ (p.box c)) =
    ∑ d ∈ g.descendants p c, ∫⁻ y, T ((false,d,j),y) *
      score μ x.t₀ x.k (bin x.ℓ j) ordinary g d y
      ∂reference μ (pinnedLaw x.r.ν) x.t₀ (g.box d) := by
  let R := (pinnedLaw x.r.ν).prod (iid μ)
  let U := fun d (z : Data) => T ((false,d,j),z)
  let F := fun d z => U d (expose x.t₀ (g.box d) z) *
    total μ x.t₀ x.k (bin x.ℓ j) ordinary g d z
  have hm (d) : Measurable (U d) := ht.comp (measurable_const.prodMk measurable_id)
  have hf (d) : Measurable (F d) := ((hm d).comp (measurable_expose ..)).mul
    (measurable_total x.hμ (measurableSet_bin ..) ..)
  have hb : Measurable (fun z : Data => (∫⁻ r, T r ∂step x p g ((false,c,j),z)) *
      score μ x.t₀ x.k (bin x.ℓ j) ordinary p c z) :=
    ((ht.lintegral_kernel (κ:=step x p g)).comp
      (measurable_const.prodMk measurable_id)).mul
      (measurable_score x.hμ (measurableSet_bin ..) ..)
  unfold reference
  rw [lintegral_map hb (measurable_expose ..)]
  trans ∫⁻ z, mass μ (p.box c) (fun w => ∑ d ∈ g.descendants p c, F d w) z ∂R
  · refine lintegral_congr fun z => ?_
    erw [step_test x hp hg hn (y:=((false,c,j),expose x.t₀ (p.box c) z)) rfl hc T,
      raw_test x p g _ ht]
    erw [refine_test x.hμ hn hg hp (measurableSet_bin x.ℓ j) hc x.k ordinary z hm]
    unfold child finer
    simp only [coarsen (Subset.refl _)]
    rfl
  rw [integral_mass μ (pinnedLaw x.r.ν) _ (Finset.measurable_fun_sum _ (fun d _ => hf d)),
    lintegral_finsetSum _ (fun d _ => hf d)]
  exact Finset.sum_congr rfl fun d hd => score_density x.hμ (pinnedLaw x.r.ν) x.k
    (measurableSet_bin x.ℓ j) ordinary (child_inside hn.toRefines hg hp hd hc) (hm d)

end LPP.ReportCoupling
