module

public import LPP.Slab.RecordBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A record at a maximizing width, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α : ℝ}

/-- Maximize Λ(r) / r^(α/2) over the integers in [1,M]. The inequality
is written without division by the scale. -/
theorem max_ratio_width (μ : Measure ℝ) [IsProbabilityMeasure μ] (p α : ℝ)
    {M : ℕ} (hM : 1 ≤ M) :
    ∃ r : ℕ, 1 ≤ r ∧ r ≤ M ∧ ∀ n : ℕ, 1 ≤ n → n ≤ M →
      Λ μ p n ≤ ((n:ℝ)/r)^(α/2) * Λ μ p r := by
  obtain ⟨r,hr,hmax⟩ := (Finset.Icc 1 M).exists_max_image
    (fun n : ℕ => Λ μ p n / (n:ℝ)^(α/2)) ⟨1,Finset.mem_Icc.mpr ⟨le_rfl,hM⟩⟩
  obtain ⟨hr₁,hrM⟩ := Finset.mem_Icc.mp hr
  refine ⟨r,hr₁,hrM,?_⟩
  intro n hn hnm
  have hr' : 0 < (r:ℝ) := Nat.cast_pos.mpr hr₁
  have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr hn
  have h := hmax n (Finset.mem_Icc.mpr ⟨hn,hnm⟩)
  rw [div_le_div_iff₀ (by positivity) (by positivity)] at h
  rw [Real.div_rpow hn'.le hr'.le,div_mul_eq_mul_div,le_div_iff₀ (by positivity),mul_comm _ (Λ μ p r)]
  exact h

/-- The record constant is uniform in the upper cutoff M. -/
theorem record_at_max_ratio (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : 0 < α) :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ p ∈ Icc p₀ p₁, ∀ r : ℕ, 1 ≤ r →
      (∀ n : ℕ, 1 ≤ n → n ≤ r → Λ μ p n ≤ ((n:ℝ)/r)^(α/2) * Λ μ p r) →
      IsRecord μ p (height_pos μ p r) (α/2) B := by
  obtain ⟨D,hD,hd⟩ := height_bounds hμ hp₀ hI
  obtain ⟨c,_,_,hc,_,_,hpow⟩ := Λ_power hμ hp₀ hI
  obtain ⟨C,hC,hrev⟩ := Λ_width hμ hp₀ hI
  let J := max 1 (c⁻¹*C)
  have hJ : 1 ≤ J := le_max_left ..
  have hJ' := zero_lt_one.trans_le hJ
  have hD' := zero_lt_one.trans_le hD
  have ha := (half_pos hα).le
  have hb := one_le_mul_of_one_le_of_one_le hJ (Real.one_le_rpow hD ha)
  refine ⟨J*D^(α/2)*2^(α/2),one_le_mul_of_one_le_of_one_le hb
    (Real.one_le_rpow (by norm_num) ha),?_⟩
  intro p hp r hr hmax
  have hp' := hp₀.trans_le hp.1
  have hr₁ : 1 ≤ (r:ℝ) := by exact_mod_cast hr
  have hr' := zero_lt_one.trans_le hr₁
  let hm := height_pos μ p r
  let w := width μ p hm
  have hw := (hd p hp r hr₁).2.2
  have hw' : 0 < (w:ℝ) := hr'.trans_le (le_width_height hμ hp' r)
  have hA := Λ_pos hμ hp' r
  apply isRecord_of_nat hμ hp' ha (zero_le_one.trans hb)
  intro n hn hnw
  have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr hn
  have hu : Λ μ p n ≤ J * ((n:ℝ)/r)^(α/2) * Λ μ p r := by
    rcases le_total n r with h | h
    · exact (hmax n hn h).trans (mul_le_mul_of_nonneg_right
        (le_mul_of_one_le_left (by positivity) hJ) hA.le)
    have hv := (hpow p hp (by exact_mod_cast hn : 1 ≤ (n:ℝ))
      (by exact_mod_cast hnw : (n:ℝ) ≤ w)).1.trans (hrev p hp hm).2
    have hl := (le_inv_mul_iff₀ hc).mpr hv
    rw [← mul_assoc] at hl
    have ht : 1 ≤ ((n:ℝ)/r)^(α/2) :=
      Real.one_le_rpow ((one_le_div hr').mpr (by exact_mod_cast h)) ha
    exact hl.trans (mul_le_mul_of_nonneg_right
      ((le_max_right ..).trans (le_mul_of_one_le_right hJ'.le ht)) hA.le)
  have hg : (n:ℝ)/r ≤ D * ((n:ℝ)/w) := by
    rw [← mul_div_assoc,div_le_div_iff₀ hr' hw']
    exact (mul_le_mul_of_nonneg_left hw hn'.le).trans_eq (by ring)
  have hu' := Real.rpow_le_rpow (by positivity) hg ha
  rw [Real.mul_rpow hD'.le (by positivity)] at hu'
  refine hu.trans (mul_le_mul_of_nonneg_right ?_ hA.le)
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left hu' hJ'.le

end LPP.Slab
