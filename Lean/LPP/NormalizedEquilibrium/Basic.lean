module

public import LPP.HeightChange.Scale
public import LPP.Landscape.Equilibrium
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Normalization of the Brownian equilibrium, p. 159

These changes of units act only on the Brownian motion. The landscape
need not have a scale-invariant law.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NormalizedEquilibrium
open Landscape Evolution TwoSided ParabolicBox HeightChange

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m r : ℝ} {w f : Curve} {M : Landscape.Field}

/-- The Brownian input in physical units. -/
def pull (r : ℝ) := Prod.map (TwoSided.scale (r⁻¹^2)) (id : Landscape.Field → Landscape.Field)

theorem pull_preserving (hW : IsBrownian W) (ν : ProbabilityMeasure Landscape.Field)
    (hr : 0 < r) : MeasurePreserving (pull r) (WK W ν) (WK W ν) := by
  have hw : MeasurePreserving (TwoSided.scale (r⁻¹^2)) (W : Measure Curve)
      (W : Measure Curve) :=
    ⟨(continuous_scale _).measurable,
      congrArg ProbabilityMeasure.toMeasure (hW.scale_eq (by positivity))⟩
  exact hw.prod (MeasurePreserving.id _)

@[fun_prop] theorem continuous_zoom (r : ℝ) : Continuous (zoom r) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact (continuous_fst.eval (continuous_const.mul continuous_snd)).div_const _

theorem zoom_input (hr : 0 < r) (m : ℝ) (w : Curve) :
    zoom r (input (m/r) w) = input m (TwoSided.scale (r^2) w) := by
  ext x
  change input (m/r) w (r^2*x) / r = _
  rw [input_apply,input_apply,scale_apply,Real.sqrt_sq hr.le]
  field_simp

theorem zoom_pull (hr : 0 < r) (m : ℝ) (w : Curve) :
    zoom r (input (m/r) (TwoSided.scale (r⁻¹^2) w)) = input m w := by
  rw [zoom_input hr]
  have he : TwoSided.scale (r^2) (TwoSided.scale (r⁻¹^2) w) = w := by
    ext x
    rw [scale_apply,scale_apply,Real.sqrt_sq hr.le,Real.sqrt_sq (by positivity),
      show r⁻¹^2*(r^2*x) = x by field_simp]
    field_simp
  rw [he]

theorem normalized_A (hh : 0 < h) (hr : 0 < r) (he : r = h^(1/3:ℝ))
    (hl : Localized hh f M) (y : ℝ) :
    A (kh hh M) (zoom r f) y = zoom r (out hh f M) y := by
  have h₁ : h^(2/3:ℝ) = r^2 := by
    rw [he,← Real.rpow_mul_natCast hh.le]
    norm_num
  have hs (x : ℝ) : zoom r f x + kh hh M (x,y) = score hh f M (r^2*x) (r^2*y) / r := by
    rw [kh_apply,h₁,neg_div,Real.rpow_neg hh.le,← he,inv_mul_eq_div,score,add_div]
    rfl
  change sSup (range fun x => zoom r f x + kh hh M (x,y)) = out hh f M (r^2*y) / r
  rw [hl.out_apply]
  obtain ⟨⟨x,hx⟩,hu⟩ := hl.exists_max (r^2*y)
  apply IsGreatest.csSup_eq
  refine ⟨⟨x/r^2,?_⟩,?_⟩
  · dsimp only
    rw [hs,mul_div_cancel₀ _ (sq_pos_of_pos hr).ne',hx]
  rintro _ ⟨z,rfl⟩
  dsimp only
  rw [hs]
  exact div_le_div_of_nonneg_right (hu _) hr.le

def pinned (hh : 0 < h) (m : ℝ) (z : Curve × Landscape.Field) : Curve :=
  zoom (h^(1/3:ℝ)) (increments hh (m / h^(1/3:ℝ)) (pull (h^(1/3:ℝ)) z))

@[fun_prop] theorem measurable_pinned (hh : 0 < h) (m : ℝ) : Measurable (pinned hh m) := by
  unfold pinned pull
  fun_prop

end LPP.NormalizedEquilibrium
