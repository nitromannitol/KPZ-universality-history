module

public import LPP.Slab.HighTubeLocal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Localization of high connections by (3.17), Lemma 6.6, p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Tube LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {H : ℤ} {p₀ p₁ p c k F : ℝ}

/-- Outside a single deviation event all high connections from the given
interval are already inside the tube. -/
theorem highConnections_subset_union (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hH : 0 < H) (hF : 0 ≤ F) (hk : 0 < k) (D : ℝ) (z : ℤ) (ρ R : ℝ) :
    highConnections μ p hH D F z ⊆ highTube μ p hH D F z ρ R ∪
      deviation H ρ z (width μ p hH) p (price μ p) (costScale μ p hH) k (k*R) := by
  intro ω hω
  refine or_iff_not_imp_right.mpr ?_
  intro he i hi y hy
  obtain ⟨a,ha⟩ := hω i hi y hy
  refine ⟨a,ha,?_⟩
  intro v hv
  have hv' : 0 ≤ v.2 ∧ v.2 < H := by
    obtain ⟨b,d,_⟩ := hv
    exact ⟨b.le.2,lt_of_le_of_lt d.le.2 (by dsimp; omega)⟩
  refine ⟨hv'.1,hv'.2,?_⟩
  by_contra! hx
  let b : Piece := ⟨(i,0),(i+y,H-1),a⟩
  have hi' : |position ρ b.start - z| ≤ width μ p hH := by
    simp only [position,b,Int.cast_zero,mul_zero,sub_zero,
      abs_of_nonneg (sub_nonneg.mpr (Int.cast_le.mpr hi.1))]
    rw [sub_le_iff_le_add']
    exact_mod_cast hi.2.le
  apply he
  refine ⟨b,le_rfl,by dsimp [b]; omega,hi',v,hv,?_⟩
  have hA := costScale_pos hμ hp hH
  have hw : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)
  have hs : 0 ≤ b.score ω p (price μ p) / costScale μ p hH :=
    div_nonneg ((mul_nonneg hF hA.le).trans ha) hA.le
  refine lt_of_lt_of_le ?_ (le_add_of_nonneg_left hs)
  rw [lt_div_iff₀ hw,mul_assoc]
  exact mul_lt_mul_of_pos_left hx hk

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

/-- Exponential localization error, uniform in the row count and in the
contact, the allowed displacement range and the location of the starts. -/
theorem high_tube_error :
    ∃ b C : ℝ, 0 < b ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p,
      ∀ {H : ℤ} (hH : 0 < H), ∀ D F : ℝ, 0 ≤ F → ∀ z : ℤ, ∀ R : ℝ, 0 ≤ R →
        (iid μ).real (highConnections μ p hH D F z) ≤
          (iid μ).real (highTube μ p hH D F z ρ R) + C * Real.exp (-b*R) := by
  obtain ⟨_,k,C,_,hk,hC,h⟩ := contact_estimates hμ hp₀ hI
  refine ⟨k*k,C,mul_pos hk hk,hC,?_⟩
  intro p hp ρ hρ H hH D F hF z R hR
  have hi := highConnections_subset_union hμ (hp₀.trans_le hp.1) hH hF hk D z ρ R
  refine (measureReal_mono hi).trans ((measureReal_union_le _ _).trans (add_le_add le_rfl ?_))
  rw [show -(k*k)*R = -k*(k*R) by ring]
  exact ((h p hp hH le_rfl).2.2 ρ hρ).2 z (k*R) (mul_nonneg hk.le hR)

/-- Any fixed positive lower probability for unrestricted connections
persists, up to a factor of two, inside a uniform tube. -/
theorem high_tube (hc : 0 < c) :
    ∃ R : ℝ, 0 < R ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p,
      ∀ {H : ℤ} (hH : 0 < H), ∀ D F : ℝ, 0 ≤ F → ∀ z : ℤ,
        c ≤ (iid μ).real (highConnections μ p hH D F z) →
        c/2 ≤ (iid μ).real (highTube μ p hH D F z ρ R) := by
  obtain ⟨b,C,hb,hC,h⟩ := high_tube_error hμ hp₀ hI
  let R := (2*C/c)/b
  have hR : 0 < R := by unfold R; positivity
  have hu : C * Real.exp (-b*R) ≤ c/2 := by
    have he : b*R = 2*C/c := mul_div_cancel₀ _ hb.ne'
    rw [neg_mul,Real.exp_neg,← div_eq_mul_inv,div_le_div_iff₀ (Real.exp_pos _) (by norm_num)]
    have hl : 2*C/c ≤ Real.exp (b*R) := by linarith only [he,Real.add_one_le_exp (b*R)]
    exact (mul_comm C 2).trans_le ((div_le_iff₀' hc).mp hl)
  refine ⟨R,hR,?_⟩
  intro p hp ρ hρ H hH D F hF z hz
  linarith only [hz,h p hp ρ hρ hH D F hF z R hR.le,hu]

end LPP.Slab

