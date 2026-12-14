module

public import LPP.NeighborWidth.Label
public import LPP.NeighborWidth.Row
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Contact variation in the layer slope, (11.7) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

theorem M_upper (hμ : ConditionB μ) (hR : 0 ≤ R) (hU : 0 < U) :
    ∃ C : ℝ, 0 < C ∧ ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
      ∀ t : ℝ, 0 ≤ t → t*Real.sqrt (W μ d hT) ≤ U → M μ d t ≤ C*(W μ d hT/T) := by
  obtain ⟨C,L,hC,hL,hl⟩ := row_upper hμ (mean_lt_label hμ _) (label_interval hμ hR) hU
  refine ⟨max L C,lt_max_of_lt_right hC,?_⟩
  intro d hd T hT t ht htu
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hw := W_one hμ d hT
  have hq : 0 ≤ W μ d hT / T := div_nonneg (zero_le_one.trans hw) hT'.le
  rcases le_total L (T:ℝ) with hs | hs
  · obtain ⟨hm,hm'⟩ := hl _ (label_mem hμ hd) hT hs t ht htu
    exact ((M_row_upper hμ ht hm).trans hm').trans (mul_le_mul_of_nonneg_right (le_max_right ..) hq)
  refine le_trans (b := 1) ?_ (le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_left ..) hq))
  · unfold M
    linarith only [(velocity_range hμ (d+t)).1,(velocity_range hμ (d-t)).2]
  rw [← mul_div_assoc,one_le_div hT']
  exact hs.trans (le_mul_of_one_le_right hL.le hw)

theorem variation (hμ : ConditionB μ) (hR : 0 ≤ R) (hu : 0 < u) (hU : u ≤ U) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
      ∀ t : ℝ, t*Real.sqrt (W μ d hT) ∈ Icc u U →
        c*(W μ d hT/T) ≤ M μ d t ∧ M μ d t ≤ C*(W μ d hT/T) := by
  let a := -R-U
  let z := 1-velocity μ a
  have hz : 0 < z := sub_pos.mpr (velocity_range hμ a).2
  obtain ⟨c,hc,hl⟩ := row_lower hμ (mean_lt_label hμ _) (label_interval hμ hR) (mul_pos hz hu)
  obtain ⟨C,hC,hb⟩ := M_upper hμ hR (hu.trans_le hU)
  have ha := ρ_pos hμ (mean_lt_label hμ a)
  refine ⟨c/(ρ μ (label μ a)+1)^2,C,by positivity,hC,?_⟩
  intro d hd T hT t ht
  have ht' := pos_of_mul_pos_left (hu.trans_le ht.1) (Real.sqrt_nonneg _)
  refine ⟨?_,hb d hd hT t ht'.le ht.2⟩
  have hw : 1 ≤ Real.sqrt (W μ d hT) := by simpa using Real.sqrt_le_sqrt (W_one hμ d hT)
  have htU := (le_mul_of_one_le_right ht'.le hw).trans ht.2
  obtain ⟨hm,hm'⟩ := M_row_lower hμ (sub_le_sub (abs_le.mp hd).1 htU) ht'.le
  have hlow := hl _ (label_mem hμ hd) hT (z*t)
    ((mul_le_mul_of_nonneg_left ht.1 hz.le).trans_eq (mul_assoc _ _ _).symm) hm
  rw [div_mul_eq_mul_div]
  exact (div_le_div_of_nonneg_right hlow (sq_nonneg _)).trans hm'

end LPP.NeighborWidth
