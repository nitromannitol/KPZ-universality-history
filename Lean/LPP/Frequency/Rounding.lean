module

public import LPP.Frequency.RatioBasic
public import LPP.Slab.RecordCompare
public import Mathlib.Data.Nat.Log
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Rounding record heights down to powers of two, Lemma 6.9 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Frequency
open LowerTail Slab

/-- Index of the largest dyadic height at most h, for h positive. -/
def dyadicIndex (h : ℤ) : ℕ := Nat.log 2 h.toNat

theorem dyadicIndex_mono : Monotone dyadicIndex :=
  fun _ _ h => Nat.log_mono_right (Int.toNat_le_toNat h)

variable {h H : ℤ}

theorem dyadicIndex_bounds (hh : 0 < h) :
    (2:ℤ)^dyadicIndex h ≤ h ∧ h < 2 * (2:ℤ)^dyadicIndex h := by
  have hn : 0 < h.toNat := by omega
  have hl := Nat.pow_log_le_self 2 hn.ne'
  have hu := Nat.lt_pow_succ_log_self (by decide : 1 < 2) h.toNat
  rw [pow_succ'] at hu
  have h₁ : (2:ℤ)^dyadicIndex h ≤ h.toNat := by exact_mod_cast hl
  have h₂ : (h.toNat:ℤ) < 2 * (2:ℤ)^dyadicIndex h := by exact_mod_cast hu
  rw [Int.toNat_of_nonneg hh.le] at h₁ h₂
  exact ⟨h₁,h₂⟩

theorem dyadicIndex_cast (hh : 0 < h) :
    (((2:ℤ)^dyadicIndex h:ℤ):ℝ) ≤ (h:ℝ) ∧
    (h:ℝ) ≤ 2 * (((2:ℤ)^dyadicIndex h:ℤ):ℝ) := by
  obtain ⟨hl,hu⟩ := dyadicIndex_bounds hh
  exact ⟨Int.cast_le.mpr hl,by exact_mod_cast hu.le⟩

private theorem ratio_of_two {x y u v : ℝ} (hx : 0 < x) (hy : 0 < y)
    (hu : 0 < u) (hv : 0 < v)
    (hl : x ≤ u) (ha : u ≤ 2*x) (hk : y ≤ v) (hb : v ≤ 2*y) :
    x/y ≤ 2*(u/v) ∧ u/v ≤ 2*(x/y) := by
  rw [← mul_div_assoc,← mul_div_assoc,div_le_div_iff₀ hy hv,div_le_div_iff₀ hv hy]
  constructor
  · exact (mul_le_mul hl hb hv.le hu.le).trans_eq (by ring)
  · exact (mul_le_mul ha hk hy.le (by positivity)).trans_eq (by ring)

/-- Comparing the two dyadic heights introduces at most a factor
two in either direction. -/
theorem dyadicIndex_ratio (hh : 0 < h) (hH : 0 < H) :
    let t := (2:ℝ)^(-((dyadicIndex H:ℝ) - dyadicIndex h))
    t ≤ 2 * ((h:ℝ)/H) ∧ (h:ℝ)/H ≤ 2*t := by
  let t := (2:ℝ)^(-((dyadicIndex H:ℝ) - dyadicIndex h))
  have ht : t = (((2:ℤ)^dyadicIndex h:ℤ):ℝ) / ((2:ℤ)^dyadicIndex H:ℤ) := by
    unfold t
    rw [dyadic_ratio_eq,neg_sub]
  change t ≤ _ ∧ _ ≤ 2*t
  rw [ht]
  obtain ⟨h₁,h₂⟩ := dyadicIndex_cast hh
  obtain ⟨h₃,h₄⟩ := dyadicIndex_cast hH
  exact ratio_of_two (Int.cast_pos.mpr (dyadic_pos _)) (Int.cast_pos.mpr (dyadic_pos _))
    (Int.cast_pos.mpr hh) (Int.cast_pos.mpr hH) h₁ h₂ h₃ h₄

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The same enlarged record constant works for all rounded heights. -/
theorem rounded_record (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : 0 ≤ α) (hB : 1 ≤ B) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), IsRecord μ p hH α B →
      IsRecord μ p (dyadic_pos (dyadicIndex H)) α D := by
  obtain ⟨D,hD,hr⟩ := record_comparable hμ hp₀ hI hα hB 2
  refine ⟨D,hD,?_⟩
  intro p hp H hH h
  obtain ⟨hl,hu⟩ := dyadicIndex_cast hH
  exact hr p hp hH (dyadic_pos _) h (by linarith only [hl,(Int.cast_pos.mpr hH : (0:ℝ) < H)]) hu

/-- Costs and widths at the two heights are uniformly comparable. -/
theorem rounded_scales (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ p ∈ Icc p₀ p₁, ∀ {h : ℤ} (hh : 0 < h),
      (width μ p hh:ℝ) ≤ K * W μ p (dyadicIndex h) ∧
      costScale μ p hh ≤ K * F μ p (dyadicIndex h) ∧
      W μ p (dyadicIndex h) ≤ K * width μ p hh ∧
      F μ p (dyadicIndex h) ≤ K * costScale μ p hh := by
  obtain ⟨K,hK,hs⟩ := scales_of_height_le hμ hp₀ hI 2
  refine ⟨K,hK,?_⟩
  intro p hp h hh
  obtain ⟨hl,hu⟩ := dyadicIndex_cast hh
  obtain ⟨hw,hf⟩ := hs p hp (dyadic_pos _) hh hu
  exact ⟨hw,hf,hs p hp hh (dyadic_pos _) (by linarith only [hl,(Int.cast_pos.mpr hh : (0:ℝ) < h)])⟩

end LPP.Frequency
