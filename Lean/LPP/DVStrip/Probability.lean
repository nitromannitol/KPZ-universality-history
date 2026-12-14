module

public import LPP.DVStrip.Compact
public import LPP.LandscapeBounds.Exposure
import Mathlib.MeasureTheory.Measure.Continuity

/-! # From the coupled limsup event to a uniform eventual failure bound -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.DVStrip
open Landscape Layer TightGrid FieldLimit StripLaw StripGrid LimitCut

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h r y x z t : ℝ} {N : ℕ} {a b w i : Site} {ω η : Site → ℝ}

open LandscapeBounds

theorem eventual_bound {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
    {E : ℕ → Set Ω} (hm : ∀ n, MeasurableSet (E n)) {S : Set Ω} {b : ℝ}
    (hs : ∀ᵐ w ∂μ, (∃ᶠ n in atTop, w ∈ E n) → w ∈ S)
    (hb : μ.real S < b) : ∀ᶠ n in atTop, μ.real (E n) ≤ b := by
  let G (n : ℕ) := ⋃ k ≥ n, E k
  have hG (n : ℕ) : MeasurableSet (G n) :=
    MeasurableSet.iUnion fun _ => MeasurableSet.iUnion fun _ => hm _
  have ha : Antitone G := by
    intro n m hnm w hw
    obtain ⟨k,hk,h⟩ := mem_iUnion₂.mp hw
    exact mem_iUnion₂.mpr ⟨k,hnm.trans hk,h⟩
  have ht : Tendsto (fun n => μ.real (G n)) atTop (𝓝 (μ.real (⋂ n, G n))) :=
    (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp
      (tendsto_measure_iInter_atTop (fun n => (hG n).nullMeasurableSet) ha
        ⟨0,measure_ne_top _ _⟩)
  have hu : μ.real (⋂ n, G n) ≤ μ.real S := by
    apply ENNReal.toReal_mono (measure_ne_top _ _)
    refine measure_mono_ae ?_
    filter_upwards [hs] with w hw
    intro h
    apply hw
    rw [frequently_atTop]
    intro n
    obtain ⟨k,hk,he⟩ := mem_iUnion₂.mp (mem_iInter.mp h n)
    exact ⟨k,hk,he⟩
  filter_upwards [ht.eventually (gt_mem_nhds (hu.trans_lt hb))] with n hn
  have hi : E n ⊆ G n := fun _ h => mem_iUnion₂.mpr ⟨n,le_rfl,h⟩
  exact (measureReal_mono hi).trans hn.le

variable {P : ProbabilityMeasure DV.Sample}

theorem bad_bound (hp : DV.Coupled ν P) (hb : Bounds ν)
    (hh : 0 < h) (hr : 1 ≤ r) {d : ℝ}
    (hd : (ν : Measure Landscape.Field).real ((FieldLimit.shift 0 y) ⁻¹' LandscapeBounds.exit r) < d) :
    ∀ᶠ n in atTop, (iid DV.weights).real (bad n h r y) ≤ d := by
  let E (n : ℕ) := (fun p : DV.Sample => p.1 n) ⁻¹' bad n h r y
  let S := (FieldLimit.shift 0 y) ⁻¹' LandscapeBounds.exit r
  have hm (n : ℕ) : Measurable (fun p : DV.Sample => p.1 n) :=
    (measurable_pi_apply _).comp measurable_fst
  have he (n : ℕ) : MeasurableSet (E n) := hm n (measurableSet_bad ..)
  have hv : MeasurableSet S :=
    (FieldLimit.continuous_shift ..).measurable (measurableSet_exit r)
  have hs : ∀ᵐ w ∂(P : Measure DV.Sample), (∃ᶠ n in atTop, w ∈ E n) →
      w ∈ Prod.snd ⁻¹' (rescale hh ⁻¹' S) :=
    hp.convergence.mono fun _ hc => exit_of_frequently_bad hc hh hr
  have hu : (P : Measure DV.Sample).real (Prod.snd ⁻¹' (rescale hh ⁻¹' S)) < d := by
    have hmap := congrArg ProbabilityMeasure.toMeasure (hb.scale hh)
    rw [ProbabilityMeasure.toMeasure_map] at hmap
    rw [← map_measureReal_apply measurable_snd ((continuous_rescale hh).measurable hv),
      hp.landscape,← map_measureReal_apply (continuous_rescale hh).measurable hv,hmap]
    exact hd
  filter_upwards [eventual_bound he hs hu] with n hn
  rw [← hp.environment n,map_measureReal_apply (hm n) (measurableSet_bad ..)]
  exact hn

end LPP.DVStrip
