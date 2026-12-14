module

public import LPP.Contact.Sublinear
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A uniform power bound on short shape sublevels, p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Contact
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

private theorem round_level {s d : ℝ} (hs : 0 < s) (hd : s ≤ d) :
    ∃ m : ℤ, 0 < m ∧ s ≤ d / m ∧ (m:ℝ)⁻¹ ≤ (2/d)*s := by
  let m := ⌊d/s⌋
  have h₁ : (1:ℤ) ≤ m := Int.le_floor.mpr (by rw [Int.cast_one]; exact (one_le_div hs).mpr hd)
  have hm : (1:ℝ) ≤ m := by exact_mod_cast h₁
  have hp := zero_lt_one.trans_le hm
  refine ⟨m,h₁,(le_div_iff₀' hp).mpr ((le_div_iff₀ hs).mp (Int.floor_le _)),?_⟩
  have hb : d / s ≤ 2 * m := (Int.lt_floor_add_one _).le.trans (by linarith only [hm])
  have hd' := hs.trans_le hd
  rw [← one_div,div_mul_eq_mul_div,div_le_div_iff₀ hp hd']
  linarith only [(div_le_iff₀ hs).mp hb]

/-- It suffices to compare with the sublevel at the integer part of d/s,
where d is a uniform lower bound on all positive-height costs. -/
theorem sublevel_of_lower (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hrec : RecordLower μ p₀ p₁) :
    ∃ ω K d : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < K ∧ 0 < d ∧
      ∀ p ∈ Icc p₀ p₁, ∀ s ∈ Icc (0:ℝ) d, sublevelLength μ p s ≤ K * s^ω := by
  obtain ⟨ω,C,hω,hC,h⟩ := width_sublinear hμ hp₀ hI hrec
  obtain ⟨d,_,hd,_,ha⟩ := scale_bounds hμ hp₀ hI
  obtain ⟨B,_,_,hB,_,_,hb⟩ := Tube.contact_estimates hμ hp₀ hI
  let K := B*C*(2/d)^ω
  refine ⟨ω,K,d,hω,by unfold K; positivity,hd,?_⟩
  intro p hp
  have hp' := hp₀.trans_le hp.1
  have ht (s : ℝ) (hs : 0 < s) (hsd : s ≤ d) : sublevelLength μ p s ≤ K * s^ω := by
    obtain ⟨m,hm,hs',hl⟩ := round_level hs hsd
    have hm' : 0 < (m:ℝ) := Int.cast_pos.mpr hm
    have hsA := hs'.trans (div_le_div_of_nonneg_right (ha p hp hm hm le_rfl).1 hm'.le)
    have he : (m:ℝ) * sublevelLength μ p (costScale μ p hm / m) ≤ B * width μ p hm :=
      (hb p hp hm le_rfl).2.1
    calc
      _ ≤ sublevelLength μ p (costScale μ p hm / m) := sublevelLength_mono hμ hp' hsA
      _ ≤ B * (C*(m:ℝ)^(1-ω)) / m :=
        (le_div_iff₀' hm').mpr (he.trans (mul_le_mul_of_nonneg_left (h p hp hm) hB.le))
      _ = B*C*((m:ℝ)⁻¹)^ω := by
        rw [← mul_assoc,mul_div_assoc,← Real.rpow_sub_one hm'.ne',
          show 1-ω-1 = -ω by ring,Real.rpow_neg hm'.le,Real.inv_rpow hm'.le]
      _ ≤ B*C*((2/d)*s)^ω := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow (by positivity) hl hω.1.le) (by positivity)
      _ = K*s^ω := by rw [Real.mul_rpow (by positivity) hs.le,← mul_assoc]
  rintro s ⟨hs,hu⟩
  rcases hs.eq_or_lt with rfl|hs
  · have hct : Continuous (fun s : ℝ => K * s^ω) :=
      continuous_const.mul (Real.continuous_rpow_const hω.1.le)
    refine ge_of_tendsto ((hct.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))) ?_
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hd)]
      with t (ht₀ : 0 < t) (htd : t < d) using
        (sublevelLength_mono hμ hp' ht₀.le).trans (ht t ht₀ htd.le)
  exact ht s hs hu

end LPP.Contact
