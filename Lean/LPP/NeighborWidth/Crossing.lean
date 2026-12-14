module

public import LPP.NeighborWidth.CrossingHeight
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Doubling of the contact variation and the crossing scale in §12.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

theorem variation_crossing (hμ : ConditionB μ) (hR : 0 ≤ R) {B : ℝ} (hB : 1 ≤ B) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
      ∀ r : ℝ, 0 < r → ∀ n : ℝ, r^2*n = 1 → n ≤ W μ d hT → W μ d hT ≤ B*n →
        c ≤ r^2*T*M μ d r ∧ r^2*T*M μ d r ≤ C ∧ M μ d (2*r) ≤ C*M μ d r := by
  have hb : 1 ≤ Real.sqrt B := by simpa using Real.sqrt_le_sqrt hB
  obtain ⟨c,C,hc,hC,hv⟩ := variation hμ hR zero_lt_one
    (show 1 ≤ 2*Real.sqrt B by linarith only [hb])
  have hb' := zero_lt_one.trans_le hB
  refine ⟨c,max (C*B) (C/c),hc,by positivity,?_⟩
  intro d hd T hT r hr n hrn hl hu
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  obtain ⟨h₁,h₂⟩ := radius_bounds hr hrn hl hu
  obtain ⟨h₃,h₄⟩ := hv d hd hT r ⟨h₁,by linarith only [h₂,hb]⟩
  have h₅ := (hv d hd hT (2*r) ⟨by linarith only [h₁],by linarith only [h₂]⟩).2
  have he (x : ℝ) : r^2*T*(x*(W μ d hT/T)) = x*(r^2*W μ d hT) := by field_simp
  refine ⟨le_trans ?_ (mul_le_mul_of_nonneg_left h₃ (by positivity)),
    (mul_le_mul_of_nonneg_left h₄ (by positivity)).trans (le_trans ?_ (le_max_left ..)),
    h₅.trans (le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right ..) (M_pos hμ d hr).le))⟩
  · rw [he]
    exact le_mul_of_one_le_right hc.le (hrn.symm.le.trans (mul_le_mul_of_nonneg_left hl (sq_nonneg _)))
  · rw [he]
    exact mul_le_mul_of_nonneg_left ((mul_le_mul_of_nonneg_left hu (sq_nonneg _)).trans_eq
      (by rw [mul_left_comm,hrn,mul_one])) hC.le
  refine le_trans ?_ (mul_le_mul_of_nonneg_left h₃ (div_pos hC hc).le)
  rw [← mul_assoc, div_mul_cancel₀ _ hc.ne']

/-- The same dyadic height meets all three requirements of §12.1. -/
theorem crossing (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ ω c C : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 1 ≤ C ∧
      ∀ d : ℝ, |d| ≤ R → ∀ r : ℝ, 0 < r → ∀ n : ℝ, 1 ≤ n → r^2*n = 1 →
        let T := height μ (label μ d) n
        let hT := height_pos μ (label μ d) n
        n ≤ W μ d hT ∧ W μ d hT ≤ C*n ∧
        c*n^(1/(1-ω)) ≤ (T:ℝ) ∧ (T:ℝ) ≤ C*n^2 ∧
        c ≤ r^2*T*M μ d r ∧ r^2*T*M μ d r ≤ C ∧ M μ d (2*r) ≤ C*M μ d r := by
  obtain ⟨ω,c,B,hω,hc,hB,ht⟩ := crossing_height hμ hR
  obtain ⟨b,C,hb,_,hv⟩ := variation_crossing hμ hR hB
  refine ⟨ω,min b c,max B C,hω,lt_min hb hc,hB.trans (le_max_left ..),?_⟩
  intro d hd r hr n hn hrn T hT
  obtain ⟨hl,hu,h₁,h₂⟩ := ht d hd n hn
  obtain ⟨h₃,h₄,h₅⟩ := hv d hd hT r hr n hrn hl hu
  have hn' := zero_le_one.trans hn
  exact ⟨hl,hu.trans (mul_le_mul_of_nonneg_right (le_max_left ..) hn'),
    (mul_le_mul_of_nonneg_right (min_le_right ..) (by positivity)).trans h₁,
    h₂.trans (mul_le_mul_of_nonneg_right (le_max_left ..) (sq_nonneg _)),
    (min_le_left ..).trans h₃,h₄.trans (le_max_right ..),
    h₅.trans (mul_le_mul_of_nonneg_right (le_max_right ..) (M_pos hμ d hr).le)⟩

theorem doubling (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ d : ℝ, |d| ≤ R → ∀ r ∈ Ioc (0:ℝ) 1,
      M μ d (2*r) ≤ C*M μ d r := by
  obtain ⟨_,_,C,_,_,hC,h⟩ := crossing hμ hR
  refine ⟨C,hC,?_⟩
  intro d hd r hr
  have hp := sq_pos_of_pos hr.1
  have hn : 1 ≤ 1/r^2 := (one_le_div hp).mpr (pow_le_one₀ hr.1.le hr.2)
  exact (h d hd r hr.1 _ hn (by rw [one_div,mul_inv_cancel₀ hp.ne'])).2.2.2.2.2.2

end LPP.NeighborWidth
