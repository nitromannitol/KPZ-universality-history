module

public import LPP.Slab.ShellScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Summing stretched exponential bounds over dyadic shells, p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real
open scoped ENNReal

namespace LPP.Slab

variable {D c χ d γ z : ℝ}

private theorem shell_exp {q b v : ℝ} (hq : 1 < q) (hb : 0 < b) (hv : 1 ≤ v)
    (i : ℕ) :
    exp (-b * (v * q^i)) ≤ exp (-b * v) * exp (-b * (q-1))^i := by
  have hi := one_add_mul_sub_le_pow (by linarith : -1 ≤ q) i
  have hm : v + i * (q-1) ≤ v * q^i := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hi (zero_le_one.trans hv))
    rw [mul_add,mul_one]
    exact add_le_add le_rfl (le_mul_of_one_le_left
      (mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr hq.le)) hv)
  rw [← exp_nat_mul, ← exp_add, exp_le_exp]
  linarith only [mul_le_mul_of_nonneg_left hm hb.le]

private theorem shell_threshold (hd : 0 < d) (hz : 1 ≤ z) (i : ℕ) :
    -c * ((d * z^γ * ((2:ℝ)^i)^γ)^χ) =
      -(c*d^χ) * (z^(γ*χ) * ((2:ℝ)^(γ*χ))^i) := by
  have hz' := zero_lt_one.trans_le hz
  rw [Real.mul_rpow (by positivity) (by positivity),
    Real.mul_rpow hd.le (by positivity), ← Real.rpow_mul hz'.le,
    ← Real.rpow_mul (by positivity), ← Real.rpow_natCast_mul (by norm_num : (0:ℝ) ≤ 2),
    mul_comm (i:ℝ), Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2)]
  ring

variable {Ω : Type*} [MeasurableSpace Ω]

/-- The sum over shells keeps stretched exponential decay in the
original level. No independence or measurability is needed. -/
theorem shell_union (hD : 0 < D) (hc : 0 < c) (hχ : 0 < χ) (hd : 0 < d) (hγ : 0 < γ) :
    ∃ B b ξ : ℝ, 0 < B ∧ 0 < b ∧ 0 < ξ ∧ ∀ {P : Measure Ω} [IsProbabilityMeasure P],
      ∀ z : ℝ, 1 ≤ z → ∀ E : ℕ → Set Ω,
      (∀ i, P.real (E i) ≤ D * exp (-c * ((d * z^γ * ((2:ℝ)^i)^γ)^χ))) →
        P.real (⋃ i, E i) ≤ B * exp (-b * z^ξ) := by
  let ξ := γ*χ
  let b := c*d^χ
  let q := (2:ℝ)^ξ
  let r := exp (-b * (q-1))
  have hξ : 0 < ξ := mul_pos hγ hχ
  have hb : 0 < b := by unfold b; positivity
  have hq : 1 < q := Real.one_lt_rpow (by norm_num) hξ
  have hr : r < 1 := exp_lt_one_iff.mpr (mul_neg_of_neg_of_pos (neg_neg_of_pos hb)
    (sub_pos.mpr hq))
  have hr' : 0 < r := exp_pos _
  have hs := sub_pos.mpr hr
  refine ⟨D*(1-r)⁻¹,b,ξ,by positivity,hb,hξ,?_⟩
  intro P _ z hz E hE
  have hsum := (hasSum_geometric_of_lt_one hr'.le hr).mul_left (D * exp (-b*z^ξ))
  have he : D*(1-r)⁻¹ * exp (-b*z^ξ) = ∑' i : ℕ, D * exp (-b*z^ξ) * r^i := by
    rw [hsum.tsum_eq]
    ring
  apply (ENNReal.ofReal_le_ofReal_iff (by positivity : 0 ≤ D*(1-r)⁻¹ * exp (-b*z^ξ))).mp
  rw [ofReal_measureReal, he, ENNReal.ofReal_tsum_of_nonneg (fun _ => by positivity) hsum.summable]
  refine (measure_iUnion_le _).trans (tsum_le_tsum fun i => ?_)
  rw [← ofReal_measureReal (μ := P) (s := E i)]
  apply ENNReal.ofReal_le_ofReal
  refine (hE i).trans ?_
  rw [shell_threshold hd hz, mul_assoc D]
  exact mul_le_mul_of_nonneg_left (shell_exp hq hb (Real.one_le_rpow hz hξ.le) i) hD.le

end LPP.Slab
