module

public import LPP.Contact.Intercept
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Centered second differences and the ratio estimate on compact slope intervals -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

def Q (f : ℝ → ℝ) (d x : ℝ) := (f (d+x) + f (d-x) - 2*f d)/x^2

def Ratio (f : ℝ → ℝ) (R : ℝ) : Prop :=
  ∃ C τ x₀ : ℝ, 0 < C ∧ 0 < τ ∧ 0 < x₀ ∧ ∀ d : ℝ, |d| ≤ R →
    ∀ x ∈ Ioc (0:ℝ) x₀, |Q f d (x/2) / Q f d x - 1| ≤ C*x^τ

theorem continuous_Q (hf : Continuous f) (x : ℝ) : Continuous (fun d => Q f d x) := by
  unfold Q
  fun_prop

theorem Q_lipschitz (hf : LipschitzWith 1 f) (d e x : ℝ) :
    |Q f d x - Q f e x| ≤ 4 * |d-e| / x^2 := by
  have h (a b : ℝ) : |f a - f b| ≤ |a - b| := by
    simpa only [Real.dist_eq,NNReal.coe_one,one_mul] using hf.dist_le_mul a b
  rw [Q,Q,← sub_div,abs_div,abs_of_nonneg (sq_nonneg x)]
  refine div_le_div_of_nonneg_right ?_ (sq_nonneg x)
  have ha := h (d+x) (e+x)
  have hb := h (d-x) (e-x)
  rw [add_sub_add_right_eq_sub] at ha
  rw [sub_sub_sub_cancel_right] at hb
  rw [abs_le]
  constructor <;> linarith only [abs_le.mp ha,abs_le.mp hb,abs_le.mp (h d e)]

theorem Q_pos (hf : Differentiable ℝ f) (hg : StrictMono (deriv f)) (d : ℝ)
    (hx : 0 < x) : 0 < Q f d x := by
  obtain ⟨u,hu,he⟩ := exists_hasDerivAt_eq_slope f (deriv f) (show d-x < d by linarith)
    hf.continuous.continuousOn (fun y _ => (hf y).hasDerivAt)
  obtain ⟨v,hv,he'⟩ := exists_hasDerivAt_eq_slope f (deriv f) (show d < d+x by linarith)
    hf.continuous.continuousOn (fun y _ => (hf y).hasDerivAt)
  have ha := hg (hu.2.trans hv.1)
  rw [he,he',show d-(d-x)=x by ring,
    add_sub_cancel_left,div_lt_div_iff_of_pos_right hx] at ha
  unfold Q
  exact div_pos (by linarith) (by positivity)

open Shape Landscape Contact

theorem strictMono_deriv_intercept {μ : Measure ℝ} [IsProbabilityMeasure μ]
    (hμ : ConditionB μ) : StrictMono (deriv (intercept (simplex μ))) := by
  intro d e hde
  rw [(hasDerivAt_intercept hμ d).deriv,(hasDerivAt_intercept hμ e).deriv]
  exact neg_lt_neg (strictAnti_velocity hμ hde)

theorem Q_intercept_pos {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
    (d : ℝ) (hx : 0 < x) : 0 < Q (intercept (simplex μ)) d x :=
  Q_pos (fun x => (hasDerivAt_intercept hμ x).differentiableAt)
    (strictMono_deriv_intercept hμ) d hx

end LPP.Curvature
