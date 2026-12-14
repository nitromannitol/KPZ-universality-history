module

public import LPP.HeightChange.Integrable
public import LPP.Landscape.Equilibrium
public import LPP.LandscapeBounds.Basic
public import LPP.ProfileMeasure.Reversal
public import LPP.Evolution.Semigroup
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Scaling the response with zero drift, p. 158 -/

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

def mean (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (hh : 0 < h) : ℝ := ∫ z, Drift.atZero hh 0 z ∂WK W ν

theorem integral_preserving {Ω Γ : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ]
    {P : Measure Ω} {Q : Measure Γ} {T : Ω → Γ} {X : Γ → ℝ}
    (ht : MeasurePreserving T P Q) (hx : Measurable X) :
    (∫ z, X (T z) ∂P) = ∫ z, X z ∂Q := by
  rw [← integral_map ht.measurable.aemeasurable hx.aestronglyMeasurable,ht.map_eq]

theorem score_scaled (hh : 0 < h) (w : Curve) (M : Landscape.Field) (x : ℝ) :
    score zero_lt_one (input 0 (TwoSided.scale (h^(2/3:ℝ)) w)) (rescale hh M) x 0 =
      score hh (input 0 w) M (h^(2/3:ℝ)*x) 0 / h^(1/3:ℝ) := by
  have hs : Real.sqrt (h^(2/3:ℝ)) = h^(1/3:ℝ) := by
    rw [show h^(2/3:ℝ) = (h^(1/3:ℝ))^2 by
      rw [← Real.rpow_mul_natCast hh.le]; norm_num, Real.sqrt_sq (by positivity)]
  simp only [score,input_apply,zero_mul,add_zero,scale_apply,hs,slice_rescale,
    ParabolicBox.kh_apply,mul_zero,neg_div,Real.rpow_neg hh.le,inv_mul_eq_div]
  change _ + slice hh M (_,_) / _ = _
  ring

theorem atZero_scaled (hh : 0 < h) (hl : Localized hh (input 0 w) M)
    (hl' : Localized zero_lt_one (input 0 (TwoSided.scale (h^(2/3:ℝ)) w)) (rescale hh M)) :
    Drift.atZero zero_lt_one 0 (TwoSided.scale (h^(2/3:ℝ)) w,rescale hh M) =
      Drift.atZero hh 0 (w,M) / h^(1/3:ℝ) := by
  simp only [Drift.atZero,hl.out_apply,hl'.out_apply]
  obtain ⟨⟨x,hx⟩,hu⟩ := hl.exists_max 0
  obtain ⟨⟨y,hy⟩,hv⟩ := hl'.exists_max 0
  apply le_antisymm
  · rw [← hy,score_scaled]
    exact div_le_div_of_nonneg_right (hu _) (by positivity)
  specialize hv (x/h^(2/3:ℝ))
  rw [score_scaled,mul_div_cancel₀ _ (by positivity : h^(2/3:ℝ) ≠ 0),hx] at hv
  exact hv

theorem mean_scaled (hb : Bounds ν) (hT : T2 ν) (hW : IsBrownian W) (hh : 0 < h) :
    mean W ν zero_lt_one = mean W ν hh / h^(1/3:ℝ) := by
  have hw : MeasurePreserving (TwoSided.scale (h^(2/3:ℝ))) (W : Measure Curve)
      (W : Measure Curve) :=
    ⟨(continuous_scale _).measurable,
      congrArg ProbabilityMeasure.toMeasure (hW.scale_eq (by positivity))⟩
  have hm : MeasurePreserving (rescale hh) (ν : Measure Landscape.Field)
      (ν : Measure Landscape.Field) :=
    ⟨(continuous_rescale _).measurable,congrArg ProbabilityMeasure.toMeasure (hb.scale hh)⟩
  have hp := hw.prod hm
  unfold mean
  rw [← integral_preserving hp (Drift.measurable_atZero _ _),← integral_div]
  apply integral_congr_ae
  filter_upwards [localized hT hW hh 0,hp.quasiMeasurePreserving.ae
    (localized hT hW zero_lt_one 0)] with z hz hz'
  exact atZero_scaled hh hz hz'

end LPP.ReferenceEquilibrium
