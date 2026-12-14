module

public import LPP.FourierBox.Kernel
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Uniform density bounds for the smoothed signed law -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.FourierBox

variable {E : Type*} [MeasurableSpace E] {P Q : Measure ((ℝ × ℝ) × E)}
  {δ r : ℝ}

variable [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
variable {ψ : E → ℝ} {R : ℝ}

def smear (P : Measure ((ℝ × ℝ) × E)) (ψ : E → ℝ) (R : ℝ) (s : ℝ × ℝ) : ℝ :=
  ∫ w, R^2 * bell (R^2) (w.1-s) * ψ w.2 ∂P

private def mode (P : Measure ((ℝ × ℝ) × E)) (ψ : E → ℝ) (u : ℝ) (s ξ : ℝ × ℝ) : ℂ :=
  phase ξ (-s) * bell u ξ * Λ P (fun z => ψ z) ξ.1 ξ.2

private theorem inversion (P : Measure ((ℝ × ℝ) × E)) [IsProbabilityMeasure P]
    (hm : Measurable ψ) (hb : ∀ z, |ψ z| ≤ 1) (hR : 0 < R) (s : ℝ × ℝ) :
    Integrable (mode P ψ (1/(4*R^2)) s) plane ∧
    (∫ ξ, mode P ψ (1/(4*R^2)) s ξ ∂plane) =
      ((4*Real.pi*smear P ψ R s : ℝ) : ℂ) := by
  let u := 1/(4*R^2)
  have hu : 0 < u := by unfold u; positivity
  let F (ξ : ℝ × ℝ) (w : (ℝ × ℝ) × E) :=
    phase ξ (w.1-s) * (bell u ξ : ℂ) * (ψ w.2 : ℂ)
  have hF : Integrable (Function.uncurry F) (plane.prod P) := by
    refine ((integrable_bell hu).comp_fst P).mono'
      (by unfold F Function.uncurry phase bell; fun_prop) (ae_of_all _ fun x => ?_)
    simp only [Function.uncurry,F,norm_mul,norm_phase,Complex.norm_real,
      Real.norm_eq_abs,one_mul,abs_of_pos (bell_pos _ _)]
    exact mul_le_of_le_one_right (bell_pos _ _).le (hb _)
  have he : mode P ψ u s = fun ξ => ∫ w, F ξ w ∂P := by
    funext ξ
    unfold mode Λ
    rw [← integral_const_mul]
    refine integral_congr_ae (ae_of_all _ fun w => ?_)
    change phase ξ (-s) * (bell u ξ : ℂ) * (phase ξ w.1 * ψ w.2) = _
    dsimp only [F]
    rw [phase_sub]
    ring
  change Integrable (mode P ψ u s) plane ∧ _
  rw [he]
  refine ⟨hF.integral_prod_left, ?_⟩
  rw [integral_integral_swap hF,smear, ← integral_const_mul, ← integral_complex_ofReal]
  refine integral_congr_ae (ae_of_all _ fun w => ?_)
  dsimp only [F]
  rw [integral_mul_const,transform hu,show 1 / (4*u) = R^2 by unfold u; field_simp]
  rw [show Real.pi/u = Real.pi*(4*R^2) by simp [u,div_eq_mul_inv]]
  push_cast
  ring

theorem Compares.smear_le (h : Compares P Q δ) (hδ : 0 ≤ δ)
    (hm : Measurable ψ) (hb : ∀ z, |ψ z| ≤ 1) (hR : 0 < R) (s : ℝ × ℝ) :
    |smear P ψ R s - smear Q ψ R s| ≤ δ := by
  let u := 1/(4*R^2)
  obtain ⟨hi,hi'⟩ := inversion P hm hb hR s
  obtain ⟨hj,hj'⟩ := inversion Q hm hb hR s
  have hd : ‖∫ ξ, mode P ψ u s ξ - mode Q ψ u s ξ ∂plane‖ ≤
      ∫ ξ, δ * bell 1 ξ ∂plane := by
    refine norm_integral_le_of_norm_le ((integrable_bell zero_lt_one).const_mul δ)
      (ae_of_all _ fun ξ => ?_)
    rw [mode,mode, ← mul_sub,norm_mul,norm_mul,norm_phase,one_mul,Complex.norm_real,
      Real.norm_eq_abs,abs_of_pos (bell_pos _ _)]
    refine (mul_le_of_le_one_left (norm_nonneg _) (bell_le
      (show 0 ≤ u by unfold u; positivity) ξ)).trans ?_
    simpa only [bell,neg_mul,one_mul] using h (fun z => (ψ z : ℂ)) (by fun_prop)
      (fun z => by simpa using hb z) ξ.1 ξ.2
  rw [integral_sub hi hj,hi',hj',← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs,
    ← mul_sub,abs_mul,abs_of_pos (show 0 < 4*Real.pi by positivity),
    integral_const_mul,integral_bell] at hd
  apply (mul_le_mul_iff_right₀ (show 0 < 4*Real.pi by positivity)).mp
  linarith only [hd,mul_nonneg Real.pi_pos.le hδ]

end LPP.FourierBox
