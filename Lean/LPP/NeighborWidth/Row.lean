module

public import LPP.NeighborWidth.Shrink
public import LPP.Nearby.LowerMass
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The contact comparison for row labels in (11.7), p. 139 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

open Nearby Frequency

theorem row_lower (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hu : 0 < u) :
    ∃ c : ℝ, 0 < c ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      ∀ t : ℝ, u ≤ t * Real.sqrt (width μ p hT) → (∫ x,x ∂μ) < p-t →
        c*((width μ p hT:ℝ)/T) ≤ ρ μ (p-t) - ρ μ (p+t) := by
  obtain ⟨B,hB,hb⟩ := all_records hμ hp₀ hI
  obtain ⟨_,K,_,hK,hk⟩ := ProfileRate.scale_bounds hμ hp₀ hI
  obtain ⟨c,P,hc,_,hl⟩ := lower_mass hμ hp₀ hI
    (by norm_num : (1/4:ℝ) ∈ Ioo (0:ℝ) 1) hB
  let v := min 1 (u/K)
  have hv : 0 < v := by unfold v; positivity
  have hku : v*K ≤ u := (le_div_iff₀ hK).mp (min_le_right ..)
  refine ⟨c*v^P,by positivity,?_⟩
  intro p hp T hT t ht hm
  have hp' := hp₀.trans_le hp.1
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have h₁ : 0 < costPerWidth μ p hT := div_pos (costScale_pos hμ hp' hT) hW
  have h₂ : v * costPerWidth μ p hT ≤ t := by
    unfold costPerWidth
    rw [← mul_div_assoc,div_le_iff₀ hW]
    refine (mul_le_mul_of_nonneg_left (hk p hp hT).2 hv.le).trans ?_
    rw [← mul_assoc]
    refine (mul_le_mul_of_nonneg_right (hku.trans ht) (Real.sqrt_nonneg _)).trans_eq ?_
    rw [mul_assoc,← sq,Real.sq_sqrt hW.le]
  rw [← mass_eq hμ ((mul_pos hv h₁).le.trans h₂) hm]
  exact (hl p hp hT (hb p hp hT) v ⟨hv,min_le_left ..⟩
    (hm.trans_le (sub_le_sub_left h₂ p))).trans (mass_mono hμ (mul_pos hv h₁).le hm h₂)

theorem row_upper (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hU : 0 < U) :
    ∃ C L : ℝ, 0 < C ∧ 0 < L ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      L ≤ (T:ℝ) → ∀ t : ℝ, 0 ≤ t → t * Real.sqrt (width μ p hT) ≤ U →
        (∫ x,x ∂μ) < p-t ∧ ρ μ (p-t) - ρ μ (p+t) ≤ C*((width μ p hT:ℝ)/T) := by
  let δ := (p₀-(∫ x,x ∂μ))/2
  have hd : 0 < δ := half_pos (sub_pos.mpr hp₀)
  have hm : (∫ x,x ∂μ) < p₀-δ := by unfold δ; linarith only [hp₀]
  obtain ⟨γ,C,hγ,_,_,hC,hc⟩ := upper_mass hμ hp₀ hI zero_lt_one hd hm
  obtain ⟨L,hL,hl⟩ := shrink_to_cost hμ hp₀ hI hU (by positivity : 0 < 10*γ)
  refine ⟨C*L,L,by positivity,hL,?_⟩
  intro p hp T hT htl t ht hu
  obtain ⟨h,hh,hth,hs⟩ := hl hT htl
  obtain ⟨hw,_,hr⟩ := hs p hp
  obtain ⟨hδ,hc'⟩ := hc p hp hh
  have hW : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hu' := ((le_div_iff₀ (Real.sqrt_pos.mpr hW)).mpr hu).trans hr
  have hm' := hm.trans_le (sub_le_sub hp.1 hδ)
  have hm'' := hm'.trans_le (sub_le_sub_left hu' p)
  refine ⟨hm'',?_⟩
  rw [← mass_eq hμ ht hm'']
  refine ((mass_mono hμ ht hm' hu').trans hc').trans ?_
  rw [mul_assoc C L]
  refine mul_le_mul_of_nonneg_left ?_ hC.le
  rw [← mul_div_assoc,div_le_div_iff₀ (Int.cast_pos.mpr hh) (Int.cast_pos.mpr hT)]
  exact (mul_le_mul hw hth (Int.cast_pos.mpr hT).le hW.le).trans_eq (by ring)

theorem row_variation (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hu : 0 < u) (hU : u ≤ U) :
    ∃ c C L : ℝ, 0 < c ∧ 0 < C ∧ 0 < L ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      L ≤ (T:ℝ) → ∀ t : ℝ, t * Real.sqrt (width μ p hT) ∈ Icc u U →
        let a := ρ μ (p-t) - ρ μ (p+t)
        (∫ x,x ∂μ) < p-t ∧ c*((width μ p hT:ℝ)/T) ≤ a ∧ a ≤ C*((width μ p hT:ℝ)/T) := by
  obtain ⟨c,hc,hl⟩ := row_lower hμ hp₀ hI hu
  obtain ⟨C,L,hC,hL,h⟩ := row_upper hμ hp₀ hI (hu.trans_le hU)
  refine ⟨c,C,L,hc,hC,hL,?_⟩
  intro p hp T hT htl t ht
  have ht' := pos_of_mul_pos_left (hu.trans_le ht.1) (Real.sqrt_nonneg _)
  obtain ⟨hm,ha⟩ := h p hp hT htl t ht'.le ht.2
  exact ⟨hm,hl p hp hT t ht.1 hm,ha⟩

end LPP.NeighborWidth
