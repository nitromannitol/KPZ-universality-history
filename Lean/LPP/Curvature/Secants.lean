module

public import LPP.Curvature.Intercept
public import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Inverse slope bounds and the exact curvature identity -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

open Shape Contact Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w : ℝ}
variable (hμ : ConditionB μ) (hr : LocalRatio (intercept (simplex μ)))
include hμ hr

theorem simplex_second (hv : v ∈ Ioo (0:ℝ) 1) :
    HasDerivAt (deriv (simplex μ))
      (-(deriv (deriv (intercept (simplex μ))) (deriv (simplex μ) v))⁻¹) v := by
  rw [← inv_neg]
  exact HasDerivAt.of_local_left_inverse (continuousAt_deriv_simplex hμ hv)
    (velocity_deriv hμ hr _) (neg_ne_zero.mpr (intercept_second_pos hμ hr _).ne')
      (by filter_upwards [Ioo_mem_nhds hv.1 hv.2] with y hy; exact velocity_deriv_simplex hμ hy)

theorem simplex_second_neg (hv : v ∈ Ioo (0:ℝ) 1) :
    deriv (deriv (simplex μ)) v < 0 := by
  rw [(simplex_second hμ hr hv).deriv]
  exact neg_neg_of_pos (inv_pos.mpr (intercept_second_pos hμ hr _))

theorem secant (hde : d < e) : ∃ z ∈ Ioo d e, velocity μ d - velocity μ e =
    deriv (deriv (intercept (simplex μ))) z * (e-d) := by
  obtain ⟨z,hz,he⟩ := exists_hasDerivAt_eq_slope (velocity μ)
    (fun t => -deriv (deriv (intercept (simplex μ))) t) hde
    (continuous_velocity hμ).continuousOn (fun t _ => velocity_deriv hμ hr t)
  rw [eq_div_iff (sub_pos.mpr hde).ne'] at he
  exact ⟨z,hz,by linarith⟩

theorem velocity_lower {c : ℝ} (hl : ∀ z, |z| ≤ R →
    c ≤ deriv (deriv (intercept (simplex μ))) z)
    (hd : |d| ≤ R) (he : |e| ≤ R) :
    c * |d-e| ≤ |velocity μ d - velocity μ e| := by
  wlog hde : d ≤ e
  · rw [abs_sub_comm d e,abs_sub_comm (velocity μ d)]
    exact this hμ hr hl he hd (le_of_not_ge hde)
  rcases hde.eq_or_lt with h|h
  · subst e
    simp
  obtain ⟨z,hz,hz'⟩ := secant hμ hr h
  have hb := hl z (abs_le.mpr ⟨(abs_le.mp hd).1.trans hz.1.le,hz.2.le.trans (abs_le.mp he).2⟩)
  rw [abs_of_pos (sub_pos.mpr (strictAnti_velocity hμ h)),hz',abs_sub_comm,
    abs_of_pos (sub_pos.mpr h)]
  exact mul_le_mul_of_nonneg_right hb (sub_nonneg.mpr h.le)

end LPP.Curvature
