module

public import LPP.Slab.CompareHeightBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Absorbing the unknown tilted cost, Lemma 6.5, p. 76 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab
open LowerTail

/-- The power ν in the upper estimate on the tilted cost. -/
def tiltExponent (α β : ℝ) : ℝ := α * (1-β) / (1-α)

variable {α β C K D x y r T L : ℝ}

theorem tiltExponent_pos (hα : α ∈ Ioo (0:ℝ) 1) (hβ : β < 1) :
    0 < tiltExponent α β :=
  div_pos (mul_pos hα.1 (sub_pos.mpr hβ)) (sub_pos.mpr hα.2)

/-- Coefficient after substituting the bound on the width ratio. -/
def tiltFactor (C K β : ℝ) : ℝ := C^2 * (2*C*K)^β

/-- Use x = V/A, y = Aₕ/A and r = w_H(b)/wₕ(b). If both x and D
are bounded by T, the implicit bound becomes explicit in T. -/
theorem tilt_cost_substitute (hβ : 0 < β) (hC : 0 < C) (hK : 0 < K)
    (hy : 0 < y) (hr : 0 ≤ r) (ht : 0 < T)
    (hp : x ≤ C^2 * r^β * y) (hw : r*y ≤ C*K*(x+D)) (hx : x ≤ T) (hD : D ≤ T) :
    x ≤ tiltFactor C K β * T^β * y^(1-β) := by
  have h : r*y ≤ 2*C*K*T := by
    refine hw.trans ((mul_le_mul_of_nonneg_left (add_le_add hx hD)
      (mul_pos hC hK).le).trans_eq ?_)
    ring
  have hh := rpow_le_rpow (mul_nonneg hr hy.le) h hβ.le
  rw [mul_rpow hr hy.le,mul_rpow (by positivity) ht.le] at hh
  have he : y^β * y^(1-β) = y := by
    rw [← rpow_add hy, show β+(1-β)=1 by ring, rpow_one]
  calc
    x ≤ C^2 * r^β * y := hp
    _ = C^2 * (r^β*y^β) * y^(1-β) := by
      rw [mul_assoc (C^2) (r^β*y^β), mul_assoc (r^β), he, mul_assoc]
    _ ≤ C^2 * ((2*C*K)^β*T^β) * y^(1-β) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hh (sq_nonneg _)) (by positivity)
    _ = tiltFactor C K β * T^β * y^(1-β) := by unfold tiltFactor; ring

/-- If the tilted cost dominates DA, its ratio to the smaller cost
is bounded independently of the tilt and of D. -/
theorem tilt_cost_absorb (hβ : β ∈ Ioo (0:ℝ) 1) (hC : 0 < C) (hK : 0 < K)
    (hx : 0 < x) (hy : 0 < y) (hr : 0 ≤ r)
    (hp : x ≤ C^2 * r^β * y) (hw : r*y ≤ C*K*(x+D)) (hD : D ≤ x) :
    x ≤ (tiltFactor C K β)^((1-β)⁻¹) * y := by
  have hf : 0 < tiltFactor C K β := by unfold tiltFactor; positivity
  have hs := tilt_cost_substitute hβ.1 hC hK hy hr hx hp hw le_rfl hD
  rw [← div_le_iff₀ hy, le_rpow_inv_iff_of_pos (by positivity) hf.le (sub_pos.mpr hβ.2),
    div_rpow hx.le hy.le, div_le_iff₀ (by positivity), rpow_sub hx, rpow_one,
    div_le_iff₀ (by positivity)]
  exact hs.trans_eq (by ring)

end LPP.Slab
