module

public import LPP.Slab.DeficitSides
public import LPP.Slab.Derivative
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! # A neighborhood of the smaller deficit sublevel, (6.11), p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B D x y C : ℝ} {H : ℤ}

/-- The supporting tangent at a boundary point of the larger sublevel
bounds the cost of moving into the smaller one. -/
theorem deficit_boundary_distance (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hH : 0 < H) (hC : 0 < C) (hx : 0 ≤ x) (hy : 0 < y)
    (h₁ : H * deficit μ p x ≤ D * costScale μ p hH)
    (h₂ : H * deficit μ p y = (D+1) * costScale μ p hH)
    (hd : |deriv (crossSection μ) y - p| ≤ C * costScale μ p hH / width μ p hH) :
    C⁻¹ * width μ p hH / H ≤ |x-y| := by
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hA := costScale_pos hμ hp hH
  have hw : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)
  have ht : deficit μ p y - deficit μ p x ≤ C * costScale μ p hH / width μ p hH * |x-y| := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_right hd (abs_nonneg _))
    rw [← abs_mul]
    refine le_trans ?_ (le_abs_self _)
    linarith only [deficit_tangent_deriv hμ hy p hx]
  have hh : costScale μ p hH ≤ (H:ℝ) * (C * costScale μ p hH / width μ p hH * |x-y|) := by
    linarith only [h₁,h₂,mul_le_mul_of_nonneg_left ht hH'.le]
  field_simp at hh ⊢
  linarith only [hh]

/-- At all large records the interval of radius εW/H centered at any
point of the D sublevel lies in the (D+1) sublevel. -/
theorem deficit_neighborhood (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) :
    ∃ (ε : ℝ) (H₀ : ℤ), 0 < ε ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ x : ℝ, 0 ≤ x → H * deficit μ p x ≤ D * costScale μ p hH →
      ∀ z : ℝ, |z-x| ≤ ε * width μ p hH / H →
        0 ≤ z ∧ H * deficit μ p z ≤ (D+1) * costScale μ p hH := by
  have hD' : 1 ≤ D+1 := by linarith only [hD]
  obtain ⟨C,H₁,hC,hH₁,hder⟩ := deriv_at_record hμ hp₀ hI hα hB hD'
  obtain ⟨H₂,_,hb⟩ := deficit_boundaries hμ hp₀ hI hD'
  refine ⟨C⁻¹,max H₁ H₂,inv_pos.mpr hC,hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH h₀ hrec x hx hd z hz
  have hp' := hp₀.trans_le hp.1
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hA := costScale_pos hμ hp' hH
  obtain ⟨l,r,hl,hlr,hle,hre,_,he⟩ := hb p hp hH ((le_max_right ..).trans h₀)
  have hm : x ∈ deficitSublevel μ p ((D+1) * costScale μ p hH / H) :=
    ⟨hx,(le_div_iff₀' hH').mpr (by linarith only [hd,hA])⟩
  rw [he] at hm
  have h := hder p hp hH ((le_max_left ..).trans h₀) hrec
  have h₁ := deficit_boundary_distance hμ hp' hH hC hx hl hd hle (h l hl.le hle.le)
  have h₂ := deficit_boundary_distance hμ hp' hH hC hx (hl.trans hlr) hd hre
    (h r (hl.trans hlr).le hre.le)
  rw [abs_of_nonneg (sub_nonneg.mpr hm.1)] at h₁
  rw [abs_of_nonpos (sub_nonpos.mpr hm.2)] at h₂
  have hz' : z ∈ Icc l r := by
    constructor <;> linarith only [h₁,h₂,(abs_le.mp hz).1,(abs_le.mp hz).2]
  rw [← he] at hz'
  exact ⟨hz'.1,(le_div_iff₀' hH').mp hz'.2⟩

end LPP.Slab
