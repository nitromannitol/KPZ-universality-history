module

public import LPP.Support.HeatKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Local domination of the Gaussian derivatives

For times between t/2 and 2t and spatial shifts of size at most one,
a single integrable quadratic polynomial times a Gaussian controls
the kernel and its first two spatial derivatives.
-/

@[expose] public section
noncomputable section
open MeasureTheory Real Set

namespace LPP.Support

variable {t s a x : ℝ}

private def envelope (t a y : ℝ) : ℝ :=
  ((√(2 * π * (t/2)))⁻¹ * exp (1/(4*t))) * exp (-(1/(8*t)) * (y-a)^2)

private theorem envelope_nonneg (t a y : ℝ) : 0 ≤ envelope t a y := by
  unfold envelope
  positivity

private theorem heatKernel_bound (ht : 0 < t) (hs : s ∈ Icc (t/2) (2*t))
    (hx : |x-a| ≤ 1) (y : ℝ) : heatKernel s x y ≤ envelope t a y := by
  have hs' := (half_pos ht).trans_le hs.1
  have h₁ : (√(2 * π * s))⁻¹ ≤ (√(2 * π * (t/2)))⁻¹ :=
    inv_anti₀ (by positivity) (sqrt_le_sqrt (mul_le_mul_of_nonneg_left hs.1 (by positivity)))
  have h₂ : -(y-x)^2 / (2*s) ≤ 1/(4*t) + -(1/(8*t)) * (y-a)^2 := by
    have he := div_le_div_of_nonneg_left (sq_nonneg (y-x)) (by positivity : 0 < 2*s)
      (show 2*s ≤ 4*t by linarith only [hs.2])
    rw [neg_div]
    refine (neg_le_neg he).trans ?_
    have h₃ : (x-a)^2 ≤ 1 := by nlinarith only [sq_le_sq.mpr (by simpa using hx : |x-a| ≤ |(1:ℝ)|)]
    field_simp
    nlinarith only [h₃, sq_nonneg (y-x-(x-a))]
  have h₄ := exp_le_exp.mpr h₂
  rw [exp_add] at h₄
  unfold heatKernel envelope
  conv_rhs => rw [mul_assoc]
  exact mul_le_mul h₁ h₄ (exp_pos _).le (by positivity)

private theorem envelope_integrable (ht : 0 < t) (a : ℝ) :
    Integrable (envelope t a) ∧
      Integrable (fun y => envelope t a y * (2*(y-a)^2 + 3)) := by
  let c := (√(2 * π * (t/2)))⁻¹ * exp (1/(4*t))
  let b := 1/(8*t)
  have hb : 0 < b := by unfold b; positivity
  have h₁ : Integrable (envelope t a) :=
    ((integrable_exp_neg_mul_sq hb).comp_sub_right a).const_mul c
  have h₂ : Integrable (fun y : ℝ => y^2 * exp (-b * y^2)) := by
    simpa only [rpow_two] using integrable_rpow_mul_exp_neg_mul_sq hb (by norm_num : (-1:ℝ) < 2)
  refine ⟨h₁, (((h₂.comp_sub_right a).const_mul (2*c)).add (h₁.const_mul 3)).congr ?_⟩
  filter_upwards with y
  change 2*c * ((y-a)^2 * exp (-b * (y-a)^2)) + 3 * (c * exp (-b * (y-a)^2)) =
    c * exp (-b * (y-a)^2) * (2*(y-a)^2+3)
  ring

theorem heatKernel_local_bound (ht : 0 < t) (a : ℝ) :
    ∃ D : ℝ → ℝ, Integrable D ∧ ∀ y s x, s ∈ Icc (t/2) (2*t) → |x-a| ≤ 1 →
      |heatKernel s x y| ≤ D y ∧ |heatKernelX s x y| ≤ D y ∧ |heatKernelXX s x y| ≤ D y := by
  let m := t/2
  let G := envelope t a
  let R := fun y => 2*(y-a)^2 + 3
  obtain ⟨hg,hr⟩ := envelope_integrable ht a
  have hm : 0 < m := half_pos ht
  refine ⟨fun y => G y + G y * R y / m + (G y * R y / m^2 + G y/m),
    (hg.add (hr.div_const m)).add ((hr.div_const _).add (hg.div_const _)), ?_⟩
  intro y s x hs hx
  have hs' := hm.trans_le hs.1
  have hG : 0 ≤ G y := envelope_nonneg _ _ _
  have hR : 0 ≤ R y := by unfold R; positivity
  have h₀ : |heatKernel s x y| ≤ G y := by
    rw [abs_of_nonneg (show 0 ≤ heatKernel s x y by unfold heatKernel; positivity)]
    exact heatKernel_bound ht hs hx y
  have hsq : (x-a)^2 ≤ 1 := by nlinarith only [sq_le_sq.mpr (by simpa using hx : |x-a| ≤ |(1:ℝ)|)]
  have h₁ : (y-x)^2 ≤ R y - 1 := by
    unfold R
    nlinarith only [hsq,sq_nonneg (y-a+(x-a))]
  have h₂ : |y-x| ≤ R y := by
    rw [abs_le]
    constructor <;> nlinarith only [h₁, sq_nonneg (y-x+1/2), sq_nonneg (y-x-1/2)]
  have h₃ : |heatKernelX s x y| ≤ G y * R y / m := by
    rw [heatKernelX, abs_mul, abs_div, abs_of_pos hs', mul_div_assoc]
    exact mul_le_mul h₀ (div_le_div₀ hR h₂ hm hs.1) (by positivity) hG
  have h₄ : |heatKernelXX s x y| ≤ G y * R y / m^2 + G y/m := by
    rw [heatKernelXX,abs_mul,mul_div_assoc,show G y/m = G y * (1/m) by ring,← mul_add]
    apply mul_le_mul h₀ _ (abs_nonneg _) hG
    refine (abs_sub _ _).trans ?_
    rw [abs_of_nonneg (by positivity : 0 ≤ (y-x)^2/s^2),
      abs_of_nonneg (by positivity : 0 ≤ 1/s)]
    exact add_le_add (div_le_div₀ hR (by linarith only [h₁]) (by positivity)
      (pow_le_pow_left₀ hm.le hs.1 _)) (div_le_div_of_nonneg_left zero_le_one hm hs.1)
  refine ⟨h₀.trans ?_,h₃.trans ?_,h₄.trans ?_⟩
  · exact le_add_of_le_of_nonneg (le_add_of_nonneg_right (by positivity)) (by positivity)
  · exact le_add_of_le_of_nonneg (le_add_of_nonneg_left hG) (by positivity)
  · exact le_add_of_nonneg_left (by positivity)

end LPP.Support
