module

public import LPP.Layer.DirectionPower
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Number and total effect of the short slabs in (7.8) -/

@[expose] public section
noncomputable section
open Set
namespace LPP.LowScore

variable {T H ε L R κ A a e c X : ℝ}

private theorem scale_identity (hT : 0 < T) (hH : 0 < H) (κ : ℝ) :
    T/H * (H/T)^(1-κ) = (T/H)^κ := by
  rw [show H/T = (T/H)⁻¹ by rw [inv_div],Real.inv_rpow (by positivity),
    ← Real.rpow_neg (by positivity),mul_comm (T/H),← Real.rpow_add_one (by positivity)]
  rw [show -(1-κ)+1 = κ by ring]

/-- Round down to complete slabs in a common interval of εT/R rows.
The gain from their combined short scales pays for both outer pieces
and for the endpoint correction. -/
theorem slab_count (hT : 0 < T) (hH : 0 < H) (hε : ε ∈ Ioc (0:ℝ) 1)
    (hR : 1 ≤ R) (hκ : 0 < κ) (hc : 0 < c) (hX : 0 < X) (he : 0 < e) (hA : e ≤ A)
    (hL : L ≤ T/H) (h₁ : 100*R^2 ≤ ε*L)
    (h₂ : 100*R^2*((4*X+1+1/e)/c) ≤ ε*L^κ) (hl : 0 < L)
    (hcost : c*(H/T)^(1-κ) ≤ a/A) :
    ∃ q : ℕ, (q:ℝ) ≤ T/H ∧ (q:ℝ)*H ≤ ε*(T/R) ∧
      (4*X+1)*R*A + 1 ≤ (q:ℝ)*a := by
  have hε' := hε.1
  have hr := zero_lt_one.trans_le hR
  have ha := he.trans_le hA
  let f := ε*(T/H)/R
  have hf : 2 ≤ f := by
    unfold f
    rw [le_div_iff₀ hr]
    linarith only [h₁,mul_le_mul_of_nonneg_left hL hε'.le,
      le_self_pow₀ hR (by decide : (2:ℕ) ≠ 0),hr]
  have hf' : 0 ≤ f := by linarith
  let q := ⌊f⌋₊
  have hq : (q:ℝ) ≤ f := Nat.floor_le hf'
  have hq' : f/2 ≤ q := by
    unfold q
    linarith only [hf,Nat.lt_floor_add_one f]
  have hsmall := (le_div_iff₀ hr).mp hq
  refine ⟨q,hq.trans ((div_le_self (by positivity) hR).trans
    (mul_le_of_le_one_left (by positivity) hε.2)),?_,?_⟩
  · rw [← mul_div_assoc,le_div_iff₀ hr]
    have h := mul_le_mul_of_nonneg_right hsmall hH.le
    rw [mul_assoc ε,div_mul_cancel₀ _ hH.ne'] at h
    linarith only [h]
  have h₃ := h₂.trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hl.le hL hκ.le) hε'.le)
  rw [← mul_div_assoc,div_le_iff₀ hc] at h₃
  have h₄ : (4*X+1+1/e)*R ≤ f/2*(c*(H/T)^(1-κ)) := by
    have h₅ : f/2*(c*(H/T)^(1-κ)) = ε*(T/H)^κ*c/(2*R) := by
      rw [← scale_identity hT hH κ]
      unfold f
      ring
    rw [h₅,le_div_iff₀ (by positivity)]
    linarith only [h₃,show 0 < R^2*(4*X+1+1/e) by positivity]
  have h₅ := h₄.trans (mul_le_mul hq' hcost (by positivity) (by positivity))
  have h₆ := mul_le_mul_of_nonneg_right h₅ ha.le
  rw [mul_assoc (q:ℝ),div_mul_cancel₀ _ ha.ne'] at h₆
  refine le_trans ?_ h₆
  have h₇ := one_le_mul_of_one_le_of_one_le hR ((one_le_div he).mpr hA)
  rw [div_eq_mul_inv] at h₇
  rw [one_div]
  linarith only [h₇]

end LPP.LowScore
