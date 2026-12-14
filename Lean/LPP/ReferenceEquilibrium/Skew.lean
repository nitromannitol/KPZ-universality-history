module

public import LPP.LandscapeBounds.Unit
public import LPP.Evolution.Sheet
public import LPP.HeightChange.Physical
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # The DOV skew symmetry at arbitrary positive duration -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.ReferenceEquilibrium
open Landscape Evolution TwoSided LandscapeBounds

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {u v h m a : ℝ} {w f : Curve} {M : Landscape.Field}

open ParabolicBox (kh kh_apply continuous_kh)
open HeightChange (WK)

def enlarge (r : ℝ) (S : Sheet) : Sheet :=
  ⟨fun p => r*S (p.1/r^2,p.2/r^2),by fun_prop⟩

@[fun_prop] theorem continuous_enlarge (r : ℝ) : Continuous (enlarge r) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  unfold Function.uncurry enlarge
  simp only [ContinuousMap.coe_mk]
  fun_prop

private theorem kh_eval (hh : 0 < h) {r : ℝ} (hr : 0 < r)
    (he : r = h^(1/3:ℝ)) (M : Landscape.Field) (x y : ℝ) :
    kh hh M (x/r^2,y/r^2) = slice hh M (x,y) / r := by
  have hx : h^(2/3:ℝ) = r^2 := by
    rw [he,← Real.rpow_mul_natCast hh.le]
    norm_num
  rw [kh_apply,hx,mul_div_cancel₀ _ (sq_pos_of_pos hr).ne',
    mul_div_cancel₀ _ (sq_pos_of_pos hr).ne',neg_div,Real.rpow_neg hh.le,← he,inv_mul_eq_div]
  rfl

theorem enlarge_kh (hh : 0 < h) :
    enlarge (h^(1/3:ℝ)) ∘ kh hh = slice hh := by
  have hr : 0 < h^(1/3:ℝ) := by positivity
  funext M
  ext ⟨x,y⟩
  change h^(1/3:ℝ) * kh hh M (_,_) = _
  rw [kh_eval hh hr rfl,mul_div_cancel₀ _ hr.ne']

def tilted (hh : 0 < h) (m : ℝ) : Landscape.Field → Sheet :=
  enlarge (h^(1/3:ℝ)) ∘ skew (m*h^(1/3:ℝ)/2) ∘ kh hh

@[fun_prop] theorem continuous_tilted (hh : 0 < h) (m : ℝ) : Continuous (tilted hh m) :=
  (continuous_enlarge _).comp ((continuous_skew _).comp (continuous_kh hh))

theorem tilted_apply (hh : 0 < h) (m : ℝ) (M : Landscape.Field) (x y : ℝ) :
    tilted hh m M (x,y) = slice hh M (x,y+m*h/2) - m*(x-y) + h*m^2/4 := by
  let r := h^(1/3:ℝ)
  have hr : 0 < r := by unfold r; positivity
  have hc : r^3 = h := by
    unfold r
    rw [← Real.rpow_mul_natCast hh.le]
    norm_num
  change r*(kh hh M (x/r^2,y/r^2+m*r/2) +
    ((x/r^2-y/r^2-m*r/2)^2-(x/r^2-y/r^2)^2)) = _
  rw [show y/r^2+m*r/2 = (y+m*h/2)/r^2 by rw [← hc]; field_simp,
    kh_eval hh hr rfl,mul_add,mul_div_cancel₀ _ hr.ne']
  suffices hr' : r*((x/r^2-y/r^2-m*r/2)^2-(x/r^2-y/r^2)^2) =
      -(m*(x-y)) + h*m^2/4 by rw [hr']; ring
  rw [← hc]
  field_simp
  ring

theorem tilted_law (hb : Bounds ν) (hh : 0 < h) (m : ℝ) :
    (ν : Measure Landscape.Field).map (tilted hh m) =
      (ν : Measure Landscape.Field).map (slice hh) := by
  have he := congrArg ProbabilityMeasure.toMeasure (hb.unit_law hh)
  have hs : ν.map LandscapeBounds.unit = ν.map (skew (m*h^(1/3:ℝ)/2) ∘
    LandscapeBounds.unit) := hb.skew _
  have hs' := congrArg ProbabilityMeasure.toMeasure hs
  simp only [ProbabilityMeasure.toMeasure_map] at he hs'
  rw [← Measure.map_map (continuous_skew _).measurable measurable_unit] at hs'
  rw [tilted,← enlarge_kh hh,← Measure.map_map (continuous_enlarge _).measurable
    ((continuous_skew _).measurable.comp (continuous_kh hh).measurable),
    ← Measure.map_map (continuous_enlarge _).measurable (continuous_kh hh).measurable,
    ← Measure.map_map (continuous_skew _).measurable (continuous_kh hh).measurable,he,← hs']

theorem skew_score (hh : 0 < h) (m : ℝ) (w : Curve) (M : Landscape.Field) (x y : ℝ) :
    score hh (input m w) (extendSheet (tilted hh m M)) x y =
      score hh (input 0 w) M x (y+m*h/2) + m*y + h*m^2/4 := by
  rw [score,score,slice_extendSheet,tilted_apply,input_apply,input_apply]
  ring

theorem skew_out (hh : 0 < h) (m : ℝ) (hl : Localized hh (input 0 w) M)
    (y : ℝ) : sheetOut hh (input m w) (tilted hh m M) y =
      out hh (input 0 w) M (y+m*h/2) + m*y + h*m^2/4 := by
  have ht : Localized hh (input m w) (extendSheet (tilted hh m M)) := by
    intro n
    obtain ⟨L,_,hL⟩ := hl.window (n+|m*h/2|)
    obtain ⟨l,hl'⟩ := exists_nat_gt L
    refine ⟨l,fun z hz x hx => ?_⟩
    rw [skew_score,skew_score]
    have hy := (abs_add_le z (m*h/2)).trans (add_le_add hz le_rfl)
    linarith only [hL _ hy x (hl'.le.trans hx)]
  rw [sheetOut,ht.out_apply,hl.out_apply]
  obtain ⟨⟨x,hx⟩,hu⟩ := ht.exists_max y
  obtain ⟨⟨z,hz⟩,hv⟩ := hl.exists_max (y+m*h/2)
  specialize hu z
  rw [skew_score] at hx hu
  linarith only [hx,hu,hz,hv x]

end LPP.ReferenceEquilibrium
