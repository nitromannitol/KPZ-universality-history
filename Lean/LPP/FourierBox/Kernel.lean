module

public import LPP.FourierBox.Basic
public import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # The Gaussian Fourier kernel in two dimensions -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.FourierBox

variable {E : Type*} [MeasurableSpace E] {P Q : Measure ((ℝ × ℝ) × E)}
  {δ r : ℝ}

abbrev plane : Measure (ℝ × ℝ) := (volume : Measure ℝ).prod volume

def bell (u : ℝ) (x : ℝ × ℝ) := Real.exp (-u * (x.1^2+x.2^2))

def phase (ξ x : ℝ × ℝ) :=
  Complex.exp (Complex.I * ((ξ.1*x.1 + ξ.2*x.2 : ℝ) : ℂ))

@[simp] theorem norm_phase (ξ x : ℝ × ℝ) : ‖phase ξ x‖ = 1 := by
  simp [phase, Complex.norm_exp]

theorem phase_sub (ξ x y : ℝ × ℝ) : phase ξ (x-y) = phase ξ (-y) * phase ξ x := by
  simp only [phase,Prod.fst_sub,Prod.snd_sub,Prod.fst_neg,Prod.snd_neg, ← Complex.exp_add]
  congr 1
  push_cast
  ring

@[fun_prop] theorem continuous_phase :
    Continuous (fun w : (ℝ × ℝ) × (ℝ × ℝ) => phase w.1 w.2) := by unfold phase; fun_prop

theorem bell_pos (u : ℝ) (x : ℝ × ℝ) : 0 < bell u x := Real.exp_pos _

theorem bell_le {u : ℝ} (hu : 0 ≤ u) (x : ℝ × ℝ) : bell u x ≤ 1 :=
  Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hu) (by positivity))

theorem integrable_bell {u : ℝ} (hu : 0 < u) : Integrable (bell u) plane := by
  have h := integrable_exp_neg_mul_sq hu
  unfold bell
  simpa only [mul_add,Real.exp_add] using h.mul_prod h

theorem integral_bell : ∫ x, bell 1 x ∂plane = Real.pi := by
  unfold bell
  simp only [mul_add,Real.exp_add]
  rw [integral_prod_mul (fun t : ℝ => Real.exp (-1*t^2)) (fun t : ℝ => Real.exp (-1*t^2)), integral_gaussian, div_one,Real.mul_self_sqrt Real.pi_pos.le]

/-- Use the unnormalized Fourier transform, so the phase is i ξ⋅x. -/
theorem transform {u : ℝ} (hu : 0 < u) (x : ℝ × ℝ) :
    (∫ ξ, phase ξ x * (bell u ξ : ℂ) ∂plane) =
      ((Real.pi/u * bell (1/(4*u)) x : ℝ) : ℂ) := by
  let f (z t : ℝ) := Complex.exp (Complex.I * z * t) * Complex.exp (-(u:ℂ) * (t:ℂ)^2)
  have h (ξ : ℝ × ℝ) : phase ξ x * (bell u ξ : ℂ) = f x.1 ξ.1 * f x.2 ξ.2 := by
    unfold phase bell f
    push_cast
    simp only [← Complex.exp_add]
    congr 1
    ring
  simp_rw [h]
  rw [integral_prod_mul]
  have he (z : ℝ) : (∫ t, f z t) =
      ((Real.pi : ℂ) / u) ^ (1/2 : ℂ) * Complex.exp (-(z : ℂ)^2 / (4*u)) :=
    fourierIntegral_gaussian (b := (u : ℂ)) (by simpa using hu) z
  have hz : (Real.pi : ℂ) / u ≠ 0 := by exact_mod_cast (div_pos Real.pi_pos hu).ne'
  rw [he,he,mul_mul_mul_comm, ← Complex.cpow_add _ _ hz, ← Complex.exp_add,
    show (1/2 + 1/2 : ℂ) = 1 by norm_num, Complex.cpow_one]
  unfold bell
  push_cast
  congr 2
  ring

end LPP.FourierBox
