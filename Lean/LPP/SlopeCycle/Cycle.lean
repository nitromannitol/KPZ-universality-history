module

public import LPP.SlopeCycle.Density
public import LPP.NormalizedEquilibrium.Proposition
public import LPP.LocalChange.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Exact two- and three-cycle identities for the full height changes -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.SlopeCycle
open Landscape Evolution TwoSided ParabolicBox HeightChange BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h r a b x y z p q s : ℝ}

open NormalizedEquilibrium

def changes (hh : 0 < h) (x y z p q s : ℝ) (f : Curve) (M : Landscape.Field) : ℝ :=
  Real.exp (contrast p q s (D (kh hh M) f x) (D (kh hh M) f y) (D (kh hh M) f z))

theorem measurable_changes (hh : 0 < h) (x y z p q s : ℝ) {F : Curve → Curve}
    (hf : Measurable F) :
    Measurable (fun t : Curve × Landscape.Field => changes hh x y z p q s (F t.1) t.2) := by
  have hg (a : ℝ) : Measurable (fun t : Curve × Landscape.Field =>
      D (kh hh t.2) (F t.1) a) := (LocalChange.measurable_D a).comp
    ((hf.comp measurable_fst).prodMk ((continuous_kh hh).measurable.comp measurable_snd))
  unfold changes contrast
  exact (Real.continuous_exp.measurable.comp (((hg x).const_mul _).add
    ((hg y).const_mul _ ) |>.add ((hg z).const_mul _)))

theorem cycle_lintegral (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h)
    (hxy : x ≤ y) (hyz : y ≤ z) (p q s : ℝ) :
    (∫⁻ t, ENNReal.ofReal (changes hh x y z p q s
      (input 0 t.1 + drift x y z p q s) t.2) ∂WK W ν) = 1 := by
  let E := factor x y z p q s
  let Y := fun t : Curve × Landscape.Field => ENNReal.ofReal
    (changes hh x y z p q s (input p t.1) t.2)
  have hm : Measurable Y := (measurable_changes hh x y z p q s
    (continuous_input p).measurable).ennreal_ofReal
  have he : Measurable E := measurable_factor ..
  have htilt := (tilt hW hxy hyz p q s).left (ν : Measure Landscape.Field)
  have hi : MeasurePreserving (input p) (W : Measure Curve) (W.map (input p) : Measure Curve) :=
    ⟨(continuous_input _).measurable,rfl⟩
  have hp : MeasurePreserving (pinned hh p) (WK W ν) (W.map (input p) : Measure Curve) :=
    ⟨measurable_pinned ..,stationary ht hW hh p⟩
  have hq : MeasurePreserving (fun t => input p t.1) (WK W ν)
      (W.map (input p) : Measure Curve) := hi.comp measurePreserving_fst
  calc
    _ = ∫⁻ t, Y (move (bend x y z p q s) tiltScale t.1,t.2) ∂WK W ν := by
      apply lintegral_congr
      intro t
      simp only [Y,tilted_input]
    _ = ∫⁻ t, weight tiltScale (energy x y z p q s) (action x y z p q s t.1) * Y t
        ∂WK W ν := htilt.law _ _ hm
    _ = ∫⁻ t, E (pinned hh p t) ∂WK W ν := by
      apply lintegral_congr_ae
      filter_upwards [ae_pinned ht hW hh p] with t hw
      rw [← factor_input]
      exact (factor_pinned hw).symm
    _ = ∫⁻ f, E f ∂(W.map (input p) : Measure Curve) := by
      rw [← lintegral_map he hp.measurable,hp.map_eq]
    _ = ∫⁻ t, E (input p t.1) ∂WK W ν := by
      rw [← lintegral_map he hq.measurable,hq.map_eq]
    _ = 1 := by
      simp only [E,factor_input]
      exact htilt.mean tiltScale

theorem cycle (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h)
    (hxy : x ≤ y) (hyz : y ≤ z) (p q s : ℝ) :
    let X := fun t : Curve × Landscape.Field => changes hh x y z p q s
      (input 0 t.1 + drift x y z p q s) t.2
    Integrable X (WK W ν) ∧ (∫ t, X t ∂WK W ν) = 1 := by
  intro X
  have hm : Measurable X := measurable_changes hh x y z p q s
    (F := fun w => input 0 w + drift x y z p q s) (by fun_prop)
  have he : (∫⁻ t, ENNReal.ofReal (X t) ∂WK W ν) = 1 :=
    cycle_lintegral ht hW hh hxy hyz p q s
  have hn : 0 ≤ᵐ[WK W ν] X := ae_of_all _ fun _ => (Real.exp_pos _).le
  refine ⟨⟨hm.aestronglyMeasurable,(hasFiniteIntegral_iff_ofReal hn).mpr
    (he.trans_lt ENNReal.one_lt_top)⟩,?_⟩
  rw [integral_eq_lintegral_of_nonneg_ae hn hm.aestronglyMeasurable,he,ENNReal.toReal_one]

end LPP.SlopeCycle
