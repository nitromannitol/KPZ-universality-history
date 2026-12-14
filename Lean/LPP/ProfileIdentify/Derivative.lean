module

public import LPP.ProfileIdentify.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! # Recovering closed lower-rectangle probabilities at every threshold -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ProfileIdentify

variable {ι : Type} [Fintype ι] [Nonempty ι]
  {P Q : Law} {u : ℝ} {x b : ι → ℝ}

def box (x b : ι → ℝ) : Set Curve := {M | ∀ i, M (x i) ≤ b i}

omit [Nonempty ι] in
theorem measurableSet_box (x b : ι → ℝ) : MeasurableSet (box x b) := by
  simp only [box,ofPred_forall]
  exact MeasurableSet.iInter fun i =>
    measurableSet_le (ContinuousMap.measurable_eval (x i)) measurable_const

theorem quotient_tendsto (x b : ι → ℝ) (M : Curve) :
    Tendsto (fun u => probe x b u M / u) (𝓝[>] 0)
      (𝓝 ((box x b).indicator (fun _ => (1:ℝ)) M)) := by
  refine tendsto_const_nhds.congr' ?_
  by_cases he : bare x b M ≤ 0
  · have hm : M ∈ box x b := (bare_le_zero ..).mp he
    filter_upwards [self_mem_nhdsWithin] with u hu
    change 0 < u at hu
    rw [indicator_of_mem hm,probe,pay,pay,max_eq_left (he.trans hu.le),max_eq_left he,
      sub_zero,div_self hu.ne']
  have hm : M ∉ box x b := fun h => he ((bare_le_zero ..).mpr h)
  have hp := not_le.mp he
  filter_upwards [mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hp)] with u hu
  rw [indicator_of_notMem hm,probe,pay,pay,max_eq_right hu.le,max_eq_right hp.le,
    sub_self,zero_div]

theorem mean_quotient_tendsto (P : Law) (x b : ι → ℝ) :
    Tendsto (fun u => (∫ M, probe x b u M ∂(P : Measure Curve)) / u) (𝓝[>] 0)
      (𝓝 ((P : Measure Curve).real (box x b))) := by
  simp_rw [← integral_div,← integral_indicator_one (measurableSet_box x b)]
  refine tendsto_integral_filter_of_dominated_convergence (fun _ => 1) ?_ ?_
    (integrable_const _) (ae_of_all _ (quotient_tendsto x b))
  · filter_upwards [self_mem_nhdsWithin] with u hu
    change 0 < u at hu
    exact ((integrable_probe P x b hu.le).div_const u).aestronglyMeasurable
  filter_upwards [self_mem_nhdsWithin] with u hu
  change 0 < u at hu
  refine ae_of_all _ fun M => ?_
  rw [Real.norm_eq_abs,abs_div,abs_of_pos hu,abs_of_nonneg (probe_le x b M hu.le).1,
    div_le_one hu]
  exact (probe_le x b M hu.le).2

theorem box_eq_of_probe (he : ∀ u : ℝ, 0 < u →
    (∫ M, probe x b u M ∂(P : Measure Curve)) = ∫ M, probe x b u M ∂(Q : Measure Curve)) :
    (P : Measure Curve) (box x b) = (Q : Measure Curve) (box x b) := by
  have h : (P : Measure Curve).real (box x b) = (Q : Measure Curve).real (box x b) := by
    refine tendsto_nhds_unique ((mean_quotient_tendsto P x b).congr' ?_)
      (mean_quotient_tendsto Q x b)
    filter_upwards [self_mem_nhdsWithin] with u hu
    rw [he u hu]
  exact (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _) (measure_ne_top _ _)).mp h

end LPP.ProfileIdentify
