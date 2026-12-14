module

public import LPP.Frequency.PowerBasic
public import LPP.Frequency.RecordPower
import Mathlib.Tactic.Linarith

/-! # Simultaneous bounds for the width and cost below a record, (6.20) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Frequency
open LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Combine the dyadic width bound with both cost bounds, using one
exponent and the ratio of the two dyadic heights. -/
theorem dyadic_four_bounds (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hw : ∃ κ c : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ}, IsRecord μ p (dyadic_pos j) α B →
        ∀ m : ℕ, m ≤ j → c * (2:ℝ)^(-(1-κ)*((j:ℝ)-m)) ≤ W μ p m / W μ p j) :
    ∃ κ c C : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ}, IsRecord μ p (dyadic_pos j) α B →
        ∀ m : ℕ, m ≤ j →
          let t := (2:ℝ)^(-((j:ℝ)-m))
          c * t^(1-κ) ≤ W μ p m / W μ p j ∧ W μ p m / W μ p j ≤ C * t^κ ∧
          c * t^(1-κ) ≤ F μ p m / F μ p j ∧ F μ p m / F μ p j ≤ C * t^κ := by
  obtain ⟨ε,c,hε,hc,hw'⟩ := hw
  obtain ⟨δ,d,C,hδ,hd,hC,h⟩ := record_power hμ hp₀ hI hα hB
  let κ := min ε δ
  have hκ : κ ∈ Ioo (0:ℝ) (1/4) := ⟨lt_min hε.1 hδ.1,lt_of_le_of_lt (min_le_left ..) hε.2⟩
  refine ⟨κ,min c d,C,hκ,lt_min hc hd,hC,?_⟩
  intro p hp j hrec m hm t
  have hδ' : κ ≤ δ := min_le_right ..
  have hε' : κ ≤ ε := min_le_left ..
  obtain ⟨h₁,h₂,h₃⟩ := h p hp hrec m hm
  have he (x : ℝ) : t^x = (2:ℝ)^(-x*((j:ℝ)-m)) := by
    unfold t
    rw [← rpow_mul (by norm_num : 0 ≤ (2:ℝ)),neg_mul,neg_mul,mul_comm x]
  rw [he,he]
  have hu := mul_le_mul_of_nonneg_left (dyadic_decay_mono hm hδ') hC.le
  exact ⟨(mul_le_mul (min_le_left ..) (dyadic_decay_mono hm (sub_le_sub_left hε' 1))
      (by positivity) hc.le).trans (hw' p hp hrec m hm),h₃.trans hu,
    (mul_le_mul (min_le_right ..) (dyadic_decay_mono hm (sub_le_sub_left hδ' 1))
      (by positivity) hd.le).trans h₁,h₂.trans hu⟩

/-- Passing to arbitrary integer heights uses the same exponent,
with the dyadic result applied at an enlarged record constant. -/
theorem record_height_power_of_width (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hw : ∀ D ≥ 1, ∃ κ c : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ}, IsRecord μ p (dyadic_pos j) α D →
        ∀ m : ℕ, m ≤ j → c * (2:ℝ)^(-(1-κ)*((j:ℝ)-m)) ≤ W μ p m / W μ p j) :
    ∃ κ c C : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {h H : ℤ} (hh : 0 < h) (hH : 0 < H), h ≤ H → IsRecord μ p hH α B →
        let w := (width μ p hh:ℝ) / width μ p hH
        let a := costScale μ p hh / costScale μ p hH
        c*((h:ℝ)/H)^(1-κ) ≤ min w a ∧ max w a ≤ C*((h:ℝ)/H)^κ := by
  obtain ⟨D,hD,hr⟩ := rounded_record hμ hp₀ hI hα.1.le hB
  obtain ⟨K,hK,hs⟩ := rounded_scales hμ hp₀ hI
  obtain ⟨κ,c,C,hκ,hc,hC,hb⟩ := dyadic_four_bounds hμ hp₀ hI hα hD (hw D hD)
  have hK' := zero_lt_one.trans_le hK
  refine ⟨κ,c/(2*K^2),K^2*C*2,hκ,by positivity,by positivity,?_⟩
  intro p hp h H hh hH hle hrec w a
  have hp' := hp₀.trans_le hp.1
  let t := (2:ℝ)^(-((dyadicIndex H:ℝ) - dyadicIndex h))
  have ht : 0 < t := by unfold t; positivity
  have hu : 0 < (h:ℝ)/H := div_pos (Int.cast_pos.mpr hh) (Int.cast_pos.mpr hH)
  obtain ⟨h₁,h₂,h₃,h₄⟩ := hs p hp hh
  obtain ⟨h₅,h₆,h₇,h₈⟩ := hs p hp hH
  obtain ⟨hwl,hwu,hal,hau⟩ :=
    hb p hp (hr p hp hH hrec) _ (dyadicIndex_mono hle)
  have hv {i : ℤ} (hi : 0 < i) : 0 < (width μ p hi:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw' := rounded_power (hv hh) (hv hH) (W_pos hμ hp' _) (W_pos hμ hp' _)
    hK' hc hC hκ ht hu (dyadicIndex_ratio hh hH) h₁ h₅ h₃ h₇ hwl hwu
  have ha' := rounded_power (costScale_pos hμ hp' hh) (costScale_pos hμ hp' hH)
    (F_pos hμ hp' _) (F_pos hμ hp' _) hK' hc hC hκ ht hu (dyadicIndex_ratio hh hH)
    h₂ h₆ h₄ h₈ hal hau
  exact ⟨le_min hw'.1 ha'.1,max_le hw'.2 ha'.2⟩

end LPP.Frequency
