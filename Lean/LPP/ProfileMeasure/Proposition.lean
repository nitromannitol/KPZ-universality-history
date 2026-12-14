module

public import LPP.ProfileMeasure.Invariant
public import LPP.ProfileMeasure.Reversal
public import LPP.Landscape.Equilibrium
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The Brownian profile measure is invariant under both transitions -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

open Landscape (T3)

theorem linear_bound (hW : IsBrownian W) : ∀ᵐ f ∂μ W, LinearBound f := by
  rw [μ,ae_map_iff measurable_sample.aemeasurable measurableSet_linearBound]
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae (ae_sublinear hW)] with z hz
  obtain ⟨C,hC,hf⟩ := hz.input_bound 0
  refine ⟨C+|z.2|,by positivity,fun x => ?_⟩
  rw [sample,add_apply]
  exact (abs_add_le ..).trans (by linarith only [hf x,mul_nonneg (abs_nonneg z.2) (abs_nonneg x)])

theorem joint_snd (hT : T3 ν) (hW : IsBrownian W) (h : ℝ) :
    MeasurePreserving Prod.snd (joint W ν h) (μ W) := by
  by_cases hh : 0 < h
  · have he := hT.forward hW hh 0
    exact joint_snd_of_increments hh he.localized he.stationary
  refine ⟨measurable_snd,?_⟩
  rw [joint,Measure.map_map measurable_snd (measurable_pair _)]
  have he : Prod.snd ∘ pair h = Prod.fst := by
    funext p
    simp [pair,evolve,hh]
  rw [he]
  exact (measurePreserving_fst (μ:=μ W) (ν:=(ν:Measure Landscape.Field))).map_eq

theorem evolution_preserving (hT : T3 ν) (hW : IsBrownian W) (h : ℝ) :
    MeasurePreserving (fun z : Curve × Landscape.Field => evolve h z.1 z.2)
      ((μ W).prod (ν:Measure Landscape.Field)) (μ W) :=
  evolution_preserving_of_snd (joint_snd hT hW h)

theorem lintegral_transition (hT : T3 ν) (hW : IsBrownian W) (h : ℝ) (hG : Measurable G) :
    (∫⁻ f, transition ν h G f ∂μ W) = ∫⁻ f, G f ∂μ W :=
  lintegral_transition_of_snd (joint_snd hT hW h) hG

theorem transpose_snd (hT : T3 ν) (hW : IsBrownian W) (hh : 0 < h) :
    MeasurePreserving Prod.snd (joint W (ν.map (transpose h)) h) (μ W) := by
  obtain ⟨hl,hi⟩ := hT.reverse hW hh
  have hp : MeasurePreserving (Prod.map id (transpose h))
      ((W:Measure Curve).prod (ν:Measure Landscape.Field))
      ((W:Measure Curve).prod (ν.map (transpose h):Measure Landscape.Field)) :=
    (MeasurePreserving.id _).prod ⟨(continuous_transpose h).measurable,rfl⟩
  apply joint_snd_of_increments hh
  · rw [← hp.map_eq]
    have hm : MeasurableSet {z : Curve × Landscape.Field | Localized hh (input 0 z.1) z.2} :=
      (measurableSet_localized hh).preimage
        (((continuous_input 0).measurable.comp measurable_fst).prodMk measurable_snd)
    exact (ae_map_iff hp.measurable.aemeasurable hm).mpr hl
  rw [← hp.map_eq,Measure.map_map (measurable_increments hh 0) hp.measurable]
  exact hi

theorem transpose_preserving (hT : T3 ν) (hW : IsBrownian W) (hh : 0 < h) :
    MeasurePreserving (fun z : Curve × Landscape.Field => evolve h z.1 (transpose h z.2))
      ((μ W).prod (ν:Measure Landscape.Field)) (μ W) := by
  let := sigmaFinite hW
  have hp : MeasurePreserving (Prod.map id (transpose h))
      ((μ W).prod (ν:Measure Landscape.Field))
      ((μ W).prod (ν.map (transpose h):Measure Landscape.Field)) :=
    (MeasurePreserving.id _).prod ⟨(continuous_transpose h).measurable,rfl⟩
  exact (evolution_preserving_of_snd (transpose_snd hT hW hh)).comp hp

theorem lintegral_transpose (hT : T3 ν) (hW : IsBrownian W) (hh : 0 < h) (hG : Measurable G) :
    (∫⁻ f, transition (ν.map (transpose h)) h G f ∂μ W) = ∫⁻ f, G f ∂μ W :=
  lintegral_transition_of_snd (transpose_snd hT hW hh) hG

end LPP.ProfileMeasure
