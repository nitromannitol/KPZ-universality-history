module

public import LPP.Layer.DirectionPower
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Velocity gap relative to both widths, p. 90 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Layer

/-- The selected label controls a dyadic multiple YU between 4T and
8T. A smaller-height width comparison costs a single factor N. -/
theorem direction_gap {R L T U W w Y V N M d τ q : ℝ}
    (hR : 0 < R) (hL : 0 < L) (hT : 0 < T) (hU : 0 < U)
    (hW : 0 < W) (hw : 0 < w) (hN : 0 < N) (hM : 0 < M) (hd : 0 < d) (hτ : 0 < τ)
    (h₁ : 100*R^2 ≤ d*L) (h₂ : 100*R^2*(8*N*M) ≤ d*L^τ)
    (hsel : L*(W/T) ≤ w/U) (hsmall : U ≤ T/L) (h₃ : 4*T ≤ Y*U) (h₄ : Y*U ≤ 8*T)
    (hq : d*(w/U) ≤ q) (hv : V ≤ N*(M*Y^(-τ)*(w/U)*(Y*U))) :
    100*R*max W V ≤ q*T/R := by
  have h₀ : 0 < w/U := div_pos hw hU
  have hy : L ≤ Y := by
    apply le_of_mul_le_mul_right _ hU
    linarith only [(le_div_iff₀ hL).mp hsmall,h₃,hT]
  have hy' := hL.trans_le hy
  have hp := h₂.trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hL.le hy hτ.le) hd.le)
  have ht : 100*R^2*(8*N*M)*Y^(-τ) ≤ d := by
    rw [Real.rpow_neg hy'.le,← div_eq_mul_inv,div_le_iff₀ (by positivity)]
    exact hp
  have ha : 100*R^2*W ≤ q*T := by
    have he : 100*R^2*(W/T) ≤ q := (mul_le_mul_of_nonneg_right h₁ (div_nonneg hW.le hT.le)).trans
      (by rw [mul_assoc]; exact (mul_le_mul_of_nonneg_left hsel hd.le).trans hq)
    rwa [← mul_div_assoc,div_le_iff₀ hT] at he
  have hb : 100*R^2*V ≤ q*T := by
    calc
      _ ≤ 100*R^2*(N*(M*Y^(-τ)*(w/U)*(8*T))) :=
        mul_le_mul_of_nonneg_left (hv.trans (mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left h₄ (by positivity)) hN.le)) (by positivity)
      _ = 100*R^2*(8*N*M)*Y^(-τ)*(w/U)*T := by ring
      _ ≤ q*T := mul_le_mul_of_nonneg_right
        ((mul_le_mul_of_nonneg_right ht h₀.le).trans hq) hT.le
  rw [le_div_iff₀ hR, show 100*R*max W V*R = 100*R^2*max W V by ring,
    mul_max_of_nonneg _ _ (by positivity)]
  exact max_le ha hb

end LPP.Layer
