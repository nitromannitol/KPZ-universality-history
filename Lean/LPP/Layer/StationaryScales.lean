module

public import LPP.Frequency.Power
public import LPP.Growth.Proposition
public import LPP.Slab.Scale
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Common bounds on the two increment scales in (7.5) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Layer
open LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

private theorem scale_power {t γ b d M : ℝ}
    (hγ : 0 < γ) (ht : γ ≤ t) (ht' : t ≤ 1)
    (hM : 1 ≤ M) (hd : 0 ≤ d) (hm : √d ≤ M)
    (hb : 0 ≤ b) (h : b ≤ M*√d) :
    b^t ≤ M^2 * d^(γ/2) := by
  have hM' := zero_lt_one.trans_le hM
  have ht₀ := (hγ.trans_le ht).le
  refine (rpow_le_rpow hb h ht₀).trans ?_
  rw [mul_rpow hM'.le (sqrt_nonneg _)]
  have h₁ := rpow_le_rpow_of_exponent_le hM ht'
  rw [rpow_one] at h₁
  rw [show γ/2 = 1/2*γ by ring, rpow_mul hd, ← sqrt_eq_rpow]
  rw [sq,mul_assoc]
  refine mul_le_mul h₁ ?_ (by positivity) hM'.le
  rcases le_total (√d) 1 with h | h
  · exact (rpow_le_rpow_of_exponent_ge' (sqrt_nonneg _) h hγ.le ht).trans
      (le_mul_of_one_le_left (by positivity) hM)
  · have h₂ := rpow_le_rpow_of_exponent_le h ht'
    rw [rpow_one] at h₂
    exact (h₂.trans hm).trans (le_mul_of_one_le_right hM'.le (one_le_rpow h hγ.le))

private theorem scale_apply {t γ b d M A K C r : ℝ}
    (hγ : 0 < γ) (ht : γ ≤ t) (ht' : t ≤ 1)
    (hM : 1 ≤ M) (hd : 0 ≤ d) (hm : √d ≤ M)
    (hb : 0 ≤ b) (h : b ≤ M*√d)
    (hA : 0 < A) (hC : 0 < C) (hK : C ≤ K) (hr : r ≤ C*b^t*A) :
    r ≤ K*M^2*d^(γ/2)*A := by
  rw [mul_assoc K]
  exact hr.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul hK (scale_power hγ ht ht' hM hd hm hb h)
      (by positivity) (hC.le.trans hK)) hA.le)

/-- For a record U, a common envelope of m/U and l/wU yields the same
Hölder exponent for the longitudinal and transverse scales. -/
theorem stationary_scales (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ K : ℝ, 0 < θ ∧ 0 < K ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {U : ℤ} (hU : 0 < U), IsRecord μ p hU α B →
      ∀ {M d : ℝ}, 1 ≤ M → 0 ≤ d → √d ≤ M →
      let V := K*M^2*d^θ*costScale μ p hU
      (∀ {m : ℤ} (hm : 0 < m), (m:ℝ)/U ≤ M*√d → costScale μ p hm ≤ V) ∧
      (∀ {l : ℤ}, 0 < l → (l:ℝ)/width μ p hU ≤ M*√d → Λ μ p l ≤ V) := by
  obtain ⟨κ,_,C,hκ,_,hC,hpow⟩ := Frequency.record_height_power hμ hp₀ hI hα hB
  obtain ⟨_,G,η,_,_,hG,hη,_,hg⟩ := Growth.proposition_5_2 hμ hp₀ hI
  obtain ⟨_,D,β,_,hD,hβ,hl⟩ := Λ_power hμ hp₀ hI
  have hD' := zero_lt_one.trans_le hD
  have hB' := zero_lt_one.trans_le hB
  let γ := min κ α
  let K := max (max C G) (max B (D*B))
  have hγ : 0 < γ := lt_min hκ.1 hα.1
  have hγα : γ ≤ α := min_le_right ..
  have hγ₁ := hγα.trans hα.2.le
  have hCK : C ≤ K := (le_max_left ..).trans (le_max_left ..)
  have hGK : G ≤ K := (le_max_right ..).trans (le_max_left ..)
  have hBK : B ≤ K := (le_max_left ..).trans (le_max_right ..)
  have hDK : D*B ≤ K := (le_max_right ..).trans (le_max_right ..)
  refine ⟨γ/2,K,by positivity,hC.trans_le hCK,?_⟩
  intro p hp U hU hrec M d hM hd hm V
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hU
  have hw₁ : 1 ≤ (width μ p hU:ℝ) := by
    exact_mod_cast widthAt_pos hμ hp' (hm := hU) le_rfl
  have hw := zero_lt_one.trans_le hw₁
  constructor
  · intro m hm' hr
    have hb : 0 ≤ (m:ℝ)/U := by positivity
    rcases le_total m U with hmu|hum
    · have hu := (le_max_right ..).trans (hpow p hp hm' hU hmu hrec).2
      exact scale_apply hγ (min_le_left ..) (by linarith only [hκ.2]) hM hd hm hb hr
        hA hC hCK ((div_le_iff₀ hA).mp hu)
    have h₁ := (hg p hp hU hm' hum).2.2.2
    have h₂ := rpow_le_rpow_of_exponent_le
      ((one_le_div (Int.cast_pos.mpr hU)).mpr (Int.cast_le.mpr hum))
      (sub_le_self 1 hη.1.le)
    refine scale_apply hγ hγ₁ le_rfl hM hd hm hb hr hA hG hGK ((div_le_iff₀ hA).mp ?_)
    exact h₁.trans (mul_le_mul_of_nonneg_left ((min_le_left ..).trans h₂) hG.le)
  · intro l hpos hr
    have hb : 0 ≤ (l:ℝ)/width μ p hU := by positivity
    have hl₁ : 1 ≤ (l:ℝ) := by exact_mod_cast (show 1 ≤ l by omega)
    rcases le_total (l:ℝ) (width μ p hU) with h | h
    · exact scale_apply hγ hγα hα.2.le hM hd hm hb hr hA hB' hBK (hrec l hl₁ h)
    have hu := hrec _ hw₁ le_rfl
    rw [div_self hw.ne',one_rpow,mul_one] at hu
    have h₂ := rpow_le_rpow_of_exponent_le ((one_le_div hw).mpr h) hβ.2.le
    refine scale_apply hγ hγ₁ le_rfl hM hd hm hb hr hA (mul_pos hD' hB') hDK ?_
    refine (hl p hp hw₁ h).2.trans ?_
    refine (mul_le_mul_of_nonneg_left hu (by positivity)).trans ?_
    rw [rpow_one] at h₂ ⊢
    have h₃ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h₂ hD'.le)
      (mul_pos hB' hA).le
    exact h₃.trans_eq (by ring)

end LPP.Layer
