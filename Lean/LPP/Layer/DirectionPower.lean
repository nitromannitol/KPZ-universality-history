module

public import LPP.Frequency.Selection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Choosing the power in the shorter height selection, p. 90 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Layer

/-- A single polynomial in R covers both the cost of selecting a
shorter height and the required velocity separation at height 4T. -/
theorem direction_power {d E τ : ℝ} (hd : 0 < d) (hE : 1 ≤ E)
    (hτ : τ ∈ Ioc (0:ℝ) 1) (D P₀ : ℝ) :
    ∃ C P : ℝ, 1 ≤ C ∧ 1 ≤ P ∧ ∀ R : ℝ, 2 ≤ R →
      ∃ L : ℝ, 2 ≤ L ∧ 100*R^2 ≤ d*L ∧ 100*R^2*D ≤ d*L^τ ∧
        E*(2*L^P₀) ≤ C*R^P := by
  let G := max 1 (100*max 1 D / d)
  have hG : 1 ≤ G := le_max_left ..
  have hG' := zero_lt_one.trans_le hG
  have hE' := zero_lt_one.trans_le hE
  have hτ' := hτ.1
  let e := τ⁻¹*P₀
  refine ⟨max 1 (E*2*G^e), max 1 (2*e),le_max_left ..,le_max_left ..,?_⟩
  intro R hR
  have hR' : 1 ≤ R := by linarith only [hR]
  have hr := zero_lt_one.trans_le hR'
  let X := G*R^2
  have hX : 2 ≤ X := hR.trans ((le_self_pow₀ hR' (by decide : (2:ℕ) ≠ 0)).trans
    (le_mul_of_one_le_left (sq_nonneg R) hG))
  have hx : 1 ≤ X := by linarith only [hX]
  have hx' := zero_lt_one.trans_le hx
  let L := X^τ⁻¹
  have hL : X ≤ L := (Real.rpow_one _).symm.le.trans (Real.rpow_le_rpow_of_exponent_le
    hx ((one_le_inv₀ hτ').mpr hτ.2))
  have he : L^τ = X := by
    rw [show L = X^τ⁻¹ from rfl,← Real.rpow_mul hx'.le,inv_mul_cancel₀ hτ'.ne',Real.rpow_one]
  have hu : 100*R^2*max 1 D ≤ d*X := by
    have h : 100*max 1 D ≤ d*G := (div_le_iff₀' hd).mp (le_max_right ..)
    unfold X
    linarith only [mul_le_mul_of_nonneg_right h (sq_nonneg R)]
  refine ⟨L,hX.trans hL,(le_mul_of_one_le_right (by positivity) (le_max_left ..)).trans
    (hu.trans (mul_le_mul_of_nonneg_left hL hd.le)),?_,?_⟩
  · rw [he]
    exact (mul_le_mul_of_nonneg_left (le_max_right ..) (by positivity)).trans hu
  · have hpow : L^P₀ = G^e * R^(2*e) := by
      unfold L X e
      rw [← Real.rpow_mul hx'.le,Real.mul_rpow hG'.le (sq_nonneg _),
        ← Real.rpow_natCast_mul hr.le,Nat.cast_ofNat]
    rw [hpow,← mul_assoc,← mul_assoc]
    exact mul_le_mul (le_max_right ..)
      (Real.rpow_le_rpow_of_exponent_le hR' (le_max_right ..)) (by positivity)
      (zero_le_one.trans (le_max_left ..))

/-- Enclose 4T by a dyadic multiple of the smaller height U. -/
theorem direction_index {T U : ℤ} (hU : 0 < U) (h : U ≤ T) :
    ∃ l : ℕ, 4*T ≤ (2:ℤ)^l*U ∧ (2:ℤ)^l*U ≤ 8*T := by
  have hu : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have hh : 1 ≤ 4*(T:ℝ)/U := (one_le_div hu).mpr
    (by linarith only [hu, (Int.cast_le (R := ℝ)).mpr h])
  obtain ⟨l,h₁,h₂⟩ := exists_nat_pow_near hh (by norm_num : (1:ℝ) < 2)
  refine ⟨l+1,by exact_mod_cast ((div_lt_iff₀ hu).mp h₂).le,?_⟩
  have h₃ : (2:ℝ)^(l+1)*U ≤ 8*T := by
    rw [pow_succ']
    linarith only [(le_div_iff₀ hu).mp h₁]
  exact_mod_cast h₃

end LPP.Layer
