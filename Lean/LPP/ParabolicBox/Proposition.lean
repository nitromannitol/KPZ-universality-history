module

public import LPP.ParabolicBox.Tilt
public import LPP.ParabolicBox.Square
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Lemma 13.2, the two-endpoint parabolic bound, pp. 147–148 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h p b x y z s t u a A C c : ℝ}

theorem passed.rectangle (hh : 0 < h) (p b : ℝ)
    (hp : passed (tilt hh p b M) a A) (ha : 1 ≤ a) (hA : 0 ≤ A) (hj : Composition M)
    (hx : x ∈ Icc p (p+1)) (hy : y ∈ Icc (p+b) (p+b+1)) :
    |kh hh M (x,y) + (x-y)^2| ≤ multiplier A*a := by
  rw [unit_value hh p b]
  exact hp.square ha hA (joins_tilt hh p b hj)
    ⟨sub_nonneg.mpr hx.1,by linarith [hx.2]⟩
    ⟨sub_nonneg.mpr hy.1,by linarith [hy.2]⟩

/-- The constants are independent of the common duration and both locations. -/
theorem lemma_13_2 (hc : ∀ᵐ M ∂(ν : Measure Landscape.Field), Composition M)
    (ht : Prescribed ν) : T2 ν := by
  obtain ⟨C,c,hC,hc',hf⟩ := ht
  have hp : PointTail ν id C c := @hf
  let L := multiplier (growth c)
  have hL : 1 ≤ L := multiplier_one (growth_pos hc').le
  have hl := zero_lt_one.trans_le hL
  refine ⟨max (Real.exp c) (100*C),c/L,by positivity,by positivity,?_⟩
  intro h hh u v a ha
  by_cases hhi : L ≤ a
  · have ha' := (one_le_div hl).mpr hhi
    have he := (point_tilt hh u (v-u) hp).fail_passed hC hc' ha'
    rw [show -(c/L)*a = -c*(a/L) by ring]
    refine le_trans ?_ (he.trans (mul_le_mul_of_nonneg_right (le_max_right ..)
      (Real.exp_pos _).le))
    refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
    filter_upwards [hc] with M hj
    rintro ⟨x,hx,y,hy,hbad⟩ hgood
    have hm := passed.rectangle hh u (v-u) hgood ha' (growth_pos hc').le hj hx
      (show y ∈ Icc (u+(v-u)) (u+(v-u)+1) by simpa using hy)
    change _ ≤ L*(a/L) at hm
    rw [mul_div_cancel₀ _ hl.ne'] at hm
    exact hbad.not_ge hm
  refine le_trans measureReal_le_one ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_left ..) (Real.exp_pos _).le)
  rw [← Real.exp_add,Real.one_le_exp_iff]
  have hh' := mul_le_mul_of_nonneg_left ((not_le.mp hhi).le) hc'.le
  field_simp
  linarith

end LPP.ParabolicBox
