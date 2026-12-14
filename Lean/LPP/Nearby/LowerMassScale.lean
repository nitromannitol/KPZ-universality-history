module

public import LPP.Nearby.Sublevel
public import LPP.Frequency.ScaleRatios
public import LPP.Record.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Comparing the doubled sublevel radius above a record with Δ, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Shape LowerTail Growth Slab Frequency

private theorem diameter_bounds {W w U D A L F : ℝ} (hw : 0 < w) (hU : 0 < U)
    (hD : 0 < D) (hA : 0 < A) (hL : 0 < L) (hF : 0 < F)
    (hl : w ≤ L * (U * D)) (hs : W ≤ F * w) :
    (4*F*L)⁻¹ * (W/U) ≤ D/4 ∧ 4 * (A/U) / D ≤ 4*L * (A/w) := by
  constructor
  · rw [inv_mul_le_iff₀ (by positivity),div_le_iff₀ hU]
    exact hs.trans ((mul_le_mul_of_nonneg_left hl hF.le).trans_eq (by ring))
  · rw [← mul_div_assoc, div_div, ← mul_div_assoc,
      div_le_div_iff₀ (by positivity) hw]
    linarith only [mul_le_mul_of_nonneg_left hl hA.le]

private theorem decay_ratio {W w x y L C c t r τ : ℝ} (hw : 0 < w) (hW : 0 < W)
    (ht : 0 < t) (hc : 0 < c) (hC : 0 < C) (hL : 0 < L) (hy : 0 < y) (hr : 0 < r)
    (hg : c*t^τ ≤ w/W) (hs : x/y ≤ C*(W/w)^r) :
    4*L * x ≤ (4*L*C/c^r) / (t^(τ*r)) * y := by
  have hinv := inv_anti₀ (show 0 < c*t^τ by positivity) hg
  rw [inv_div] at hinv
  have hp := Real.rpow_le_rpow (div_pos hW hw).le hinv hr.le
  rw [Real.inv_rpow (by positivity),Real.mul_rpow hc.le (by positivity),
    ← Real.rpow_mul ht.le] at hp
  have hu := (div_le_iff₀ hy).mp (hs.trans (mul_le_mul_of_nonneg_left hp hC.le))
  refine (mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ 4*L)).trans_eq ?_
  rw [← div_eq_mul_inv]
  ring

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- For a higher level U the second radius in (6.26) shrinks as a
power of U/H, while the sublevel length is still at least a constant
times the original width divided by U. -/
theorem radius_above_record (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ K d η : ℝ, 1 ≤ K ∧ 0 < d ∧ 0 < η ∧
      ∀ z ∈ Icc p₀ p₁, ∀ {H U : ℤ} (hH : 0 < H) (hU : 0 < U), H ≤ U →
      IsRecord μ z hH α B →
        let s := scaleSlope μ z hU
        let D := sublevelLength μ z s
        d * ((width μ z hH:ℝ) / U) ≤ D / 4 ∧
        4*s/D ≤ K / (((U:ℝ)/H)^η) * costPerWidth μ z hH := by
  obtain ⟨c,_,β,hc,_,hβ,hg⟩ := Record.proposition_6_7 hμ hp₀ hI hα hB
  obtain ⟨C,_,_,β',hC,_,_,hβ',hs⟩ := scale_ratios hμ hp₀ hI
  obtain ⟨L,_,_,hL,_,_,hl⟩ := Tube.contact_estimates hμ hp₀ hI
  obtain ⟨F₀,hF,hf⟩ := Growth.short_width_le hμ hp₀ hI
  have hτ : 0 < 1/(1+2*β) := by
    have : 0 < β := lt_trans (by norm_num) hβ.1
    positivity
  have hr := sub_pos.mpr hβ'.2
  refine ⟨max 1 (4*L*C/c^(1-β')), (4*F₀*L)⁻¹, 1/(1+2*β)*(1-β'),
    le_max_left ..,by positivity,mul_pos hτ hr,?_⟩
  intro z hz H U hH hU hle hrec s D
  have hz' := hp₀.trans_le hz.1
  have hw : 0 < (width μ z hU:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hz' le_rfl)
  have hW : 0 < (width μ z hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hz' le_rfl)
  have hlarge : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have hsmall : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hD : 0 < D := sublevel_pos hμ hz' (scaleSlope_pos hμ hz' hU)
  have hy : 0 < costPerWidth μ z hH := div_pos (costScale_pos hμ hz' hH) hW
  obtain ⟨hd,ht⟩ := diameter_bounds hw hlarge hD (costScale_pos hμ hz' hU) hL hF
    (hl z hz hU le_rfl).1 (hf z hz hH hU hle)
  have hr' := decay_ratio hw hW (div_pos hlarge hsmall) hc hC hL hy hr
    (hg z hz hH hU hle hrec).2 (hs z hz hH hU hle).2.1
  exact ⟨hd,(ht.trans hr').trans (mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_right (le_max_right ..) (by positivity)) hy.le)⟩

end LPP.Nearby
