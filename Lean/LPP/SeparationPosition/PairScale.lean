module

public import LPP.SeparationPosition.Diameter
public import LPP.Slab.Scale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Along and transverse scales for an arbitrary pair of sites -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.SeparationPosition
open Layer Shape Stationary Directional Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- The final transverse length is bounded by the residual in stations
plus one station of rounding error. -/
theorem transverse_residual (v : ℝ) {w : ℝ} (hw : 1 ≤ w) (a b : Site) :
    ((|b.1-(along v a b).1|:ℤ):ℝ)/w ≤ 1 + residual v w a b := by
  have hw' := zero_lt_one.trans_le hw
  have hx : x v 0 w b - x v 0 w a =
      ((b.1:ℝ)-a.1-v*((layer b:ℝ)-layer a))/w := by unfold x; ring
  rw [Int.cast_abs,Int.cast_sub,residual,hx,abs_div,abs_of_pos hw',← div_self hw'.ne',
    ← add_div]
  apply div_le_div_of_nonneg_right _ hw'.le
  have h₁ := abs_sub ((b.1:ℝ)-a.1-v*((layer b:ℝ)-layer a))
    (((along v a b).1:ℝ)-a.1-v*((layer b:ℝ)-layer a))
  rw [sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,add_comm] at h₁
  exact h₁.trans (add_le_add ((along_approx ..).trans hw) le_rfl)

theorem pair_scales (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ B β : ℝ, 0 < B ∧ β ∈ Ioo (0:ℝ) 1 ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {T : ℤ} (hT : 0 < T), ∀ a b : Site, layer b - layer a = T →
      let v := fraction (Contact.ρ μ p)
      let V := B*(1+residual v (width μ p hT) a b)^β*costScale μ p hT
      let z := along v a b
      let l := |b.1-z.1|
      (∀ h : 0 < z.2-a.2, costScale μ p h ≤ V) ∧ (0 < l → Λ μ p l ≤ V) := by
  obtain ⟨c,D,β,hc,hD,hβ,hh⟩ := Λ_power hμ hp₀ hI
  obtain ⟨K,hK,hk⟩ := Λ_width hμ hp₀ hI
  let B := max (shortCost+2) (max (K/c) (D*K))
  have hB : 0 < B := (by linarith only [shortCost_nonneg] : 0 < shortCost+2).trans_le
    (le_max_left ..)
  have hb := (by norm_num : (0:ℝ)<1/2).trans hβ.1
  refine ⟨B,β,hB,⟨hb,hβ.2⟩,?_⟩
  intro p hp T hT a b hab v V z l
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have hW : 1 ≤ (width μ p hT:ℝ) := by exact_mod_cast (widthAt_pos hμ hp' (hm := hT) le_rfl)
  have hY : 1 ≤ (1+residual v (width μ p hT) a b)^β :=
    Real.one_le_rpow (le_add_of_nonneg_right (abs_nonneg _)) hb.le
  have hV : B*costScale μ p hT ≤ V :=
    mul_le_mul_of_nonneg_right (le_mul_of_one_le_right hB.le hY) hA.le
  constructor
  · intro h
    have hm : z.2-a.2 ≤ T := (along_vertical (fraction_mem (Contact.ρ_pos hμ hp'))
      (show layer a < layer b by omega)).2.trans_eq hab
    exact (short_scale_le hμ hp' hT h hm).trans
      ((mul_le_mul_of_nonneg_right (le_max_left ..) hA.le).trans hV)
  intro hl
  have hkw := (hk p hp hT).2
  rcases le_total (l:ℝ) (width μ p hT) with h|h
  · have hl' : 1 ≤ (l:ℝ) := by exact_mod_cast (show 1 ≤ l by omega)
    have h₁ := ((hh p hp hl' h).1).trans hkw
    have h₂ : K/c ≤ B := (le_max_left ..).trans (le_max_right ..)
    apply le_trans _ ((mul_le_mul_of_nonneg_right h₂ hA.le).trans hV)
    rw [div_mul_eq_mul_div,le_div_iff₀ hc,mul_comm]
    exact h₁
  have h₁ := (hh p hp hW h).2
  have h₂ := Real.rpow_le_rpow (div_nonneg (Int.cast_pos.mpr hl).le (zero_le_one.trans hW))
    (transverse_residual v hW a b) hb.le
  have h₃ : D*K ≤ B := (le_max_right ..).trans (le_max_right ..)
  apply h₁.trans
  have hv := mul_le_mul (mul_le_mul_of_nonneg_left h₂ (zero_le_one.trans hD)) hkw
    (Λ_pos hμ hp' (width μ p hT)).le (mul_nonneg (zero_le_one.trans hD) (zero_le_one.trans hY))
  exact hv.trans (le_trans (le_of_eq (by ring :
    D*(1+residual v (width μ p hT) a b)^β*(K*costScale μ p hT) =
    D*K*(1+residual v (width μ p hT) a b)^β*costScale μ p hT))
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h₃ (zero_le_one.trans hY)) hA.le))

end LPP.SeparationPosition
