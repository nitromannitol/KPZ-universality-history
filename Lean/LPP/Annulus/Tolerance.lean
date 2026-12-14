module

public import LPP.Annulus.Tilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Tolerance and size of a mesh at dyadic lag l, p. 111 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Frequency Contact

variable {c C D B M W V R q w z x : ℝ} {h : ℕ}

/-- The same factor of two pays the rounding loss at the initial cut. -/
theorem room (hc : 0 < c) (hB : 0 < B) (hM : 0 < M)
    (hz : 1 ≤ z) (hx : 0 < x) (hV : 1 ≤ V) (hw : w = c/64*z⁻¹*x)
    (hsmall : V ≤ M*(z^4)⁻¹*x) (hlarge : 128*(B+1)*M/c ≤ z^2) :
    B*z*V ≤ w-1 := by
  have hp := zero_lt_one.trans_le hz
  have hh : (B+1)*z*V ≤ w := by
    rw [hw]
    refine (mul_le_mul_of_nonneg_left hsmall (by positivity : 0 ≤ (B+1)*z)).trans ?_
    rw [div_le_iff₀ hc] at hlarge
    field_simp
    nlinarith only [hlarge,mul_pos (show 0 < B+1 by positivity) hM]
  nlinarith [one_le_mul_of_one_le_of_one_le hz hV]

theorem mesh_count (hc : 0 < c) (hC : 0 < C) (hD : 0 < D)
    (hz : 1 ≤ z) (hx : 0 < x) (hR : 1 ≤ R)
    (hw : w = c/64*z⁻¹*x) (hW : 0 ≤ W) (hb : W ≤ D*x) (hq : |q| *h ≤ C*x) :
    ((indices h (R*W) q w).card:ℝ) ≤ (128*(D+2*C)/c+13)*(R*z) := by
  have hz' := zero_lt_one.trans_le hz
  have hR' := zero_lt_one.trans_le hR
  have hw' : 0 < w := by rw [hw]; positivity
  have he : R*W+|q| *(2*h) ≤ (D+2*C)*R*x := by
    have hh := mul_le_mul_of_nonneg_left hb hR'.le
    have hi := mul_le_mul_of_nonneg_right hR (mul_pos hC hx).le
    linarith
  have hd : (R*W+|q| *(2*h)+6*w)/w ≤ 64*(D+2*C)/c*(R*z)+6 := by
    rw [div_le_iff₀ hw',add_mul]
    refine add_le_add (he.trans_eq ?_) le_rfl
    rw [hw]
    field_simp
  refine (indices_card hw' (mul_nonneg hR'.le hW) q h).trans ?_
  have hp := one_le_mul_of_one_le_of_one_le hR hz
  rw [add_mul (128*(D+2*C)/c),show 128*(D+2*C)/c = 2*(64*(D+2*C)/c) by ring]
  linarith only [hd,hp]

end LPP.Annulus
