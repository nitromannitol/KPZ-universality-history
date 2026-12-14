module

public import LPP.Deficit.ClipTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A uniform strict bound on the moment generating function, p. 100 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit

private theorem exp_error (x : ℝ) :
    Real.exp x - 1 - x ≤ 2*x^2*Real.exp |x| := by
  have he : 1 ≤ Real.exp |x| := Real.one_le_exp (abs_nonneg _)
  rcases le_total |x| 1 with h | h
  · refine ((le_abs_self _).trans (Real.abs_exp_sub_one_sub_id_le h)).trans ?_
    refine le_trans ?_ (le_mul_of_one_le_right (by positivity) he)
    linarith only [sq_nonneg x]
  · have hx := le_self_pow₀ h (by decide : (2:ℕ) ≠ 0)
    rw [sq_abs] at hx
    have ha : Real.exp x ≤ Real.exp |x| := Real.exp_le_exp.mpr (le_abs_self _)
    have hb := Real.add_one_le_exp |x|
    have hc := le_mul_of_one_le_left (Real.exp_pos |x|).le (h.trans hx)
    linarith only [ha,hb,hc,neg_le_abs x]

theorem moment_taylor {κ t : ℝ} (hκ : 0 < κ) (ht : 0 < t) (htκ : t ≤ κ/2) (x : ℝ) :
    Real.exp (t*x) ≤ 1+t*x + (2*(4/κ)^2*t^2)*Real.exp (κ*|x|) := by
  have hx : 0 ≤ κ/4*|x| := by positivity
  have he : κ/4*|x| ≤ Real.exp (κ/4*|x|) :=
    (le_add_of_nonneg_right zero_le_one).trans (Real.add_one_le_exp _)
  have hb := pow_le_pow_left₀ hx he 2
  rw [sq (Real.exp _),← Real.exp_add,show κ/4*|x|+κ/4*|x| = κ/2*|x| by ring] at hb
  have hub : x^2 ≤ (4/κ)^2*Real.exp (κ/2*|x|) := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hb (by positivity))
    rw [← mul_pow,← mul_assoc,show 4/κ*(κ/4)=1 by field_simp,one_mul,sq_abs]
  have hub' := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right htκ (abs_nonneg x))
  have he' := exp_error (t*x)
  rw [abs_mul,abs_of_pos ht,mul_pow] at he'
  have hprod := mul_le_mul hub hub' (Real.exp_pos _).le (by positivity)
  rw [mul_assoc,← Real.exp_add,show κ/2*|x|+κ/2*|x| = κ*|x| by ring] at hprod
  linarith only [he',mul_le_mul_of_nonneg_left hprod (sq_nonneg t)]

/-- Every sufficiently small tilt works. This allows the same tilt on the
last incomplete interval, which has a separate exponential bound. -/
theorem moment_contraction {κ C : ℝ} (hκ : 0 < κ) (hC : 0 < C) :
    ∃ t₀ : ℝ, 0 < t₀ ∧ ∀ t ∈ Ioc (0:ℝ) t₀, t*κ/2 ∈ Ioo (0:ℝ) 1 ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
        {Y : Ω → ℝ}, Integrable Y P → (∫ ω, Y ω ∂P) ≤ -κ →
        Integrable (fun ω => Real.exp (κ*|Y ω|)) P →
        (∫ ω, Real.exp (κ*|Y ω|) ∂P) ≤ C →
        Integrable (fun ω => Real.exp (t*Y ω)) P ∧
        (∫ ω, Real.exp (t*Y ω) ∂P) ≤ 1-t*κ/2 := by
  let D := 2*(4/κ)^2
  have hD : 0 < D := by unfold D; positivity
  refine ⟨min (κ/2) (min (1/κ) (κ/2/(D*C))),by positivity,?_⟩
  intro t ht
  obtain ⟨ht',ht₀⟩ := ht
  obtain ⟨htκ,hb⟩ := le_min_iff.mp ht₀
  obtain ⟨h₁,h₂⟩ := le_min_iff.mp hb
  rw [le_div_iff₀ hκ] at h₁
  rw [le_div_iff₀ (mul_pos hD hC)] at h₂
  refine ⟨⟨by positivity,by linarith only [h₁]⟩,?_⟩
  intro Ω inst P hP Y hy hmean he hbound
  have hi : Integrable (fun ω => Real.exp (t*Y ω)) P := by
    refine he.mono' (Real.continuous_exp.comp_aestronglyMeasurable
      (hy.const_mul t).aestronglyMeasurable) (.of_forall fun ω => ?_)
    rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_exp]
    exact (mul_le_mul_of_nonneg_left (le_abs_self _) ht'.le).trans
      (mul_le_mul_of_nonneg_right (htκ.trans (half_le_self hκ.le)) (abs_nonneg _))
  refine ⟨hi,?_⟩
  have h₃ := (integrable_const (μ:=P) (1:ℝ)).fun_add (hy.const_mul t)
  have h₄ := he.const_mul (D*t^2)
  refine (integral_mono hi (h₃.fun_add h₄)
    (fun ω => moment_taylor hκ ht' htκ (Y ω))).trans ?_
  rw [integral_add h₃ h₄,integral_add (integrable_const 1) (hy.const_mul t),
    integral_const,probReal_univ,one_smul,integral_const_mul,integral_const_mul]
  linarith only [mul_le_mul_of_nonneg_left hmean ht'.le,
    mul_le_mul_of_nonneg_left hbound (by positivity : 0 ≤ D*t^2),
    mul_le_mul_of_nonneg_left h₂ ht'.le]

end LPP.Deficit
