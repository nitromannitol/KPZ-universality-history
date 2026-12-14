module

public import LPP.Slab.RepeatScaleMax
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Lower bounds for the maximizing width and its cost, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B K β c : ℝ}

/-- Reading (6.2) and (6.3) in reverse from the original height. -/
theorem repeat_cost (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c β : ℝ, 0 < c ∧ β ∈ Ioo (1/2:ℝ) 1 ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {H : ℤ} (hH : 0 < H), ∀ r : ℝ, 1 ≤ r → r ≤ width μ p hH →
        c * (r/width μ p hH)^β * costScale μ p hH ≤ Λ μ p r := by
  obtain ⟨_,D,β,_,hD,hβ,hpow⟩ := Λ_power hμ hp₀ hI
  obtain ⟨C,hC,hrev⟩ := Λ_width hμ hp₀ hI
  have hC' := zero_lt_one.trans_le hC
  have hD' := zero_lt_one.trans_le hD
  refine ⟨(C*D)⁻¹,β,by positivity,hβ,?_⟩
  intro p hp H hH r hr hrw
  have hr' := zero_lt_one.trans_le hr
  have hw := hr'.trans_le hrw
  have ht := (hrev p hp hH).1.trans (mul_le_mul_of_nonneg_left
    (hpow p hp hr hrw).2 hC'.le)
  refine (mul_le_mul_of_nonneg_left ht (by positivity)).trans_eq ?_
  rw [Real.div_rpow hr'.le hw.le,Real.div_rpow hw.le hr'.le]
  field_simp

private theorem max_ratio_lower {r M W A : ℝ} (hα : 0 < α) (hB : 1 ≤ B)
    (hK : 1 ≤ K) (hβ : 0 < β) (hc : 0 < c) (hA : 0 < A)
    (hr : 0 < r) (hW : 0 < W) (hm : 1/(2*K) ≤ M/W) (hm' : M ≤ W)
    (h : c * (M/W)^β * A ≤ (M/r)^(α/2) * (B * (r/W)^α * A)) :
    (c * (1/(2*K))^β / B) ^ ((α/2)⁻¹) * W ≤ r := by
  have hB' := zero_lt_one.trans_le hB
  have hK' := zero_lt_one.trans_le hK
  have hM : 0 < M := by
    have h := (lt_div_iff₀ hW).mp ((by positivity : 0 < 1/(2*K)).trans_le hm)
    simpa using h
  have ha := half_pos hα
  have hl := Real.rpow_le_rpow (by positivity) hm hβ.le
  have hu := Real.rpow_le_rpow (by positivity : 0 ≤ M/r)
    (div_le_div_of_nonneg_right hm' hr.le) ha.le
  have he : (W/r)^(α/2) * (B * (r/W)^α * A) = B * (r/W)^(α/2) * A := by
    rw [show (r/W)^α = (r/W)^(α/2)*(r/W)^(α/2) by
      rw [← Real.rpow_add (by positivity),add_halves],
      Real.div_rpow hW.le hr.le,Real.div_rpow hr.le hW.le]
    field_simp
  have hs := h.trans ((mul_le_mul_of_nonneg_right hu (by positivity)).trans_eq he)
  have hb := (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hl hc.le) hA.le).trans hs
  rw [← le_div_iff₀ hW,Real.rpow_inv_le_iff_of_pos (by positivity) (by positivity) ha,
    div_le_iff₀ hB',mul_comm _ B]
  exact le_of_mul_le_mul_right hb hA

/-- Choose a nonnegligible width at which the small-scale record holds.
The width fraction depends on K but the record constant does not. -/
theorem repeat_width (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : 0 < α) (hB : 1 ≤ B) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ K : ℝ, 1 ≤ K → ∃ d : ℝ, 0 < d ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), 2*K ≤ (width μ p hH : ℝ) →
        IsRecord μ p hH α B → ∃ r : ℕ, 0 < r ∧
          IsRecord μ p (height_pos μ p r) (α/2) D ∧
          d * width μ p hH ≤ (r:ℝ) ∧ (r:ℝ) ≤ width μ p hH / K := by
  obtain ⟨D,hD,hrec⟩ := record_at_max_ratio hμ hp₀ hI hα
  obtain ⟨c,β,hc,hβ,hpow⟩ := repeat_cost hμ hp₀ hI
  refine ⟨D,hD,?_⟩
  intro K hK
  have hK' := zero_lt_one.trans_le hK
  have hB' := zero_lt_one.trans_le hB
  refine ⟨(c * (1/(2*K))^β / B) ^ ((α/2)⁻¹),by positivity,?_⟩
  intro p hp H hH hW hr
  let W : ℝ := width μ p hH
  let M := ⌊W/K⌋₊
  have hW' : 0 < W := (by positivity : 0 < 2*K).trans_le hW
  have hw : 2 ≤ W/K := (le_div_iff₀ hK').mpr hW
  have hM : 1 ≤ M := Nat.le_floor (by push_cast; linarith only [hw])
  have hMW : (M:ℝ) ≤ W / K := Nat.floor_le (by positivity)
  have hm := hMW.trans (div_le_self hW'.le hK)
  have hm' : 1/(2*K) ≤ (M:ℝ)/W := by
    have ht : W/K < (M:ℝ)+1 := Nat.lt_floor_add_one _
    rw [div_le_div_iff₀ (by positivity) hW']
    have hk := (div_lt_iff₀ hK').mp ht
    have hk' := (le_div_iff₀ hK').mp hw
    linarith only [hk,hk']
  obtain ⟨r,hr₁,hrM,hmax⟩ := max_ratio_width μ p α hM
  have hrM' : (r:ℝ) ≤ M := Nat.cast_le.mpr hrM
  refine ⟨r,hr₁,hrec p hp r hr₁ (fun n hn hnr => hmax n hn (hnr.trans hrM)),
    ?_,hrM'.trans hMW⟩
  refine max_ratio_lower hα hB hK (by linarith [hβ.1] : 0 < β) hc
    (costScale_pos hμ (hp₀.trans_le hp.1) hH) (Nat.cast_pos.mpr hr₁) hW' hm' hm ?_
  have ha := hpow p hp hH M (by exact_mod_cast hM) hm
  exact (ha.trans (hmax M hM le_rfl)).trans (mul_le_mul_of_nonneg_left
    (hr r (by exact_mod_cast hr₁) (hrM'.trans hm)) (by positivity))

end LPP.Slab
