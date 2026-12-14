module

public import LPP.ProfileMeasure.Joint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Recovering the probability law of the centered pair by a unit-height restriction -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

variable {P Q : Measure Pair} {G₂ : Pair → ℝ≥0∞}

/-- Recenter both coordinates by the value of the initial profile at zero. -/
def project (p : Pair) : Pair := lifts (p,-p.1 0)

@[fun_prop] theorem continuous_project : Continuous project :=
  continuous_lifts.comp (continuous_id.prodMk (continuous_fst.eval continuous_const).neg)

@[simp] theorem project_lifts (p : Pair) (c : ℝ) : project (lifts (p,c)) = project p := by
  ext x <;> simp only [project,lifts,add_apply] <;> ring

theorem spread_project (P : Measure Pair) : spread (P.map project) = spread P := by
  refine Measure.ext_of_lintegral _ fun G hG => ?_
  have hm : Measurable (fun p : Pair => ∫⁻ c : ℝ, G (lifts (p,c))) :=
    (hG.comp continuous_lifts.measurable).lintegral_prod_right'
  rw [lintegral_spread _ hG,lintegral_spread _ hG,
    lintegral_map hm continuous_project.measurable]
  refine lintegral_congr fun p => ?_
  have ha : Measurable (fun c : ℝ => G (lifts (p,c))) :=
    hG.comp (continuous_lifts.measurable.comp (measurable_const.prodMk measurable_id))
  refine Eq.trans ?_ ((measurePreserving_add_right volume (-p.1 0)).lintegral_comp ha)
  refine lintegral_congr fun c => congrArg G ?_
  ext x <;> simp only [project,lifts,add_apply] <;> ring

private def cut (a : ℝ) : ℝ≥0∞ := (Icc (0:ℝ) 1).indicator (fun _ => 1) a

private theorem measurable_cut : Measurable cut := measurable_const.indicator measurableSet_Icc

private theorem lintegral_cut (a : ℝ) : (∫⁻ c : ℝ, cut (a+c)) = 1 := by
  rw [(measurePreserving_add_left volume a).lintegral_comp measurable_cut]
  simp [cut,Real.volume_Icc]

private theorem recover (P : Measure Pair) (hG : Measurable G₂) :
    (∫⁻ p, G₂ p ∂P.map project) =
      ∫⁻ p, G₂ (project p) * cut (p.1 0) ∂spread P := by
  have hm : Measurable (fun p : Pair => G₂ (project p) * cut (p.1 0)) :=
    (hG.comp continuous_project.measurable).mul
      (measurable_cut.comp (continuous_fst.eval continuous_const).measurable)
  rw [lintegral_map hG continuous_project.measurable,lintegral_spread _ hm]
  refine lintegral_congr fun p => ?_
  simp only [project_lifts]
  change G₂ (project p) = ∫⁻ c : ℝ, G₂ (project p) * cut (p.1 0+c)
  have hc : Measurable (fun c : ℝ => cut (p.1 0+c)) :=
    measurable_cut.comp (measurable_const.add measurable_id)
  rw [lintegral_const_mul _ hc,lintegral_cut,mul_one]

theorem spread_eq_iff :
    spread P = spread Q ↔ P.map project = Q.map project := by
  constructor
  · intro he
    refine Measure.ext_of_lintegral _ fun G hG => ?_
    rw [recover P hG,recover Q hG,he]
  · intro he
    rw [← spread_project P,he,spread_project]

end LPP.ProfileMeasure
