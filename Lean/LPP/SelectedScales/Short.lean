module

public import LPP.Frequency.Selection
public import LPP.Frequency.Index
public import LPP.RewardScale.Length
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Keeping the smaller record in (6.24) as a parameter -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.SelectedScales
open Frequency Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ}

/-- The three conditions of (6.24), with the index of the dyadic record
retained. The coefficient in the lower bound is as in select_height. -/
structure Short (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ}
    (hT : 0 < T) (α P M : ℝ) {H : ℤ} (hH : 0 < H) : Prop where
  record : ∃ i ∈ records μ p (α/2), H = (2:ℤ)^i
  lower : (T:ℝ)/(2*M^P) ≤ H
  upper : (H:ℝ) ≤ (T:ℝ)/M
  width_ratio : M * ((width μ p hT:ℝ)/T) ≤ (width μ p hH:ℝ)/H

/-- Any fixed positive coefficient in the lower bound is allowed by
increasing the exponent by one, for M large enough. -/
theorem short_of_bounds {T H : ℤ} (hT : 0 < T) (hH : 0 < H)
    {M c P : ℝ} (hc : 0 < c) (hM : 1/c ≤ M)
    (hr : ∃ i ∈ records μ p (α/2), H = (2:ℤ)^i)
    (hl : c*T*M^(-P) ≤ (H:ℝ)) (hu : (H:ℝ) ≤ (T:ℝ)/M)
    (hw : M * ((width μ p hT:ℝ)/T) ≤ (width μ p hH:ℝ)/H) :
    Short μ p hT α (P+1) M hH := by
  refine ⟨hr,?_,hu,hw⟩
  have hm : 0 < M := (by positivity : 0 < 1/c).trans_le hM
  have h₁ : 1 ≤ M*c := (div_le_iff₀ hc).mp hM
  have ht : 0 < (T:ℝ) := by exact_mod_cast hT
  apply le_trans _ hl
  rw [Real.rpow_neg hm.le,Real.rpow_add hm,Real.rpow_one,← div_eq_mul_inv,
    div_le_div_iff₀ (by positivity) (by positivity)]
  calc
    _ ≤ T * M^P * (2*(M*c)) := le_mul_of_one_le_right (by positivity) (by linarith)
    _ = _ := by ring

theorem exists_short (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ P : ℝ, 0 < P ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
    IsRecord μ p hT α B → ∀ M : ℝ, 2 ≤ M → 2*M^P ≤ (T:ℝ) →
      ∃ (H : ℤ) (hH : 0 < H), Short μ p hT α P M hH := by
  obtain ⟨P,hP,h⟩ := select_height hμ hp₀ hI hα hB
  refine ⟨P,hP,?_⟩
  intro p hp T hT hrec M hM ht
  obtain ⟨i,hi,hl,hu,hw⟩ := h p hp hT hrec M hM ht
  let s : ℤ := 2^i
  have he : (s:ℝ) = (2:ℝ)^i := by simp [s]
  rw [← he] at hl hu hw
  exact ⟨_,dyadic_pos i,⟨i,hi,rfl⟩,hl,hu,hw⟩

/-- Record, height and ratio bounds uniform over the choice of index. -/
theorem short_bounds (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (P : ℝ) :
    ∃ B' : ℝ, 1 ≤ B' ∧
      ∀ M : ℝ, 2 ≤ M → ∀ s₀ : ℤ, 0 < s₀ → ∃ T₀ : ℤ, 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T →
      ∀ {s : ℤ} (hs : 0 < s), Short μ p hT α P M hs →
        s₀ ≤ s ∧ s ≤ T ∧ IsRecord μ p hs (α/2) B' ∧
        M ≤ (T:ℝ)/s ∧ (T:ℝ)/s ≤ 2*M^P := by
  obtain ⟨B',hB',hrec⟩ := record_of_mem hμ hp₀ hI
  refine ⟨B',hB',?_⟩
  intro M hM s₀ hs₀
  have hm := zero_lt_one.trans_le (one_le_two.trans hM)
  let T₀ := ⌈(s₀:ℝ)*(2*M^P)⌉
  refine ⟨T₀,Int.ceil_pos.mpr (by positivity),?_⟩
  intro p hp T hT ht s hs h
  have ht' : (s₀:ℝ)*(2*M^P) ≤ T := Int.ceil_le.mp ht
  have hs' : 0 < (s:ℝ) := by exact_mod_cast hs
  have hg := ((le_div_iff₀ (by positivity : 0 < 2*M^P)).mpr ht').trans h.lower
  have hu := h.upper.trans (div_le_self ((Int.cast_pos.mpr hT).le) (one_le_two.trans hM))
  refine ⟨by exact_mod_cast hg, by exact_mod_cast hu, ?_,
    (le_div_iff₀' hs').mpr ((le_div_iff₀ hm).mp h.upper),
    (div_le_iff₀' hs').mpr ((div_le_iff₀ (by positivity)).mp h.lower)⟩
  obtain ⟨i,hi,rfl⟩ := h.record
  exact hrec p hp ⟨(half_pos hα.1).le,by linarith only [hα.2]⟩ hi

end LPP.SelectedScales
