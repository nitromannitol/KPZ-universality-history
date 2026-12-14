module

public import LPP.Record.GrowthRatio
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! # Growth above a record, (6.15), p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Slab LowerTail

private theorem power_of_growth {β C K t w a : ℝ}
    (hβ : β ∈ Ioo (1/2:ℝ) 1) (hC : 0 < C) (hK : 0 < K)
    (ht : 0 < t) (hw : 0 < w) (ha : 0 < a)
    (h : t ≤ C * w * a^2) (hpow : a ≤ K * w^β) :
    ((C*K^2)^(1/(1+2*β)))⁻¹ * t^(1/(1+2*β)) ≤ w := by
  have he : 0 < 1+2*β := by linarith only [hβ.1]
  have h' : t ≤ C * K^2 * w^(1+2*β) := by
    refine h.trans ?_
    calc
      _ ≤ C*w*(K*w^β)^2 := by gcongr
      _ = _ := by
        rw [Real.rpow_add hw,Real.rpow_one,mul_comm 2 β,show (2:ℝ) = ((2:ℕ):ℝ) by norm_num,
          Real.rpow_mul_natCast hw.le]
        ring
  rw [inv_mul_le_iff₀ (by positivity)]
  refine (Real.rpow_le_rpow ht.le h' (by positivity : 0 ≤ 1/(1+2*β))).trans_eq ?_
  rw [Real.mul_rpow (by positivity) (by positivity),← Real.rpow_mul hw.le,
    mul_one_div_cancel he.ne',Real.rpow_one]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Use a prescribed width exponent from (5.4) to obtain the exponent
in (6.15). This version allows a common exponent in later arguments. -/
theorem growth_of_width_power (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    {K β : ℝ} (hK : 0 < K) (hβ : β ∈ Ioo (1/2:ℝ) 1)
    (hpw : ∀ p ∈ Icc p₀ p₁, ∀ {H T : ℤ} (hH : 0 < H) (hT : 0 < T), H ≤ T →
      costScale μ p hT / costScale μ p hH ≤ K * ((width μ p hT:ℝ) / width μ p hH)^β)
    (hmul : MultipleGrowth μ p₀ p₁ α B) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H T : ℤ} (hH : 0 < H) (hT : 0 < T), H ≤ T →
      IsRecord μ p hH α B →
        let w := (width μ p hT:ℝ) / width μ p hH
        let a := costScale μ p hT / costScale μ p hH
        (T:ℝ)/H ≤ C*w*a^2 ∧ c*((T:ℝ)/H)^(1/(1+2*β)) ≤ w := by
  obtain ⟨C,hC,h⟩ := growth_ratio hμ hp₀ hI hmul
  refine ⟨((C*K^2)^(1/(1+2*β)))⁻¹,C,by positivity,hC,?_⟩
  intro p hp H T hH hT hle hrec w a
  have hp' := hp₀.trans_le hp.1
  have hw : 0 < w := div_pos (Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl))
    (Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl))
  have ha : 0 < a := div_pos (costScale_pos hμ hp' hT) (costScale_pos hμ hp' hH)
  have hf := h p hp hH hT hle hrec
  exact ⟨hf,power_of_growth hβ hC hK (by positivity) hw ha hf (hpw p hp hH hT hle)⟩

/-- The width exponent is fixed on the compact interval before selecting
the record parameters. -/
theorem growth_uniform (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ β : ℝ, β ∈ Ioo (1/2:ℝ) 1 ∧ ∀ α B : ℝ, MultipleGrowth μ p₀ p₁ α B →
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H T : ℤ} (hH : 0 < H) (hT : 0 < T), H ≤ T →
      IsRecord μ p hH α B →
        let w := (width μ p hT:ℝ) / width μ p hH
        let a := costScale μ p hT / costScale μ p hH
        (T:ℝ)/H ≤ C*w*a^2 ∧ c*((T:ℝ)/H)^(1/(1+2*β)) ≤ w := by
  obtain ⟨_,K,_,β,_,hK,_,hβ,h⟩ := Growth.proposition_5_2 hμ hp₀ hI
  refine ⟨β,hβ,?_⟩
  intro α B hmul
  refine growth_of_width_power hμ hp₀ hI hK hβ ?_ hmul
  intro p hp H T hH hT hle
  exact (h p hp hH hT hle).2.2.2.trans (mul_le_mul_of_nonneg_left (min_le_right ..) hK.le)

/-- Both inequalities of (6.15) follow from the comparison at multiples. -/
theorem growth_of_multiple (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hmul : MultipleGrowth μ p₀ p₁ α B) :
    ∃ c C β : ℝ, 0 < c ∧ 0 < C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H T : ℤ} (hH : 0 < H) (hT : 0 < T), H ≤ T →
      IsRecord μ p hH α B →
        let w := (width μ p hT:ℝ) / width μ p hH
        let a := costScale μ p hT / costScale μ p hH
        (T:ℝ)/H ≤ C*w*a^2 ∧ c*((T:ℝ)/H)^(1/(1+2*β)) ≤ w := by
  obtain ⟨β,hβ,h⟩ := growth_uniform hμ hp₀ hI
  obtain ⟨c,C,hc,hC,hr⟩ := h α B hmul
  exact ⟨c,C,β,hc,hC,hβ,hr⟩

end LPP.Record
