module

public import LPP.Frequency.IndexBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Inverting the powers in the proof of Lemma 6.8, pp. 82–83 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Frequency

variable {β a G K A D L M f b g d : ℝ}

/-- Take the power 1/(1+2β) and use its upper bound one only for
the correction involving the gap. -/
private theorem invert_ratio (hβ : β ∈ Ioo (1/2:ℝ) 1) (hK : 0 < K)
    (hM : 0 < M) {u : ℝ} (hu : 0 ≤ u)
    (h : (2:ℝ)^d ≤ K * 2^u * M^(1+2*β)) :
    M⁻¹ ≤ K^(1/(1+2*β)) * 2^(-(1/(1+2*β))*d + u) := by
  let e := 1/(1+2*β)
  have hp : 0 < 1+2*β := by linarith only [hβ.1]
  have he : 0 < e := by unfold e; positivity
  have he' : e ≤ 1 := (div_le_one hp).mpr (by linarith only [hβ.1])
  have hpow := Real.rpow_le_rpow (by positivity) h he.le
  rw [Real.mul_rpow (by positivity) (by positivity), Real.mul_rpow hK.le (by positivity),
    ← Real.rpow_mul hM.le, mul_one_div_cancel hp.ne', Real.rpow_one,
    ← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2), ← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2)] at hpow
  have hmon : (2:ℝ)^(u*e) ≤ 2^u := Real.rpow_le_rpow_of_exponent_le (by norm_num)
    (mul_le_of_le_one_right hu he')
  have hs : (2:ℝ)^(d*e) ≤ K^e * 2^u * M :=
    hpow.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hmon (by positivity)) hM.le)
  change M⁻¹ ≤ K^e * 2^(-e*d+u)
  rw [show -e*d+u = u-d*e by ring,Real.rpow_sub (by norm_num : (0:ℝ) < 2),
    ← mul_div_assoc,← one_div,div_le_div_iff₀ hM (by positivity),one_mul]
  exact hs

/-- Here L = Wm/Wl and M = Wn/Wm. The comparison at n=m must
be used before bounding L by a constant times 2^g. -/
theorem power_ratios (hβ : β ∈ Ioo (1/2:ℝ) 1) (hG : 0 < G) (hK : 0 < K)
    (hA : 0 < A) (hD : 0 < D) (hL : 0 < L) (hM : 0 < M) (hf : 0 < f) (hb : 0 < b)
    (ha : 0 ≤ a) (hg : 0 ≤ g) (h₁ : (2:ℝ)^g ≤ G * L * f^2)
    (h₂ : (2:ℝ)^g * 2^d ≤ G * (M*L) * (b*f)^2)
    (hl : L ≤ D * 2^g) (hu : f ≤ A * 2^(a*g)) (hv : b ≤ K * M^β) :
    M⁻¹ ≤ (G * D * (K*A)^2)^(1/(1+2*β)) * 2^(-(1/(1+2*β))*d + 2*a*g) ∧
    (2:ℝ)^g / L ≤ G * A^2 * 2^(2*a*g) := by
  have he : (2:ℝ)^(2*a*g) = ((2:ℝ)^(a*g))^2 := by
    rw [show 2*a*g = a*g*((2:ℕ):ℝ) by push_cast; ring,
      Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2)]
  constructor
  · refine invert_ratio hβ (by positivity) hM (by positivity) ?_
    apply le_of_mul_le_mul_left _ (by positivity : 0 < (2:ℝ)^g)
    refine h₂.trans ?_
    calc
      _ ≤ G * (M*(D*2^g)) * ((K*M^β)*(A*2^(a*g)))^2 := by gcongr
      _ = _ := by
        rw [he,Real.rpow_add hM,Real.rpow_one,
          show 2*β = β*((2:ℕ):ℝ) by push_cast; ring,Real.rpow_mul_natCast hM.le]
        ring
  · rw [div_le_iff₀ hL,he]
    refine h₁.trans ?_
    calc
      _ ≤ G * L * (A * 2^(a*g))^2 := by gcongr
      _ = _ := by ring

end LPP.Frequency

