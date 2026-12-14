module

public import LPP.ProfileMeasure.Basic
public import LPP.Evolution.Transition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The joint input and output law and its integral disintegration -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

abbrev Pair := Curve × Curve

def lifts (z : Pair × ℝ) : Pair := (add z.1.1 z.2,add z.1.2 z.2)

@[fun_prop] theorem continuous_lifts : Continuous lifts :=
  (continuous_add.comp (continuous_fst.fst.prodMk continuous_snd)).prodMk
    (continuous_add.comp (continuous_fst.snd.prodMk continuous_snd))

def spread (P : Measure Pair) : Measure Pair := (P.prod volume).map lifts

def pair (h : ℝ) (z : Curve × Landscape.Field) : Pair :=
  (z.1, evolve h z.1 z.2)

@[fun_prop] theorem measurable_pair (h : ℝ) : Measurable (pair h) :=
  measurable_fst.prodMk (measurable_evolve h)

def pinned (h : ℝ) (z : Curve × Landscape.Field) : Pair :=
  pair h (input 0 z.1,z.2)

@[fun_prop] theorem measurable_pinned (h : ℝ) : Measurable (pinned h) :=
  (measurable_pair h).comp (((continuous_input 0).measurable.comp measurable_fst).prodMk
    measurable_snd)

def joint (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field) (h : ℝ) :
    Measure Pair := ((μ W).prod (ν : Measure Landscape.Field)).map (pair h)

def pinnedLaw (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field) (h : ℝ) :
    Measure Pair := ((W : Measure Curve).prod (ν : Measure Landscape.Field)).map (pinned h)

instance (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field) (h : ℝ) :
    IsProbabilityMeasure (pinnedLaw W ν h) :=
  (Measure.isProbabilityMeasure_map_iff (measurable_pinned h).aemeasurable).mpr inferInstance

variable {G₂ : Pair → ℝ≥0∞}

theorem lintegral_spread (P : Measure Pair) (hG : Measurable G₂) :
    (∫⁻ p, G₂ p ∂spread P) = ∫⁻ p, ∫⁻ c : ℝ, G₂ (lifts (p,c)) ∂volume ∂P := by
  rw [spread,lintegral_map hG continuous_lifts.measurable]
  exact lintegral_prod _ (hG.comp continuous_lifts.measurable).aemeasurable

theorem lintegral_joint (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (h : ℝ) (hG : Measurable G₂) :
    (∫⁻ p, G₂ p ∂joint W ν h) =
      ∫⁻ f, ∫⁻ M, G₂ (f,evolve h f M) ∂(ν : Measure Landscape.Field) ∂μ W := by
  rw [joint,lintegral_map hG (measurable_pair h)]
  exact lintegral_prod _ (hG.comp (measurable_pair h)).aemeasurable

theorem lintegral_joint_mul (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (h : ℝ) (hF : Measurable F) (hG : Measurable G) :
    (∫⁻ p, F p.1 * G p.2 ∂joint W ν h) =
      ∫⁻ f, F f * transition ν h G f ∂μ W := by
  have hm : Measurable (fun p : Pair => F p.1 * G p.2) :=
    (hF.comp measurable_fst).mul (hG.comp measurable_snd)
  rw [lintegral_joint W ν h hm]
  refine lintegral_congr fun f => ?_
  have he : Measurable (fun M => G (evolve h f M)) :=
    hG.comp ((measurable_evolve h).comp (measurable_const.prodMk measurable_id))
  exact lintegral_const_mul (μ:=(ν:Measure Landscape.Field)) (F f) he

theorem joint_fst (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (h : ℝ) : MeasurePreserving Prod.fst (joint W ν h) (μ W) := by
  refine ⟨measurable_fst,?_⟩
  rw [joint,Measure.map_map measurable_fst (measurable_pair _)]
  exact (measurePreserving_fst (μ:=μ W) (ν:=(ν:Measure Landscape.Field))).map_eq

theorem sigmaFinite_joint (hW : IsBrownian W) (ν : ProbabilityMeasure Landscape.Field) (h : ℝ) :
    SigmaFinite (joint W ν h) :=
  SigmaFinite.of_map _ (joint_fst W ν h).measurable.aemeasurable
    (by rw [(joint_fst W ν h).map_eq]; exact sigmaFinite hW)

instance (ν : ProbabilityMeasure Landscape.Field) (h : ℝ) :
    SigmaFinite (joint TwoSided.law ν h) := sigmaFinite_joint isBrownian_law ν h

end LPP.ProfileMeasure
