module

public import LPP.Landscape.Limits
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Lemma 13.2 from the normalized one-point bound -/

@[expose] public section
noncomputable section
open MeasureTheory Set
namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field}

/-- The single prescribed pair in T2. -/
def Single (ν : ProbabilityMeasure Landscape.Field) : Prop :=
  ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ {h : ℝ} (hh : 0 < h) (x y a : ℝ), 1 ≤ a →
    (ν : Measure Landscape.Field).real {M | a < |kh hh M (x,y) + (x-y)^2|} ≤
      C * Real.exp (-c*a)

private theorem normalize_shift {s t : ℝ} (hst : s < t) (x y : ℝ) (M : Landscape.Field) :
    let h := t - s
    let X := x / h^(2/3:ℝ)
    let Y := y / h^(2/3:ℝ)
    kh (sub_pos.mpr hst) (FieldLimit.shift s 0 M) (X,Y) + (X-Y)^2 =
      h^((-1:ℝ)/3) * (M (atTimes hst (x,y)) + (y-x)^2/h) := by
  intro h X Y
  have hh : 0 < h := sub_pos.mpr hst
  have hp : 0 < h^(2/3:ℝ) := by positivity
  have hd : h^((-1:ℝ)/3) * (h^(2/3:ℝ))^2 = h := by
    rw [← Real.rpow_mul_natCast hh.le,← Real.rpow_add hh]
    norm_num
  have hz : FieldLimit.shiftPoint s 0 (atTimes (sub_pos.mpr hst)
      (h^(2/3:ℝ)*X,h^(2/3:ℝ)*Y)) = atTimes hst (x,y) := by
    apply Subtype.ext
    simp only [FieldLimit.shiftPoint,atTimes,X,Y,zero_add,add_zero,
      mul_div_cancel₀ _ hp.ne',sub_add_cancel]
  rw [kh_apply,FieldLimit.shift_apply,hz,mul_add]
  congr 1
  rw [show X-Y=(x-y)/h^(2/3:ℝ) by rw [sub_div],div_pow,sub_sq_comm x y]
  field_simp
  rw [neg_div] at hd
  rw [mul_assoc, mul_comm ((h^(2/3:ℝ))^2), hd]

theorem prescribed_of_single (ht : T1 ν) (hp : Single ν) : Prescribed ν := by
  obtain ⟨C,c,hC,hc,h⟩ := hp
  refine ⟨C,c,hC,hc,?_⟩
  intro s t hst x y a ha
  have hh := sub_pos.mpr hst
  have hm : MeasurePreserving (FieldLimit.shift s 0) (ν : Measure Landscape.Field)
      (ν : Measure Landscape.Field) :=
    ⟨(FieldLimit.continuous_shift ..).measurable,
      congrArg ProbabilityMeasure.toMeasure (ht.translation s 0)⟩
  let X := x / (t-s)^(2/3:ℝ)
  let Y := y / (t-s)^(2/3:ℝ)
  let E := {M : Landscape.Field | a < |kh hh M (X,Y) + (X-Y)^2|}
  refine (measureReal_mono (s₂ := FieldLimit.shift s 0 ⁻¹' E) ?_).trans
    ((ENNReal.toReal_mono (measure_ne_top _ _) (hm.measure_preimage_le E)).trans (h hh X Y a ha))
  intro M hM
  change a < |kh hh (FieldLimit.shift s 0 M) (X,Y) + (X-Y)^2|
  have hs : (t-s)^((-1:ℝ)/3) * (a*(t-s)^(1/3:ℝ)) = a := by
    rw [mul_left_comm,← Real.rpow_add hh]
    norm_num
  rw [normalize_shift hst x y M,abs_mul,abs_of_pos (by positivity : 0 < (t-s)^((-1:ℝ)/3))]
  exact hs ▸ mul_lt_mul_of_pos_left hM (by positivity : 0 < (t-s)^((-1:ℝ)/3))

/-- Lemma 13.2, with exactly the single-point hypothesis on the rescaled kernels. -/
theorem lemma_13_2_single (ht : T1 ν) (hp : Single ν) : T2 ν :=
  lemma_13_2 ht.composition (prescribed_of_single ht hp)

end LPP.ParabolicBox
