module

public import LPP.ReferenceEquilibrium.Scale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Additivity of the mean and the zero-drift identity, p. 158 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.ReferenceEquilibrium
open Landscape Evolution TwoSided LandscapeBounds

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {u v h m a : ℝ} {w f : Curve} {M : Landscape.Field}

open HeightChange (WK integrable_zero)
open ParabolicBox (T2)
open ProfileMeasure (Symmetric)

private def twice (hu : 0 < u) (hv : 0 < v)
    (p : (Curve × Landscape.Field) × Landscape.Field) : ℝ :=
  out hv (out hu (input 0 p.1.1) p.1.2) p.2 0

private theorem integral_twice (ht : T1 ν) (hT : T2 ν) (hW : IsBrownian W)
    (hu : 0 < u) (hv : 0 < v)
    (hi : Integrable (twice hu hv) ((WK W ν).prod (ν : Measure Landscape.Field))) :
    (∫ p, twice hu hv p ∂(WK W ν).prod (ν : Measure Landscape.Field)) =
      mean W ν (add_pos hu hv) := by
  let P := (ν : Measure Landscape.Field)
  let A := (measurePreserving_prodAssoc (W : Measure Curve) P P).symm MeasurableEquiv.prodAssoc
  have hj := A.integrable_comp_of_integrable hi
  simp only [Function.comp_def] at hj
  unfold mean
  rw [← A.integral_comp' (twice hu hv),integral_prod _ hj,
    integral_prod _ (integrable_zero hW hT _ _)]
  apply integral_congr_ae
  filter_upwards [ae_sublinear hW] with w hw
  let T := fun z : Landscape.Field × Landscape.Field =>
    out hv (out hu (input 0 w) z.1) z.2
  let U := out (add_pos hu hv) (input 0 w)
  have hm (b : ℝ) (hb : 0 < b) : Measurable (out hb (input 0 w)) :=
    (measurable_out hb).comp (measurable_const.prodMk measurable_id)
  have h₁ : MeasurePreserving T (P.prod P) (P.map U) :=
    ⟨(measurable_out hv).comp (((hm _ hu).comp measurable_fst).prodMk measurable_snd),
      out_law ht hT hu hv (hw.input_bound 0)⟩
  have h₂ : MeasurePreserving U P (P.map U) := ⟨hm _ _,rfl⟩
  exact (integral_preserving h₁ (ContinuousMap.measurable_eval 0)).trans
    (integral_preserving h₂ (ContinuousMap.measurable_eval 0)).symm

/-- Only the future landscape is independent of the first step. No independence
between the earlier height and the pinned earlier profile is needed. -/
theorem mean_add (ht : T1 ν) (hT : T2 ν) (hW : IsBrownian W)
    (hu : 0 < u) (hv : 0 < v) (hs : Symmetric W ν u) :
    mean W ν (add_pos hu hv) = mean W ν hu + mean W ν hv := by
  let P := (WK W ν).prod (ν : Measure Landscape.Field)
  let Q := WK (W.map (input 0)) ν
  let F (z : Curve × Landscape.Field) := out hv z.1 z.2 0
  have hm : Measurable F := (ContinuousMap.measurable_eval 0).comp (measurable_out hv)
  have hi : MeasurePreserving (input 0) (W : Measure Curve) (W.map (input 0) : Measure Curve) :=
    ⟨(continuous_input _).measurable,rfl⟩
  have h₁ : MeasurePreserving (Prod.map (input 0) id) (WK W ν) Q :=
    hi.prod (MeasurePreserving.id _)
  have hinc : MeasurePreserving (increments hu 0) (WK W ν)
      (W.map (input 0) : Measure Curve) :=
    ⟨measurable_increments ..,hs.increments hT hW hu⟩
  have h₂ : MeasurePreserving (Prod.map (increments hu 0) id) P Q :=
    hinc.prod (MeasurePreserving.id _)
  have h₃ : MeasurePreserving Prod.fst P (WK W ν) := measurePreserving_fst
  have hF : Integrable F Q :=
    (h₁.integrable_comp hm.aestronglyMeasurable).mp (integrable_zero hW hT hv 0)
  let X := fun p : (Curve × Landscape.Field) × Landscape.Field => Drift.atZero hu 0 p.1
  let Y := fun p : (Curve × Landscape.Field) × Landscape.Field => F (increments hu 0 p.1,p.2)
  have hX : Integrable X P := h₃.integrable_comp_of_integrable (integrable_zero hW hT hu 0)
  have hY : Integrable Y P := h₂.integrable_comp_of_integrable hF
  have he : (fun p => X p + Y p) =ᵐ[P] twice hu hv := by
    filter_upwards [h₂.quasiMeasurePreserving.ae (localized_map hT hW hv 0)] with p hp
    have hl : Localized hv (increments hu 0 p.1) p.2 := hp
    have he := hl.out_add_const (Drift.atZero hu 0 p.1)
    rw [show increments hu 0 p.1 + ContinuousMap.const ℝ (Drift.atZero hu 0 p.1) =
      out hu (input 0 p.1.1) p.1.2 from sub_add_cancel ..] at he
    simp only [twice,he,ContinuousMap.add_apply,ContinuousMap.const_apply,X,Y,F,add_comm]
  rw [← integral_twice ht hT hW hu hv ((hX.add hY).congr he),← integral_congr_ae he,
    integral_add hX hY]
  exact congrArg₂ (· + ·) (integral_preserving h₃ (Drift.measurable_atZero hu 0))
    ((integral_preserving h₂ hm).trans (integral_preserving h₁ hm).symm)

theorem mean_zero (hb : Bounds ν) (ht : T1 ν) (hT : T2 ν) (hW : IsBrownian W)
    (hs : ∀ {t : ℝ}, 0 < t → Symmetric W ν t) (hh : 0 < h) :
    mean W ν hh = 0 := by
  have h₁ : mean W ν zero_lt_one = 0 := by
    have he := mean_scaled hb hT hW (add_pos zero_lt_one zero_lt_one)
    rw [mean_add ht hT hW zero_lt_one zero_lt_one (hs zero_lt_one)] at he
    have hp : (1+1:ℝ)^(1/3:ℝ) < 1+1 := Real.rpow_lt_self_of_one_lt
      (by norm_num) (by norm_num)
    rw [eq_div_iff (by positivity)] at he
    exact (mul_eq_zero.mp (show mean W ν zero_lt_one * ((1+1:ℝ)^(1/3:ℝ)-(1+1)) = 0 by
      linarith only [he])).resolve_right (sub_ne_zero.mpr hp.ne)
  have he := mean_scaled hb hT hW hh
  rw [h₁,eq_div_iff (by positivity),zero_mul] at he
  exact he.symm

end LPP.ReferenceEquilibrium
