module

public import LPP.ProfileMeasure.Spread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Stationarity after integrating over the initial height -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

theorem lintegral_add_const (hG : Measurable G) (f : Curve) (a : ℝ) :
    (∫⁻ c : ℝ, G (add (add f a) c)) = ∫⁻ c : ℝ, G (add f c) := by
  have hm : Measurable (fun c => G (add f c)) :=
    hG.comp (measurable_add.comp (measurable_const.prodMk measurable_id))
  refine Eq.trans ?_ ((measurePreserving_add_right volume a).lintegral_comp hm)
  refine lintegral_congr fun c => congrArg G ?_
  ext x
  simp only [add_apply]
  ring

theorem translate_preserving (W : ProbabilityMeasure Curve) (a : ℝ) :
    MeasurePreserving (fun f => add f a) (μ W) (μ W) := by
  have hm : Measurable (fun f => add f a) :=
    measurable_add.comp (measurable_id.prodMk measurable_const)
  refine ⟨hm,Measure.ext_of_lintegral _ fun G hG => ?_⟩
  have hm' : Measurable (fun f => G (add f a)) := hG.comp hm
  rw [lintegral_map hG hm,lintegral_μ' W hm',lintegral_μ' W hG]
  refine lintegral_congr fun w => ?_
  have hc : Measurable (fun c => G (add (input 0 w) c)) :=
    hG.comp (measurable_add.comp (measurable_const.prodMk measurable_id))
  refine Eq.trans ?_ ((measurePreserving_add_right volume a).lintegral_comp hc)
  refine lintegral_congr fun c => congrArg G ?_
  ext x
  simp only [add_apply,add_assoc]

theorem joint_snd_of_increments (hh : 0 < h)
    (hl : ∀ᵐ z ∂(W:Measure Curve).prod (ν:Measure Landscape.Field),
      Localized hh (input 0 z.1) z.2)
    (hi : ((W:Measure Curve).prod (ν:Measure Landscape.Field)).map (increments hh 0) =
      (W.map (input 0) : Measure Curve)) :
    MeasurePreserving Prod.snd (joint W ν h) (μ W) := by
  refine ⟨measurable_snd,Measure.ext_of_lintegral _ fun G hG => ?_⟩
  let J (f : Curve) := ∫⁻ c : ℝ, G (add f c)
  have hm : Measurable J := (hG.comp measurable_add).lintegral_prod_right'
  have hp : MeasurePreserving (increments hh 0)
      ((W:Measure Curve).prod (ν:Measure Landscape.Field)) (W.map (input 0) : Measure Curve) :=
    ⟨measurable_increments ..,hi⟩
  have hl' : (∫⁻ f, G f ∂μ W) =
      ∫⁻ z, J (increments hh 0 z) ∂(W:Measure Curve).prod (ν:Measure Landscape.Field) := by
    rw [hp.lintegral_comp hm,ProbabilityMeasure.toMeasure_map,
      lintegral_map hm (continuous_input 0).measurable,lintegral_μ' W hG]
  have hJ : Measurable (fun p : Pair => ∫⁻ c : ℝ, G (lifts (p,c)).2) := hm.comp measurable_snd
  have hs : Measurable (fun p : Pair => G p.2) := hG.comp measurable_snd
  rw [lintegral_map hG measurable_snd,joint_eq_spread_of_localized hh hl,
    lintegral_spread _ hs,pinnedLaw,
    lintegral_map hJ (measurable_pinned h),hl']
  refine lintegral_congr fun z => ?_
  change J (evolve h (input 0 z.1) z.2) = J (increments hh 0 z)
  rw [evolve_of_pos hh]
  have he : increments hh 0 z =
      add (out hh (input 0 z.1) z.2) (-(out hh (input 0 z.1) z.2 0)) := by
    ext x
    simp only [increments_apply,add_apply,sub_eq_add_neg]
  rw [he]
  exact (lintegral_add_const hG _ _).symm

theorem evolution_preserving_of_snd
    (he : MeasurePreserving Prod.snd (joint W ν h) (μ W)) :
    MeasurePreserving (fun z : Curve × Landscape.Field => evolve h z.1 z.2)
      ((μ W).prod (ν:Measure Landscape.Field)) (μ W) :=
  he.comp (show MeasurePreserving (pair h) ((μ W).prod (ν:Measure Landscape.Field))
    (joint W ν h) from ⟨measurable_pair _,rfl⟩)

theorem lintegral_transition_of_snd
    (he : MeasurePreserving Prod.snd (joint W ν h) (μ W)) (hG : Measurable G) :
    (∫⁻ f, transition ν h G f ∂μ W) = ∫⁻ f, G f ∂μ W := by
  have hs : Measurable (fun p : Pair => G p.2) := hG.comp measurable_snd
  rw [← he.lintegral_comp hG,lintegral_joint W ν h hs]
  rfl

end LPP.ProfileMeasure
