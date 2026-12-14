module

public import LPP.Growth.FlatRow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Flat blocks of normalized sublevel lengths, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology
namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- Failure of doubling allows blocks of any prescribed radius. We take
J = 2r² directly, avoiding a rounding convention for the last block. -/
theorem flat_rows (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (h : ¬ RatioDoubling μ p₀ p₁) :
    ∃ K D : ℝ, 1 < K ∧ 0 < D ∧ ∀ r : ℕ, 0 < r →
      ∃ b : FlatRow μ p₀ p₁ K D, b.r = r := by
  obtain ⟨K,hK,hhalf⟩ := exists_firstHeight_half hμ hp₀ hI
  obtain ⟨c,C,hc,hC,hw⟩ := lengthRatio_window hμ hp₀ hI
  let D := C * 2 / c
  have hD : 0 < D := by unfold D; positivity
  refine ⟨K,D,hK,hD,?_⟩
  intro r hr
  obtain ⟨p,hp,a,N,ha,hN,haN,hJ,hq⟩ := exists_bad_window hμ hp₀ h hK (2*r*r)
  have hpp := hp₀.trans_le hp.1
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hpp
  let m := firstHeight μ p ha K
  have hm : ∀ j, 0 < m j := firstHeight_pos μ p ha K
  let u := fun j => lengthRatio μ p (scaleSlope μ p (hm j))
  have hlevel := fun {j} (hj : j ≤ 2*r*r) => firstHeight_level hμ hpp ha hN hK hJ hj
  have hb := fun {j} (hj : j ≤ 2*r*r) =>
    firstHeight_bounds hμ hpp ha hN haN hK (hlevel hj)
  have hu : ∀ j, j ≤ 2*r*r → c * widthRatio μ p ha ≤ u j ∧
      u j ≤ D * (c * widthRatio μ p ha) := by
    intro j hj
    have he : D * (c * widthRatio μ p ha) = C * 2 * widthRatio μ p ha := by
      unfold D
      rw [← mul_assoc,div_mul_cancel₀ _ hc.ne']
    rw [he]
    exact hw p hp ha (hm j) hN (hb hj).1 (hb hj).2.1 hq
  obtain ⟨l,hl,hv⟩ := exists_flat_interval hr hD hu (mul_pos hc (widthRatio_pos hμ hpp ha))
  refine ⟨{p := p, hp := hp, ρ := ρ, hρ := hρ, r := r, hr := hr,
           m := fun j => m (l+j), hm := fun j => hm (l+j),
           mono := ?_, growth := ?_, half := ?_, variation := ?_},rfl⟩
  · intro j k hjk hk
    exact firstHeight_mono hμ hpp ha hN haN hK (hlevel (show l+k ≤ 2*r*r by omega))
      (Nat.add_le_add_left hjk _)
  · intro j i hi
    obtain ⟨h₁,h₂⟩ := (hb (show l+j ≤ 2*r*r by omega)).2.2
    obtain ⟨h₃,h₄⟩ := (hb (show l+(j+i) ≤ 2*r*r by omega)).2.2
    have hki := pow_pos (zero_lt_one.trans hK) i
    constructor
    · refine (mul_le_mul_of_nonneg_left h₂ hki.le).trans (le_trans ?_
        (mul_le_mul_of_nonneg_left h₃ (by norm_num : (0:ℝ) ≤ 4)))
      rw [← Nat.add_assoc l j i,pow_add]
      exact le_of_eq (by ring)
    · refine h₄.trans (le_trans ?_ (mul_le_mul_of_nonneg_left h₁
        (show 0 ≤ 4 * K ^ i by positivity)))
      rw [← Nat.add_assoc l j i,pow_add]
      exact le_of_eq (by ring)
  · intro j hj
    rw [← Nat.add_assoc l j 1]
    exact hhalf p hp ha hN haN (hlevel (by omega))
  · simpa only [Nat.add_zero] using hv

end LPP.Growth
