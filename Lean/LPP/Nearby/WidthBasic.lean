module

public import LPP.Nearby.Measure
public import LPP.Nearby.Sublevel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # From upper mass bounds to a short sublevel, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {z s γ ε η θ A K X Y R Δ t : ℝ}

/-- On the exponential scale the first power controls the large-radius
case. The square of that power absorbs the mass coefficient X. -/
theorem width_exponents (hε : 0 < ε) (hη : 10*ε ≤ η) (hθ : θ ≤ ε) (l : ℕ) :
    (2:ℝ)^(-η*l) ≤ (2:ℝ)^(-4*ε*l) ∧
      (2:ℝ)^(θ*l)*(2:ℝ)^(-η*l) ≤ ((2:ℝ)^(-4*ε*l))^2 := by
  have hl : 0 ≤ (l:ℝ) := Nat.cast_nonneg l
  have hb : (1:ℝ) ≤ 2 := by norm_num
  constructor
  · exact Real.rpow_le_rpow_of_exponent_le hb
      (mul_le_mul_of_nonneg_right (by linarith only [hε,hη]) hl)
  · rw [← Real.rpow_add (by norm_num : (0:ℝ) < 2),
      ← Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2)]
    apply Real.rpow_le_rpow_of_exponent_le hb
    push_cast
    linarith only [mul_le_mul_of_nonneg_right hη hl, mul_le_mul_of_nonneg_right hθ hl,
      mul_nonneg hε.le hl]

/-- If the interval of radius 4s/D lies inside the controlled range,
(6.26) gives a quadratic inequality in D. Otherwise the size of the
radius gives a direct bound on D. -/
theorem sublevel_of_mass (hμ : ConditionB μ) (hz : (∫ x, x ∂μ) < z)
    (hγ : 0 < γ) (hA : 0 < A) (hK : 0 < K) (hR : 0 < R) (hΔ : 0 < Δ)
    (hX : 0 < X) (ht : 0 < t) (hY : Y ≤ t) (hXY : X*Y ≤ t^2)
    (hs : 0 < s) (hu : s ≤ A*Y*R*Δ)
    (hleft : (∫ x, x ∂μ) < z - γ*Δ)
    (hm : ∀ u ∈ Ioc (0:ℝ) (γ*Δ), mass μ z u ≤ K*X*R*u/Δ) :
    sublevelLength μ z s ≤ max (4*A/γ) (Real.sqrt (16*K*A)) * t * R := by
  let D := sublevelLength μ z s
  have hD : 0 < D := sublevel_pos hμ hz hs
  have hr : 0 < 4*s/D := by positivity
  rcases le_or_gt (4*s/D) (γ*Δ) with hh | hh
  · have hl := hleft.trans_le (sub_le_sub_left hh z)
    have hb : D/4 ≤ mass μ z (4*s/D) := by
      rw [mass_eq hμ hr.le hl]
      exact sublevel_large_radius hμ hz hs hl
    have hf := hb.trans (hm _ ⟨hr,hh⟩)
    have hsq : D^2 ≤ (Real.sqrt (16*K*A)*t*R)^2 := by
      rw [mul_pow, mul_pow, Real.sq_sqrt (by positivity)]
      calc
        D^2 ≤ 16*K*X*R*s/Δ := by
          field_simp at hf ⊢
          linarith only [hf]
        _ ≤ 16*K*X*R*(A*Y*R*Δ)/Δ := div_le_div_of_nonneg_right
          (mul_le_mul_of_nonneg_left hu (by positivity)) hΔ.le
        _ = 16*K*A*(X*Y)*R^2 := by field_simp
        _ ≤ _ := mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left hXY (by positivity)) (sq_nonneg R)
    exact (le_of_sq_le_sq hsq (by positivity)).trans
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_right ..) ht.le) hR.le)
  · have hj : s ≤ A*t*R*Δ := hu.trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hY hA.le) hR.le) hΔ.le)
    have hs' : γ*Δ*D ≤ 4*(A*t*R*Δ) :=
      ((lt_div_iff₀ hD).mp hh).le.trans (mul_le_mul_of_nonneg_left hj (by norm_num))
    have hl : D ≤ 4*A/γ*t*R := by
      field_simp at hs' ⊢
      linarith only [hs']
    exact hl.trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (le_max_left ..) ht.le) hR.le)

end LPP.Nearby
