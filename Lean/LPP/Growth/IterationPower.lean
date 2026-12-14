module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Converting the number of doublings into a power bound, p. 70 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Growth

/-- If x grows by at most a factor K per step while y/x grows by
at least a factor two, then x is bounded by a sublinear power of y.
Choosing K strictly above two gives an exponent strictly above one half. -/
theorem width_iteration_power {K R D : ℝ} (hK : 2 < K) (hR : 0 < R) (hD : 0 < D) :
    ∃ C β : ℝ, 0 < C ∧ β ∈ Ioo (1/2 : ℝ) 1 ∧
      ∀ {x y : ℝ} {j : ℕ}, 0 < x → 0 ≤ y →
        x ≤ R * K^j → (2:ℝ)^j * x ≤ D*y → x ≤ C * y^β := by
  let γ := Real.log 2 / Real.log K
  let β := 1 / (γ + 1)
  have hk := one_lt_two.trans hK
  have hk' := zero_lt_one.trans hk
  have hlog := Real.log_pos hk
  have hγ : 0 < γ := div_pos (Real.log_pos one_lt_two) hlog
  have hγ' : γ < 1 := (div_lt_one hlog).mpr (Real.log_lt_log zero_lt_two hK)
  have hc : 0 < γ + 1 := by positivity
  have hβ : β ∈ Ioo (1/2:ℝ) 1 := by
    unfold β
    exact ⟨(lt_div_iff₀ hc).mpr (by linarith only [hγ']),
      (div_lt_one hc).mpr (by linarith only [hγ])⟩
  refine ⟨(R^γ * D)^β, β, by positivity, hβ, ?_⟩
  intro x y j hx hy hu hv
  have hkpow : (K^j)^γ = (2:ℝ)^j := by
    unfold γ
    rw [Real.rpow_def_of_pos (pow_pos hk' j),Real.log_pow,mul_assoc,
      mul_div_cancel₀ _ hlog.ne',Real.exp_nat_mul,Real.exp_log zero_lt_two]
  have he := Real.rpow_le_rpow hx.le hu hγ.le
  rw [Real.mul_rpow hR.le (pow_nonneg hk'.le _), hkpow] at he
  have hm : x^(γ+1) ≤ (R^γ * D)*y := by
    rw [Real.rpow_add_one hx.ne',mul_assoc]
    exact (mul_le_mul_of_nonneg_right he hx.le).trans
      (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hv (by positivity))
  have ht := Real.rpow_le_rpow (by positivity) hm (show 0 ≤ β by unfold β; positivity)
  rw [← Real.rpow_mul hx.le, show (γ+1) * β = 1 by
    unfold β
    rw [one_div, mul_inv_cancel₀ hc.ne'],Real.rpow_one,Real.mul_rpow (by positivity) hy] at ht
  exact ht

end LPP.Growth
