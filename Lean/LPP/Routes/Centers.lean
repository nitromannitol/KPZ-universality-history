module

public import LPP.Routes.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Interpolated centers and separation of the two sides, p. 105 -/

@[expose] public section
noncomputable section

namespace LPP.Routes.Plan
open Layer LocalKernel RewardTubes

variable {p : Plan} {j : ℕ} {σ zmin L : ℝ}

@[simp] theorem z_zero (p : Plan) : p.z 0 = p.z₁ := by simp [z]

theorem z_last (hN : 0 < p.N) : p.z p.N = p.z₂ := by
  simp [z,div_self (by positivity : (p.N:ℝ) ≠ 0)]

theorem z_step (p : Plan) (j : ℕ) :
    p.z (j+1)-p.z j = (p.z₂-p.z₁)/p.N := by
  simp only [z,Nat.cast_add,Nat.cast_one]
  ring

theorem z_lower (ho : p.z₁ ≤ p.z₂) (j : ℕ) : p.z₁ ≤ p.z j := by
  unfold z
  linarith only [mul_nonneg (by positivity : 0 ≤ (j:ℝ)/p.N) (sub_nonneg.mpr ho)]

theorem z_upper (ho : p.z₁ ≤ p.z₂) (hj : j ≤ p.N) : p.z j ≤ p.z₂ := by
  have h : (j:ℝ)/p.N ≤ 1 := div_le_one_of_le₀ (Nat.cast_le.mpr hj) (by positivity)
  unfold z
  linarith only [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr ho)]

namespace Spatial

theorem min_pos (h : p.Spatial zmin L) : 0 < zmin := by
  linarith only [h.radius,h.gap]

theorem upper_pos (h : p.Spatial zmin L) : 0 < L :=
  h.min_pos.trans_le (h.start.trans (h.order.trans h.finish))

theorem alpha_pos (h : p.Spatial zmin L) : 0 < p.α :=
  lt_of_lt_of_le (div_pos one_pos (mul_pos zero_lt_two h.width)) h.rounding

theorem alpha_le (h : p.Spatial zmin L) : 2*p.α ≤ p.g/2 :=
  (le_add_of_nonneg_right (div_nonneg h.upper_pos.le (Nat.cast_nonneg _))).trans h.drift

theorem z_min (h : p.Spatial zmin L) (j : ℕ) : zmin ≤ p.z j :=
  h.start.trans (z_lower h.order j)

theorem z_max (h : p.Spatial zmin L) (hj : j ≤ p.N) : p.z j ≤ L :=
  (z_upper h.order hj).trans h.finish

theorem abs_center (h : p.Spatial zmin L) (hσ : |σ| = 1) (j : ℕ) :
    |σ*p.z j| = p.z j := by
  rw [abs_mul,hσ,one_mul,abs_of_pos (h.min_pos.trans_le (h.z_min j))]

theorem distance (h : p.Spatial zmin L) (hσ : |σ| = 1) (j : ℕ) :
    |σ*p.z (j+1) - σ*p.z j| ≤ L/p.N := by
  rw [← mul_sub,abs_mul,hσ,one_mul,z_step,abs_of_nonneg
    (div_nonneg (sub_nonneg.mpr h.order) (by positivity))]
  exact div_le_div_of_nonneg_right
    ((sub_le_self _ (h.min_pos.le.trans h.start)).trans h.finish) (by positivity)

theorem separation (h : p.Spatial zmin L) (hσ : |σ| = 1) (j : ℕ) :
    2*p.g < |σ*p.z j - (-σ)*p.z j| := by
  rw [neg_mul,sub_neg_eq_add,← two_mul,abs_mul,abs_of_pos zero_lt_two,h.abs_center hσ]
  linarith only [h.radius,h.gap,h.z_min j]

theorem reward_disjoint (h : p.Spatial zmin L) (hσ : |σ| = 1) (j : ℕ) :
    Disjoint (p.reward σ j) (p.reward (-σ) j) := by
  exact rounded_disjoint _ _ h.width _ h.rounding
    (lt_of_le_of_lt (by linarith only [h.alpha_le,h.radius]) (h.separation hσ j))

theorem link_disjoint (h : p.Spatial zmin L) (hσ : |σ| = 1) (j : ℕ) :
    Disjoint (p.link σ j) (p.link (-σ) j) := by
  refine Set.disjoint_left.mpr fun a ha hb => ?_
  change |x p.v (p.linkOrigin σ j) p.W a| ≤ p.g at ha
  change |x p.v (p.linkOrigin (-σ) j) p.W a| ≤ p.g at hb
  rw [linkOrigin,x_origin _ _ _ h.width,abs_sub_comm] at ha
  rw [linkOrigin,x_origin _ _ _ h.width] at hb
  exact (h.separation hσ j).not_ge ((abs_sub_le _ _ _).trans
    ((add_le_add ha hb).trans_eq (two_mul _).symm))

end Spatial
end LPP.Routes.Plan
