module

public import LPP.ProfileMeasure.Limit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Reversal of the joint measure also gives stationarity at drift zero -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

theorem input_neg (hW : IsBrownian W) :
    (W:Measure Curve).map (fun w => -(input 0 w)) = (W.map (input 0) : Measure Curve) := by
  have he : (fun w => -(input 0 w)) = input 0 ∘ Neg.neg := by
    funext w
    ext x
    simp
  rw [he,← Measure.map_map (continuous_input 0).measurable measurable_neg,
    (neg_brownian hW).map_eq,ProbabilityMeasure.toMeasure_map]

theorem Symmetric.snd (hs : Symmetric W ν h) (hW : IsBrownian W) :
    MeasurePreserving Prod.snd (joint W ν h) (μ W) := by
  have hp : MeasurePreserving reverse (joint W ν h) (joint W ν h) := hs
  have hr := (neg_preserving hW).comp ((joint_fst W ν h).comp hp)
  have he : Neg.neg ∘ Prod.fst ∘ reverse = (Prod.snd : Pair → Curve) := by
    funext p
    simp only [Function.comp_apply,reverse,neg_neg]
  rwa [he] at hr

theorem Symmetric.increments (hs : Symmetric W ν h) (hT : ParabolicBox.T2 ν)
    (hW : IsBrownian W) (hh : 0 < h) :
    ((W:Measure Curve).prod (ν:Measure Landscape.Field)).map (increments hh 0) =
      (W.map (input 0) : Measure Curve) := by
  have hP : MeasurePreserving reverse (spread (pinnedLaw W ν h))
      (spread (pinnedLaw W ν h)) := by
    rw [← joint_eq_spread hT hW hh]
    exact hs
  let U (p : Pair) := -p.1
  have hm : Measurable U := measurable_fst.neg
  have he := congrArg (fun P : Measure Pair => P.map U) (reversal_iff.mp hP)
  have h₁ := continuous_project.measurable
  have h₂ := h₁.comp continuous_reverse.measurable
  rw [Measure.map_map hm h₂,Measure.map_map hm h₁,pinnedLaw,
    Measure.map_map (hm.comp h₂) (measurable_pinned _),
    Measure.map_map (hm.comp h₁) (measurable_pinned _)] at he
  have ha : (U ∘ project ∘ reverse) ∘ pinned h = Evolution.increments hh 0 := by
    funext z
    ext x
    simp only [Function.comp_apply,U,project,lifts,reverse,pinned,pair,evolve_of_pos hh,
      ContinuousMap.neg_apply,add_apply,increments_apply]
    ring
  rw [ha] at he
  refine he.trans ?_
  have hf : Measurable (fun w => -(input 0 w)) := (continuous_input _).measurable.neg
  have hp := measurePreserving_fst (μ:=(W:Measure Curve)) (ν:=(ν:Measure Landscape.Field))
  rw [← input_neg hW]
  refine (Measure.map_congr ?_).trans
    ((Measure.map_map hf hp.measurable).symm.trans (congrArg (fun P : Measure Curve =>
      P.map (fun w => -(input 0 w))) hp.map_eq))
  filter_upwards [hp.quasiMeasurePreserving.ae (brownian_zero hW)] with z hz
  ext x
  simp [U,project,lifts,pinned,pair,hz]

end LPP.ProfileMeasure
