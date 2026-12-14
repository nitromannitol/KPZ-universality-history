module

public import LPP.SlopeAnalytic.Parameter
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Diagonal derivative of the Gaussian-weighted local transform -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.SlopeTransform

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {r B T : ℝ}
  {L R D : Ω → ℝ} {p q : ℂ}


namespace Moments

variable (hm : Moments P r L R) (hl : Measurable L) (hr : Measurable R)
include hm hl hr

/-- When the local change vanishes, the real normalization implies that
the derivative of the Gaussian factor integrates to zero. -/
private theorem normal_deriv (m : ℝ) :
    (∫ w, term r m m (L w) (R w) 0 * factor r m (L w) 0 ∂P) = 0 := by
  have hz : ∀ᵐ _w ∂P, |(0 : ℝ)| ≤ 0 := ae_of_all _ fun _ => (abs_zero).le
  have h := (hm.parametric hl hr (D := fun _ => 0) measurable_const hz m m).2.comp_ofReal
  have he : (fun t : ℝ => ∫ w, term r t m (L w) (R w) 0 ∂P) = (fun _ => (1 : ℂ)) := by
    funext t
    simp only [term, Complex.ofReal_zero, mul_zero, zero_div, Complex.exp_zero, mul_one,
      Z_real, integral_complex_ofReal, (hm t m).2, Complex.ofReal_one]
  rw [he] at h
  exact h.unique (hasDerivAt_const m (1 : ℂ))

/-- The local change alone contributes on the diagonal. -/
theorem deriv_diagonal (hd : Measurable D) (hb : ∀ᵐ w ∂P, |D w| ≤ B) (m : ℝ) :
    deriv (fun p => ∫ w, term r p m (L w) (R w) (D w) ∂P) (m : ℂ) =
      (((∫ w, weightR r m m (L w) (R w) * D w ∂P) / 2 : ℝ) : ℂ) := by
  have hz : ∀ᵐ _w ∂P, |(0 : ℝ)| ≤ 0 := ae_of_all _ fun _ => (abs_zero).le
  have hi := (hm.parametric hl hr (D := fun _ => 0) measurable_const hz m m).1
  obtain ⟨hj,h⟩ := hm.parametric hl hr hd hb m m
  rw [h.deriv, ← sub_zero (∫ w, term r m m (L w) (R w) (D w) * factor r m (L w) (D w) ∂P),
    ← hm.normal_deriv hl hr m, ← integral_sub hj hi, ← integral_div,
    ← integral_complex_ofReal]
  refine integral_congr_ae (ae_of_all _ fun w => ?_)
  simp only [term, Z_real, factor, sub_self, zero_mul, zero_div, Complex.exp_zero, mul_one]
  push_cast
  ring

end Moments
end LPP.SlopeTransform
