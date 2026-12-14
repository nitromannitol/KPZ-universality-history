module

public import LPP.NeighborWidth.Variation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Matching an arbitrary small radius to the first dyadic width, pp. 139–140 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

variable {r n w B : ℝ}

theorem radius_bounds (hr : 0 < r) (hrn : r^2*n = 1) (hn : n ≤ w) (hw : w ≤ B*n) :
    r*Real.sqrt w ∈ Icc (1:ℝ) (Real.sqrt B) := by
  have hlo : 1 ≤ r^2*w := hrn.symm.le.trans (mul_le_mul_of_nonneg_left hn (sq_nonneg _))
  have hhi : r^2*w ≤ B :=
    (mul_le_mul_of_nonneg_left hw (sq_nonneg _)).trans_eq (by rw [mul_left_comm,hrn,mul_one])
  rw [← Real.sqrt_sq hr.le, ← Real.sqrt_mul (sq_nonneg _)]
  exact ⟨by simpa using Real.sqrt_le_sqrt hlo,Real.sqrt_le_sqrt hhi⟩

theorem crossing_height (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ ω c B : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 1 ≤ B ∧
      ∀ d : ℝ, |d| ≤ R → ∀ n : ℝ, 1 ≤ n →
        let T := height μ (label μ d) n
        let hT := height_pos μ (label μ d) n
        n ≤ W μ d hT ∧ W μ d hT ≤ B*n ∧
        c*n^(1/(1-ω)) ≤ (T:ℝ) ∧ (T:ℝ) ≤ B*n^2 := by
  have hI := label_interval hμ hR
  obtain ⟨ω,_,K,hω,_,hK,hk⟩ := width_growth hμ (mean_lt_label hμ _) hI
  obtain ⟨B,hB,hb⟩ := height_bounds hμ (mean_lt_label hμ _) hI
  have hω' : 0 < 1-ω := by linarith only [hω.2]
  refine ⟨ω,1/K^((1-ω)⁻¹),B,hω,by positivity,hB,?_⟩
  intro d hd n hn T hT
  obtain ⟨hu,hl,hw⟩ := hb _ (label_mem hμ hd) n hn
  refine ⟨hl,hw,?_,hu⟩
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hx : n/K ≤ (T:ℝ)^(1-ω) :=
    (div_le_iff₀' hK).mpr (hl.trans (hk _ (label_mem hμ hd) hT).2)
  have hn' := zero_le_one.trans hn
  have h := (Real.rpow_inv_le_iff_of_pos (by positivity : 0 ≤ n/K) ht.le hω').mpr hx
  rw [Real.div_rpow hn' hK.le] at h
  rw [one_div,one_div, ← div_eq_inv_mul]
  exact h

end LPP.NeighborWidth
