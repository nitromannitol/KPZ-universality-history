module

public import LPP.ApproxScale.Selection
public import LPP.Frequency.Power
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The chosen final-rectangle height and both scale comparisons -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Topology

namespace LPP.LastRectangle
open Frequency Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

theorem short_height (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ B' : ℝ, 1 ≤ B' ∧ ∀ {Y δ : ℝ}, 0 < Y → δ ∈ Ioc (0:ℝ) (1/16) →
    ∀ {H₀ : ℤ}, 0 < H₀ → ∃ (r K : ℝ) (T₀ : ℤ), 0 < r ∧ 0 < K ∧ 0 < T₀ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
    ∃ H : ℤ, ∃ hH : 0 < H, H₀ ≤ H ∧ IsRecord μ p hH (α/2) B' ∧
      r*T ≤ (H:ℝ) ∧ (H:ℝ) ≤ δ*T ∧ 16*H ≤ T ∧
      (width μ p hT:ℝ) ≤ K*width μ p hH ∧ Y*costScale μ p hH ≤ costScale μ p hT := by
  obtain ⟨B',P,_,_,hB',_,_,_,hs⟩ := ApproxScale.select_record hμ hp₀ hI hα hB
  obtain ⟨κ,_,C,hκ,_,hC,h⟩ := record_height_power hμ hp₀ hI hα hB
  refine ⟨B',hB',?_⟩
  intro Y δ hY hδ H₀ hH₀
  obtain ⟨R,hR⟩ := eventually_atTop.1 ((tendsto_rpow_atTop hκ.1).eventually
    (eventually_ge_atTop (Y*C)))
  let L := max 2 (max (1/δ+1) (R+1))
  have hL : 2 ≤ L := le_max_left ..
  have hL₀ : 0 < L := by linarith
  have hL₁ : 1/δ+1 ≤ L := le_trans (le_max_left ..) (le_max_right ..)
  have hL₂ : R+1 ≤ L := le_trans (le_max_right ..) (le_max_right ..)
  obtain ⟨T₀,hT₀,hu⟩ := hs L hL H₀ hH₀
  refine ⟨1/(2*L^P),2*(2*L^P),T₀,by positivity,by positivity,hT₀,?_⟩
  intro p hp T hT ht hr
  obtain ⟨H,hH,M,h₀,hrec,hM,hT',_,hm,hM',hl,hw,_⟩ := hu p hp hT ht hr
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hth : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hmt : (M:ℝ) ≤ T/(H:ℝ) :=
    (le_div_iff₀ hH').mpr (by exact_mod_cast hT')
  have hd : (H:ℝ) ≤ δ*T := by
    have hx : 1/δ ≤ T/(H:ℝ) := by linarith only [hL₁,hm,hmt]
    simpa only [one_mul,mul_comm _ δ] using (div_le_div_iff₀ hδ.1 hH').mp hx
  have h₁ : 16*H ≤ T := by
    have h₂ := hd.trans (mul_le_mul_of_nonneg_right hδ.2 hth.le)
    exact_mod_cast (by linarith only [h₂] : 16*(H:ℝ) ≤ T)
  refine ⟨H,hH,h₀,hrec,?_,hd,h₁,hw.trans ?_,?_⟩
  · rw [one_div,inv_mul_eq_div]
    exact hl
  · exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hM' (by norm_num))
      (Nat.cast_nonneg _)
  have h₂ := (le_max_right ..).trans (h p hp hH hT (by omega) hr).2
  have h₃ := hR ((T:ℝ)/H) (by linarith only [hm,hmt,hL₂])
  have hy : Y*(C*((H:ℝ)/T)^κ) ≤ 1 := by
    rw [← inv_div,Real.inv_rpow (by positivity),← mul_assoc,← div_eq_mul_inv]
    exact (div_le_one (by positivity)).mpr h₃
  have h₄ := (mul_le_mul_of_nonneg_left h₂ hY.le).trans hy
  rw [← mul_div_assoc,div_le_one (costScale_pos hμ (hp₀.trans_le hp.1) hT)] at h₄
  exact h₄

end LPP.LastRectangle
