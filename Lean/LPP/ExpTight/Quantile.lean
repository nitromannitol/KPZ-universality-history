module

public import LPP.ExpTight.Cdf
import Mathlib.MeasureTheory.Measure.Continuity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # From a tight central quantile to the first moment of the negative part -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ExpTight
open Landscape Layer TightGrid FieldLimit Burke

variable {ν : ProbabilityMeasure Landscape.Field} {h m y ε : ℝ} {n : ℕ} {j : ℕ → ℤ}

open LowerTail

/-- This uses only finiteness of the limit on the coupled space. -/
theorem central_window (hi : DV.Input ν) (hh : 0 < h)
    (hj : Tendsto (fun n => coord n h (j n)) atTop (𝓝 y)) :
    ∃ B : ℝ, 0 < B ∧ ∀ᶠ n in atTop,
      3/4 ≤ (iid DV.weights).real {ω | |score n h (j n) ω| < B} := by
  obtain ⟨P,hp⟩ := hi
  let G (k : ℕ) := {z : DV.Sample | ∀ n ≥ k, |score n h (j n) (z.1 n)| < (k:ℝ)}
  have hm : Monotone G := by
    intro k l hkl z hz n hn
    exact (hz n (hkl.trans hn)).trans_le (Nat.cast_le.mpr hkl)
  have hu : ∀ᵐ z ∂(P : Measure DV.Sample), z ∈ ⋃ k, G k := by
    filter_upwards [hp.convergence] with z hz
    obtain ⟨b,hb⟩ := exists_nat_gt |z.2 (atTimes hh (0,y))|
    obtain ⟨k,hk⟩ := eventually_atTop.1 ((tendsto_score hh hj hz).abs.eventually
      (gt_mem_nhds hb))
    exact mem_iUnion.2 ⟨max k b, fun n hn =>
      (hk n ((le_max_left _ _).trans hn)).trans_le (Nat.cast_le.mpr (le_max_right _ _))⟩
  have ht : Tendsto (fun k => (P : Measure DV.Sample).real (G k)) atTop
      (𝓝 ((P : Measure DV.Sample).real (⋃ k, G k))) :=
    (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp (tendsto_measure_iUnion_atTop hm)
  have heq : (⋃ k, G k) =ᵐ[(P : Measure DV.Sample)] Set.univ := ae_eq_univ.mpr hu
  rw [measureReal_congr heq,probReal_univ] at ht
  obtain ⟨k,hk,hk'⟩ := ((eventually_gt_atTop 0).and
    (ht.eventually (lt_mem_nhds (show (3:ℝ)/4 < 1 by norm_num)))).exists
  refine ⟨k,Nat.cast_pos.mpr hk,?_⟩
  filter_upwards [eventually_ge_atTop k] with n hn
  have he : MeasurableSet {ω | |score n h (j n) ω| < (k:ℝ)} :=
    measurableSet_lt (continuous_score ..).abs.measurable measurable_const
  have hw : Measurable (fun z : DV.Sample => z.1 n) := (measurable_pi_apply _).comp measurable_fst
  rw [← hp.environment n,map_measureReal_apply hw he]
  exact (le_of_lt hk').trans (measureReal_mono fun z hz => hz n hn)

theorem negative_moment {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {X : Ω → ℝ} {B : ℝ} (hc : CDFLogConcave μ X)
    (hi : Integrable X μ) (hm : Measurable X) (hb : 0 < B)
    (hw : 3/4 ≤ μ.real {ω | |X ω| < B}) :
    (∫ ω, max (-X ω) 0 ∂μ) ≤ 2*B := by
  have hlo : μ.real {ω | X ω ≤ -B} ≤ 1/4 := by
    have hs : {ω | X ω ≤ -B} ⊆ {ω | |X ω| < B}ᶜ :=
      fun ω h h' => (abs_lt.mp (show |X ω| < B from h')).1.not_ge h
    have h := measureReal_mono (μ := μ) hs
    have hm' : MeasurableSet {ω | |X ω| < B} :=
      measurableSet_lt (continuous_abs.measurable.comp hm) measurable_const
    rw [probReal_compl_eq_one_sub hm'] at h
    linarith
  have hhi : 3/4 ≤ μ.real {ω | X ω ≤ B} :=
    hw.trans (measureReal_mono fun ω h => (abs_lt.mp (show |X ω| < B from h)).2.le)
  have hu := hc.overshoot hi (show -B < B by linarith) (by norm_num : (0:ℝ)<1/2) (by linarith)
  have he : Integrable (fun ω => max (-B-X ω) 0) μ :=
    ((integrable_const _).sub hi).sup (integrable_const _)
  calc
    _ ≤ ∫ ω, B + max (-B-X ω) 0 ∂μ := by
      refine integral_mono (hi.neg.sup (integrable_const _)) ((integrable_const _).add he) ?_
      intro ω
      exact max_le (by linarith only [le_max_left (-B-X ω) 0])
        (add_nonneg hb.le (le_max_right _ _))
    _ ≤ _ := by
      rw [integral_add (integrable_const B) he,integral_const,probReal_univ,one_smul]
      linarith only [hu,mul_le_mul_of_nonneg_right hlo hb.le]

theorem neg_bound (hi : DV.Input ν) (hh : 0 < h)
    (hj : Tendsto (fun n => coord n h (j n)) atTop (𝓝 y)) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n in atTop,
      Integrable (score n h (j n)) (iid DV.weights) ∧
      (∫ ω, max (-score n h (j n) ω) 0 ∂iid DV.weights) ≤ C := by
  obtain ⟨B,hb,hw⟩ := central_window hi hh hj
  refine ⟨2*B,by positivity,?_⟩
  filter_upwards [eventually_gt_atTop 0,feasible hh hj,hw] with n hn ha hw
  have hs := integrable_score ha.1 ha.2
  exact ⟨hs,negative_moment (score_cdf hn ha.1 ha.2) hs (continuous_score ..).measurable hb hw⟩

end LPP.ExpTight
