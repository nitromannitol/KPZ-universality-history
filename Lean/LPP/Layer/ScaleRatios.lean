module

public import LPP.Frequency.Power
public import LPP.Growth.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Changing the height of a layer interval, p. 89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Layer
open LowerTail Slab

private theorem gain {x y t C K κ β : ℝ} (hx : 0 < x) (hy : 0 < y) (ht : 0 < t)
    (hC : 0 < C) (hK : 0 < K) (hβ : β < 1)
    (hw : x⁻¹ ≤ C*t^κ) (ha : y ≤ K*x^β) :
    ((C⁻¹)^(1-β)/K)*(t⁻¹)^(κ*(1-β)) ≤ x/y := by
  have he := inv_anti₀ (by positivity : 0 < x⁻¹) hw
  rw [inv_inv,mul_inv,← inv_rpow ht.le] at he
  have hr := rpow_le_rpow (by positivity) he (sub_nonneg.mpr hβ.le)
  rw [mul_rpow (by positivity) (by positivity),← rpow_mul (by positivity),
    rpow_sub hx,rpow_one] at hr
  calc
    _ = C⁻¹ ^ (1-β) * (t⁻¹)^(κ*(1-β))/K := by ring
    _ ≤ x/x^β/K := div_le_div_of_nonneg_right hr hK.le
    _ = x/(K*x^β) := by rw [div_div,mul_comm _ K]
    _ ≤ x/y := div_le_div_of_nonneg_left hx.le hy ha

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The comparison at the intermediate height u allows 3u to lie above
the record. The exponent for the gain in diameter uses β < 1 in (5.4). -/
theorem scale_ratios (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ c C : ℝ, 0 < θ ∧ 0 < c ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ {u : ℤ} (_hu : 0 < u), u ≤ T → ∀ h3 : 0 < 3*u,
        costScale μ p h3 / costScale μ p hT ≤ C*((u:ℝ)/T)^θ ∧
        c*((T:ℝ)/u)^θ ≤ costScale μ p h3 * width μ p hT /
          (costScale μ p hT * width μ p h3) := by
  obtain ⟨κ,_,C,hκ,_,hC,hr⟩ := Frequency.record_height_power hμ hp₀ hI hα hB
  obtain ⟨d,K,η,β,hd,hK,_,hβ,hg⟩ := Growth.proposition_5_2 hμ hp₀ hI
  refine ⟨κ*(1-β), d/(K*3)*((C⁻¹)^(1-β)/K), K*(3:ℝ)^(1-η)*C,
    mul_pos hκ.1 (sub_pos.mpr hβ.2), by positivity, by positivity, ?_⟩
  intro p hp T hT hrec u hu hut h3
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have ha := costScale_pos hμ hp' hu
  have hb := costScale_pos hμ hp' h3
  have hw {m : ℤ} (hm : 0 < m) : 0 < (width μ p hm:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hu' : 0 < (u:ℝ) := Int.cast_pos.mpr hu
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have ht := div_pos hu' hT'
  obtain ⟨_,h₃,hd',hk⟩ := hg p hp hu h3 (by omega)
  have he : ((↑(3*u:ℤ):ℝ)/u) = 3 := by push_cast; field_simp
  rw [he] at h₃ hk
  have h₁ := (hr p hp hu hT hut hrec).2
  have h₂ := (hg p hp hu hT hut).2.2.2.trans
    (mul_le_mul_of_nonneg_left (min_le_right ..) hK.le)
  constructor
  · have hκ' : κ*(1-β) ≤ κ := mul_le_of_le_one_right hκ.1.le (by linarith only [hβ.1])
    have hlt : (u:ℝ)/T ≤ 1 := (div_le_one hT').mpr (Int.cast_le.mpr hut)
    have hpow := rpow_le_rpow_of_exponent_ge ht hlt hκ'
    calc
      _ = costScale μ p h3 / costScale μ p hu *
          (costScale μ p hu / costScale μ p hT) := by field_simp
      _ ≤ K*(3:ℝ)^(1-η) * (C*((u:ℝ)/T)^(κ*(1-β))) :=
        mul_le_mul (hk.trans (mul_le_mul_of_nonneg_left (min_le_left ..) hK.le))
          (((le_max_right ..).trans h₁).trans (mul_le_mul_of_nonneg_left hpow hC.le))
          (by positivity) (by positivity)
      _ = _ := by ring
  · have hw₃ := hw h3
    have hwu := hw hu
    have hwT := hw hT
    have hlow := gain (div_pos hwT hwu) (div_pos hA ha) ht hC hK hβ.2
      (by rw [inv_div]; exact (le_max_left ..).trans h₁) h₂
    rw [inv_div] at hlow
    have hlocal : d/(K*3) ≤ costScale μ p h3 / costScale μ p hu /
        ((width μ p h3:ℝ) / width μ p hu) :=
      (div_le_div_of_nonneg_left hd.le (div_pos hw₃ hwu) h₃).trans
        (div_le_div_of_nonneg_right hd' (by positivity))
    rw [mul_assoc]
    exact (mul_le_mul hlocal hlow (by positivity) (by positivity)).trans_eq (by field_simp)

end LPP.Layer
