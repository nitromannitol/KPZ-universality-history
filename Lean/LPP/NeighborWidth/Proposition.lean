module

public import LPP.NeighborWidth.Neighbor
public import LPP.NeighborWidth.Crossing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Estimates of §11.4 in the slope parameter -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

theorem slope_records (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
      IsRecord μ (label μ d) hT (1/4) B := by
  obtain ⟨B,hB,h⟩ := all_records hμ (mean_lt_label hμ _) (label_interval hμ hR)
  exact ⟨B,hB,fun _ hd _ hT => h _ (label_mem hμ hd) hT⟩

theorem slope_scales (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ ω c C : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 0 < C ∧
      ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
        c*Real.sqrt T ≤ W μ d hT ∧ W μ d hT ≤ C*(T:ℝ)^(1-ω) ∧
        c*Real.sqrt (W μ d hT) ≤ A μ d hT ∧ A μ d hT ≤ C*Real.sqrt (W μ d hT) := by
  have hI := label_interval hμ hR
  obtain ⟨ω,b,B,hω,hb,hB,hw⟩ := width_growth hμ (mean_lt_label hμ _) hI
  obtain ⟨c,C,hc,_,hs⟩ := ProfileRate.scale_bounds hμ (mean_lt_label hμ _) hI
  refine ⟨ω,min b c,max B C,hω,lt_min hb hc,hB.trans_le (le_max_left ..),?_⟩
  intro d hd T hT
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  obtain ⟨h₁,h₂⟩ := hw _ (label_mem hμ hd) hT
  obtain ⟨h₃,h₄⟩ := hs _ (label_mem hμ hd) hT
  exact ⟨(mul_le_mul_of_nonneg_right (min_le_left ..) (Real.sqrt_nonneg _)).trans h₁,
    h₂.trans (mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity)),
    (mul_le_mul_of_nonneg_right (min_le_right ..) (Real.sqrt_nonneg _)).trans h₃,
    h₄.trans (mul_le_mul_of_nonneg_right (le_max_right ..) (Real.sqrt_nonneg _))⟩

theorem slope_power (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ κ c C : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 0 < C ∧
      ∀ d : ℝ, |d| ≤ R → ∀ {h T : ℤ} (hh : 0 < h) (hT : 0 < T), h ≤ T →
        c*((h:ℝ)/T)^(1-κ) ≤ W μ d hh/W μ d hT ∧
        W μ d hh/W μ d hT ≤ C*((h:ℝ)/T)^κ := by
  obtain ⟨κ,c,C,hκ,hc,hC,h⟩ := width_power hμ (mean_lt_label hμ _) (label_interval hμ hR)
  exact ⟨κ,c,C,hκ,hc,hC,fun _ hd _ _ hh hT hle => h _ (label_mem hμ hd) hh hT hle⟩

theorem compare_variation (hμ : ConditionB μ) (hR : 0 ≤ R) (hu : 0 < u) (hU : u ≤ U) :
    ∃ c C L : ℝ, 0 < c ∧ 0 < C ∧ 0 < L ∧
      ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T), L ≤ (T:ℝ) →
      ∀ z ∈ Icc u U,
        let t := z / Real.sqrt (W μ d hT)
        let p := label μ d
        (∫ x,x ∂μ) < p-t ∧
        c*(W μ d hT/T) ≤ ρ μ (p-t) - ρ μ (p+t) ∧
        ρ μ (p-t) - ρ μ (p+t) ≤ C*(W μ d hT/T) ∧
        c*(W μ d hT/T) ≤ M μ d t ∧ M μ d t ≤ C*(W μ d hT/T) := by
  obtain ⟨b,B,L,hb,hB,hL,ha⟩ := row_variation hμ (mean_lt_label hμ _) (label_interval hμ hR) hu hU
  obtain ⟨c,C,hc,_,hs⟩ := variation hμ hR hu hU
  refine ⟨min b c,max B C,L,lt_min hb hc,hB.trans_le (le_max_left ..),hL,?_⟩
  intro d hd T hT ht z hz t p
  have hw := W_pos hμ d hT
  have hz' : t*Real.sqrt (W μ d hT) ∈ Icc u U := by
    rwa [show t*Real.sqrt (W μ d hT) = z from div_mul_cancel₀ _ (Real.sqrt_pos.mpr hw).ne']
  obtain ⟨hm,h₁,h₂⟩ := ha p (label_mem hμ hd) hT ht t hz'
  obtain ⟨h₃,h₄⟩ := hs d hd hT t hz'
  have hn : 0 ≤ W μ d hT/T := div_nonneg hw.le (Int.cast_pos.mpr hT).le
  exact ⟨hm,(mul_le_mul_of_nonneg_right (min_le_left ..) hn).trans h₁,
    h₂.trans (mul_le_mul_of_nonneg_right (le_max_left ..) hn),
    (mul_le_mul_of_nonneg_right (min_le_right ..) hn).trans h₃,
    h₄.trans (mul_le_mul_of_nonneg_right (le_max_right ..) hn)⟩

end LPP.NeighborWidth
