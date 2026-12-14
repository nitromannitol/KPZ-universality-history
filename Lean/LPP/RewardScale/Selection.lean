module

public import LPP.Frequency.Selection
public import LPP.Frequency.Index
public import LPP.RewardScale.Length
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Choosing the shorter record for (8.4) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.RewardScale
open Frequency Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ}

/-- The short record can be taken above any prescribed threshold at fixed M.
The record parameter B' and exponent P are independent of M. -/
theorem short_record (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ B' P : ℝ, 1 ≤ B' ∧ 0 < P ∧
      ∀ M : ℝ, 2 ≤ M → ∀ s₀ : ℤ, 0 < s₀ → ∃ T₀ : ℤ, 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ (s : ℤ) (hs : 0 < s), s₀ ≤ s ∧ s ≤ T ∧ IsRecord μ p hs (α/2) B' ∧
        (T:ℝ)/(2*M^P) ≤ s ∧ (s:ℝ) ≤ (T:ℝ)/M ∧
        M ≤ (T:ℝ)/s ∧ (T:ℝ)/s ≤ 2*M^P ∧
        M*((width μ p hT:ℝ)/T) ≤ (width μ p hs:ℝ)/s := by
  obtain ⟨B',hB',hrec⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨P,hP,hsel⟩ := select_height hμ hp₀ hI hα hB
  refine ⟨B',P,hB',hP,?_⟩
  intro M hM s₀ hs₀
  have hM₁ := one_le_two.trans hM
  have hM' := zero_lt_one.trans_le hM₁
  have h₀ : (1:ℝ) ≤ s₀ := by exact_mod_cast (show 1 ≤ s₀ from hs₀)
  let T₀ := ⌈(s₀:ℝ)*(2*M^P)⌉
  have hms : 2*M^P ≤ (s₀:ℝ)*(2*M^P) :=
    le_mul_of_one_le_left (by positivity) h₀
  refine ⟨T₀,Int.ceil_pos.mpr (lt_of_lt_of_le (by positivity) hms),?_⟩
  intro p hp T hT ht hr
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have ht' : (s₀:ℝ)*(2*M^P) ≤ T := Int.ceil_le.mp ht
  obtain ⟨l,hl,hlo,hhi,hw⟩ := hsel p hp hT hr M hM (hms.trans ht')
  let s : ℤ := 2^l
  have hs : 0 < s := dyadic_pos l
  have hs' : 0 < (s:ℝ) := Int.cast_pos.mpr hs
  have hα' : α/2 ∈ Icc (0:ℝ) 1 :=
    ⟨(half_pos hα.1).le,by linarith only [hα.2]⟩
  have hh : (s:ℝ) = 2^l := by simp [s]
  rw [← hh] at hlo hhi hw
  have hg : (s₀:ℝ) ≤ s := ((le_div_iff₀ (by positivity)).mpr ht').trans hlo
  have hst : s ≤ T := by exact_mod_cast hhi.trans (div_le_self hT'.le hM₁)
  refine ⟨s,hs,by exact_mod_cast hg,hst,hrec p hp hα' hl,hlo,hhi,?_,?_,hw⟩
  · exact (le_div_iff₀' hs').mpr ((le_div_iff₀ hM').mp hhi)
  · exact (div_le_iff₀' hs').mpr ((div_le_iff₀ (by positivity)).mp hlo)

end LPP.RewardScale
