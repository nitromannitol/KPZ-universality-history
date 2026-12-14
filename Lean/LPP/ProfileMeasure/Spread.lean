module

public import LPP.ProfileMeasure.Joint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Adding a common height to a pinned pair of profiles -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

open ParabolicBox

variable {G₂ : Pair → ℝ≥0∞}

theorem lintegral_spread' (P : Measure Pair) [SFinite P] (hG : Measurable G₂) :
    (∫⁻ p, G₂ p ∂spread P) = ∫⁻ c : ℝ, ∫⁻ p, G₂ (lifts (p,c)) ∂P := by
  rw [spread,lintegral_map hG continuous_lifts.measurable]
  exact lintegral_prod_symm _ (hG.comp continuous_lifts.measurable).aemeasurable

theorem joint_eq_spread_of_localized (hh : 0 < h)
    (hl : ∀ᵐ z ∂(W:Measure Curve).prod (ν:Measure Landscape.Field),
      Localized hh (input 0 z.1) z.2) :
    joint W ν h = spread (pinnedLaw W ν h) := by
  refine Measure.ext_of_lintegral _ fun G hG => ?_
  have hm : Measurable (fun f : Curve => ∫⁻ M, G (f,evolve h f M) ∂(ν : Measure Landscape.Field)) :=
    (hG.comp (measurable_pair _)).lintegral_prod_right'
  rw [lintegral_joint W ν h hG,lintegral_μ W hm,lintegral_spread' _ hG]
  refine lintegral_congr fun c => ?_
  have ha : Measurable (fun p => G (lifts (p,c))) :=
    hG.comp (continuous_lifts.measurable.comp (measurable_id.prodMk measurable_const))
  have hb : Measurable (fun z : Curve × Landscape.Field =>
      G (pair h (add (input 0 z.1) c,z.2))) :=
    (hG.comp (measurable_pair h)).comp
      ((measurable_sample.comp (measurable_fst.prodMk measurable_const)).prodMk measurable_snd)
  rw [pinnedLaw,lintegral_map ha (measurable_pinned h)]
  refine Eq.trans (lintegral_prod _ (hb.aemeasurable (μ:=((W:Measure Curve).prod
    (ν:Measure Landscape.Field))))).symm ?_
  refine lintegral_congr_ae ?_
  filter_upwards [hl] with z hz
  change G (add (input 0 z.1) c,evolve h (input 0 z.1 + ContinuousMap.const ℝ c) z.2) = _
  rw [hz.evolve_add_const]
  rfl

theorem joint_eq_spread (hT : T2 ν) (hW : IsBrownian W) (hh : 0 < h) :
    joint W ν h = spread (pinnedLaw W ν h) :=
  joint_eq_spread_of_localized hh (localized hT hW hh 0)

theorem lintegral_joint_pinned (hT : T2 ν) (hW : IsBrownian W) (hh : 0 < h)
    (hG : Measurable G₂) :
    (∫⁻ p, G₂ p ∂joint W ν h) =
      ∫⁻ z, ∫⁻ c : ℝ, G₂ (lifts (pinned h z,c)) ∂volume
        ∂(W:Measure Curve).prod (ν:Measure Landscape.Field) := by
  have hm : Measurable (fun p => ∫⁻ c : ℝ, G₂ (lifts (p,c))) :=
    (hG.comp continuous_lifts.measurable).lintegral_prod_right'
  rw [joint_eq_spread hT hW hh,lintegral_spread _ hG,pinnedLaw,
    lintegral_map hm (measurable_pinned _)]

end LPP.ProfileMeasure
