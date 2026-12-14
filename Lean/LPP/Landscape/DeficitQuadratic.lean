module

public import LPP.DualRatio.Proposition
public import LPP.ParabolicPoint.Taylor
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Quadratic displacement cost in row coordinates, §2.2, p. 8

Proposition 12.1 proves the requisite curvature on the simplex. Transferring
it through the change of coordinates gives the two-sided estimate uniformly
for labels in a compact subinterval of the admissible range.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Landscape
open Shape Contact Directional ParabolicPoint

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p x : ℝ}

theorem deficit_quadratic_eq (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) (hx : 0 < x) :
    deficit μ p x = (quadratic (simplex μ) (fraction (ρ μ p)) (fraction x) /
      ((x+1)*(ρ μ p+1)^2)) * (x-ρ μ p)^2 := by
  have hy := ρ_pos hμ hp
  have hv : velocity μ (Shape.slope μ p) = fraction (ρ μ p) := by
    rw [velocity, label_slope hμ hp]
  have hd := Curvature.deriv_simplex_velocity hμ (Shape.slope μ p)
  rw [hv] at hd
  have ht := (velocity_mem hμ (Shape.slope μ p)).2
  rw [hv, intercept_slope hμ hp] at ht
  have hw := fraction_mem hx
  have hxw : (x+1) * fraction x = x := mul_div_cancel₀ _ (by positivity)
  have he := realShape_smul hμ (x+1) (by positivity) (fraction x,1-fraction x)
    ⟨hw.1.le, sub_nonneg.mpr hw.2.le⟩
  rw [show (x+1) • ((fraction x,1-fraction x) : ℝ × ℝ) = (x,1) by
    simp [Prod.smul_mk, mul_sub, hxw]] at he
  change crossSection μ x = (x+1)*simplex μ (fraction x) at he
  calc
    _ = (x+1) * (quadratic (simplex μ) (fraction (ρ μ p)) (fraction x) *
        (fraction x - fraction (ρ μ p))^2) := by
      rw [quadratic_mul, hd, sub_eq_iff_eq_add.mp ht, deficit, he]
      rw [Shape.slope]
      linear_combination (price μ p-p) * hxw
    _ = _ := by
      rw [show fraction x - fraction (ρ μ p) =
          (x-ρ μ p)/((x+1)*(ρ μ p+1)) by unfold fraction; field_simp; ring]
      field_simp

private theorem fraction_le {x y : ℝ} (hx : 0 < x) (h : x ≤ y) :
    fraction x ≤ fraction y := by
  rcases h.eq_or_lt with he|h
  · rw [he]
  exact (fraction_strict hx.le h).le

/-- The comparison on p. 8 now follows under (B), including when the
displacement vanishes. We allow an arbitrary nonnegative height multiplier. -/
theorem deficit_quadratic (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ ε c C : ℝ, 0 < ε ∧ 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ u : ℝ, |u| ≤ ε →
      0 < ρ μ p + u ∧ ∀ m : ℝ, 0 ≤ m →
      c*m*u^2 ≤ m*deficit μ p (ρ μ p+u) ∧ m*deficit μ p (ρ μ p+u) ≤ C*m*u^2 := by
  let a := ρ μ p₁/2
  let b := ρ μ p₀+a
  have hp₁ := hp₀.trans_le hI
  have hρ := (strictAntiOn_ρ hμ).antitoneOn
  have ha : 0 < a := half_pos (ρ_pos hμ hp₁)
  have hab : a ≤ b := le_add_of_nonneg_left (ρ_pos hμ hp₀).le
  have hb := ha.trans_le hab
  obtain ⟨_,hc,_,hf⟩ := DualRatio.proposition12_1 hμ
  obtain ⟨c,C,_,hlo,hhi,_,hdd,_⟩ := hf _ _ (fraction_mem ha).1
    (fraction_le ha hab) (fraction_mem hb).2
  refine ⟨a,c/2/((b+1)*(b+1)^2),C/2,ha,by positivity,by positivity,?_⟩
  intro p hp u hu
  have hp' := hp₀.trans_le hp.1
  have hy := ρ_pos hμ hp'
  have hya : 2*a ≤ ρ μ p := by
    rw [show 2*a = ρ μ p₁ from mul_div_cancel₀ _ two_ne_zero]
    exact hρ hp' hp₁ hp.2
  have hyb := hρ hp₀ hp' hp.1
  have hy' : ρ μ p ∈ Icc a b := ⟨by linarith, hyb.trans (le_add_of_nonneg_right ha.le)⟩
  have hx' : ρ μ p + u ∈ Icc a b :=
    ⟨by linarith only [hya,(abs_le.mp hu).1], add_le_add hyb (abs_le.mp hu).2⟩
  have hx := ha.trans_le hx'.1
  have hi : uIcc (fraction (ρ μ p)) (fraction (ρ μ p+u)) ⊆ Icc (fraction a) (fraction b) :=
    uIcc_subset_Icc ⟨fraction_le ha hy'.1, fraction_le hy hy'.2⟩
      ⟨fraction_le ha hx'.1, fraction_le hx hx'.2⟩
  obtain ⟨r,hr,he⟩ := quadratic_eq hc isOpen_Ioo (fraction_mem hy)
    (hi.trans (Icc_subset_Ioo (fraction_mem ha).1 (fraction_mem hb).2))
  have hdd' := hdd r (hi hr)
  have hden : 1 ≤ (ρ μ p+u+1)*(ρ μ p+1)^2 :=
    one_le_mul_of_one_le_of_one_le (by linarith) (one_le_pow₀ (by linarith))
  have hden' : (ρ μ p+u+1)*(ρ μ p+1)^2 ≤ (b+1)*(b+1)^2 :=
    mul_le_mul (add_le_add_left hx'.2 1) (pow_le_pow_left₀ (by positivity)
      (add_le_add_left hy'.2 1) 2) (by positivity) (by positivity)
  refine ⟨hx,?_⟩
  intro m hm
  rw [deficit_quadratic_eq hμ hp' hx, he, add_sub_cancel_left, ← mul_assoc, mul_comm m]
  have hn := div_nonneg (hlo.le.trans hdd'.1) (by norm_num : (0:ℝ) ≤ 2)
  have hlow := div_le_div₀ hn (div_le_div_of_nonneg_right hdd'.1 (by norm_num))
    (zero_lt_one.trans_le hden) hden'
  have hhigh := (div_le_self hn hden).trans (div_le_div_of_nonneg_right hdd'.2 (by norm_num))
  exact ⟨mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hlow hm) (sq_nonneg _),
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hhigh hm) (sq_nonneg _)⟩

end LPP.Landscape
