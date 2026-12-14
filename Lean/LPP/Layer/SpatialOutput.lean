module

public import LPP.Layer.SpatialBack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # One-sided spatial estimates from a stationary field, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Stationary LowerTail

private theorem linear_le_power {t R θ : ℝ} (ht : 0 ≤ t) (hu : t ≤ 2*R)
    (hR : 1 ≤ R) (hθ : θ ∈ Ioc (0:ℝ) 1) : t ≤ 2*R*t^θ := by
  have h : 1 ≤ 2*R := by linarith
  rcases ht.eq_or_lt with rfl | hpos
  · positivity
  rcases le_total t 1 with h₁ | h₁
  · exact (Real.rpow_one t).symm.le.trans
      ((Real.rpow_le_rpow_of_exponent_ge hpos h₁ hθ.2).trans
        (le_mul_of_one_le_left (by positivity) h))
  · exact hu.trans (le_mul_of_one_le_right (by linarith) (Real.one_le_rpow h₁ hθ.1.le))

theorem delta_same_layer {a b : Site} {W : ℝ} (v c₀ : ℝ) (T : ℤ) (ht : layer a = layer b)
    (hW : 0 < W) : delta v c₀ W T a b = |(b.1:ℝ)-a.1|/W := by
  rw [delta,ht,sub_self,abs_zero,zero_div,zero_add,x,x,ht,← sub_div,
    sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,abs_div,abs_of_pos hW]

theorem output_control {μ : Measure ℝ} [IsProbabilityMeasure μ] {s : State}
    {p' A d v c₀ W R σ M₁ M₂ θ : ℝ} {s₀ T : ℤ}
    (q : ℝ) (hA : 0 < A) (hW : 0 < W) (hR : 1 ≤ R) (hσ : |σ|=1)
    (hθ : θ ∈ Ioc (0:ℝ) 1) (h₂ : 0 ≤ M₂) (hs : ∀ x, Update x s)
    (hb : Beyond s v c₀ W R s₀ T σ)
    (hZ : ∀ a : Site, inWindow v c₀ W R s₀ T a → ∀ b : Site, inWindow v c₀ W R s₀ T b →
      |Z μ p' A b s - Z μ p' A a s| ≤ M₁*(delta v c₀ W T a b)^θ)
    (hd : |Shape.slope μ p' - d| ≤ M₂*A/W) :
    OutputControl (halfTurn 0 (weights s)) d q v c₀ W R s₀ T σ ((M₁+2*R*M₂)*A) θ := by
  intro i a b hi ha hz hu ht hj h₁ h₂'
  refine (K_back_signed d q hs hσ hb hi ha hz hu ht hj h₁ h₂').trans ?_
  have he : Profile.H (layer b) s b.1 - Profile.H (layer a) s a.1 - d*((b.1:ℝ)-a.1) =
      A*(Z μ p' A b s - Z μ p' A a s) + (Shape.slope μ p' - d)*((b.1:ℝ)-a.1) := by
    unfold Z
    rw [ht,← sub_div,mul_div_cancel₀ _ hA.ne']
    ring
  have hx : delta v c₀ W T a b ≤ 2*R := by
    rw [delta,ht,sub_self,abs_zero,zero_div,zero_add]
    exact (abs_sub _ _).trans ((add_le_add hz.2.2 ha.2.2).trans_eq (two_mul R).symm)
  have hz' := hZ a ha b hz
  rw [delta_same_layer v c₀ T ht hW] at hx hz'
  have ht' := linear_le_power (by positivity) hx hR hθ
  rw [he]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul,abs_of_pos hA,abs_mul]
  refine (add_le_add (mul_le_mul_of_nonneg_left hz' hA.le)
    (mul_le_mul_of_nonneg_right hd (abs_nonneg _))).trans ?_
  calc
    _ = A*(M₁*(|(b.1:ℝ)-a.1|/W)^θ) + M₂*A*(|(b.1:ℝ)-a.1|/W) := by ring
    _ ≤ _ := (add_le_add (le_refl _) (mul_le_mul_of_nonneg_left ht'
      (mul_nonneg h₂ hA.le))).trans_eq (by ring)

end LPP.Layer
