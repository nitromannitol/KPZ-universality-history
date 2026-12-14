module

public import LPP.NormalizedEquilibrium.Stationary
public import LPP.ReferenceEquilibrium.Shift
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Expected change in height for the normalized equilibrium profile -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NormalizedEquilibrium
open Landscape Evolution TwoSided ParabolicBox HeightChange

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m r : ℝ} {w f : Curve} {M : Landscape.Field}

theorem mean_zero_site (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h) (m : ℝ) :
    Integrable (fun z => A (kh hh z.2) (input m z.1) 0) (WK W ν) ∧
    (∫ z, A (kh hh z.2) (input m z.1) 0 ∂WK W ν) = m^2/4 := by
  let r := h^(1/3:ℝ)
  have hr : 0 < r := by unfold r; positivity
  have hr₃ : r^3 = h := by
    unfold r
    rw [← Real.rpow_mul_natCast hh.le]
    norm_num
  have hp := pull_preserving hW ν hr
  have hf := ht.forward hW hh (m/r)
  have hi := hp.integrable_comp_of_integrable hf.integrable
  have he := ae_zero ht hW hh m
  refine ⟨(hi.div_const r).congr he.symm,?_⟩
  have hm := integral_map (μ := WK W ν) hp.measurable.aemeasurable
    (Drift.measurable_atZero hh (m/r)).aestronglyMeasurable
  rw [hp.map_eq] at hm
  rw [integral_congr_ae he,integral_div,← hm,hf.mean]
  change h*(m/r)^2/4/r = _
  rw [← hr₃]
  field_simp

private theorem input_moment (hW : IsBrownian W) (m x : ℝ) :
    Integrable (fun w => input m w x) (W : Measure Curve) := by
  have ht := (ReferenceEquilibrium.input_eval_mean hW x).1
  have he : (fun w => input m w x) = fun w => input 0 w x + m*x := by
    funext w
    simp only [input_apply,zero_mul,add_zero]
  rw [he]
  exact ht.add (integrable_const _)

theorem increment_moment (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h) (m x : ℝ) :
    Integrable (fun z => pinned hh m z x) (WK W ν) ∧
      Integrable (fun z => input m z.1 x) (WK W ν) ∧
      (∫ z, pinned hh m z x ∂WK W ν) = ∫ z, input m z.1 x ∂WK W ν := by
  have hi : MeasurePreserving (input m) (W : Measure Curve) (W.map (input m) : Measure Curve) :=
    ⟨(continuous_input m).measurable,rfl⟩
  have hp : MeasurePreserving (pinned hh m) (WK W ν) (W.map (input m) : Measure Curve) :=
    ⟨measurable_pinned ..,stationary ht hW hh m⟩
  have hq : MeasurePreserving (fun z => input m z.1) (WK W ν)
      (W.map (input m) : Measure Curve) := hi.comp measurePreserving_fst
  have hm : Measurable (fun f : Curve => f x) := ContinuousMap.measurable_eval _
  have he := (hi.integrable_comp hm.aestronglyMeasurable).mp (input_moment hW m x)
  refine ⟨hp.integrable_comp_of_integrable he,hq.integrable_comp_of_integrable he,?_⟩
  rw [← integral_map hp.measurable.aemeasurable hm.aestronglyMeasurable,
    ← integral_map hq.measurable.aemeasurable hm.aestronglyMeasurable,hp.map_eq,hq.map_eq]

theorem mean_change (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h) (m x : ℝ) :
    Integrable (fun z => D (kh hh z.2) (input m z.1) x) (WK W ν) ∧
      (∫ z, D (kh hh z.2) (input m z.1) x ∂WK W ν) = m^2/4 := by
  obtain ⟨hi,hj,he⟩ := increment_moment ht hW hh m x
  obtain ⟨hA,h₀⟩ := mean_zero_site ht hW hh m
  have h : (fun z => D (kh hh z.2) (input m z.1) x) =ᵐ[WK W ν]
      fun z => A (kh hh z.2) (input m z.1) 0 + (pinned hh m z x - input m z.1 x) := by
    filter_upwards [ae_pinned ht hW hh m] with z hz
    simp only [D,hz]
    ring
  have hij : Integrable (fun z => pinned hh m z x - input m z.1 x) (WK W ν) := hi.sub hj
  refine ⟨(hA.add hij).congr h.symm,?_⟩
  rw [integral_congr_ae h,integral_add hA hij,integral_sub hi hj,he,h₀,sub_self,add_zero]

end LPP.NormalizedEquilibrium
