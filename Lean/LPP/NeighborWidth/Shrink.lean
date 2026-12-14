module

public import LPP.NeighborWidth.Growth
public import LPP.Slab.Nearby
public import LPP.Nearby.UpperMass
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Changing the label at a smaller height, p. 139 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

open Frequency

theorem shrink_to_cost (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hK : 0 < K) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : ℝ, 0 < L ∧ ∀ {T : ℤ} (hT : 0 < T), L ≤ (T:ℝ) →
      ∃ h : ℤ, ∃ hh : 0 < h, (T:ℝ) ≤ L*h ∧
      ∀ p ∈ Icc p₀ p₁, (width μ p hh:ℝ) ≤ width μ p hT ∧
        (width μ p hT:ℝ) ≤ L * width μ p hh ∧
        K / Real.sqrt (width μ p hT) ≤ ε * costPerWidth μ p hh := by
  obtain ⟨c,_,hc,_,hc'⟩ := ProfileRate.scale_bounds hμ hp₀ hI
  obtain ⟨L,hL,hl⟩ := shrink hμ hp₀ hI
    (by positivity : 0 < min 1 ((ε*c/K)^2))
  refine ⟨L,hL,?_⟩
  intro T hT ht
  obtain ⟨h,hh,_,hu,hs⟩ := hl hT ht
  refine ⟨h,hh,hu,?_⟩
  intro p hp
  obtain ⟨ha,hb⟩ := hs p hp
  have hl := hp₀.trans_le hp.1
  have hw : 0 < (width μ p hh:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hl le_rfl)
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hl le_rfl)
  refine ⟨ha.trans (mul_le_of_le_one_left hW.le (min_le_left ..)),hb,?_⟩
  have hx := Real.sqrt_le_sqrt
    (ha.trans (mul_le_mul_of_nonneg_right (min_le_right ..) hW.le))
  rw [Real.sqrt_mul (by positivity),Real.sqrt_sq (by positivity),div_mul_eq_mul_div,
    le_div_iff₀ hK] at hx
  unfold costPerWidth
  rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) hw]
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
    (hc' p hp hh).1 hε.le) (Real.sqrt_nonneg _))
  have hi := mul_le_mul_of_nonneg_left hx (Real.sqrt_nonneg (width μ p hh))
  rw [← mul_assoc,← sq,Real.sq_sqrt hw.le] at hi
  linarith only [hi]

theorem row_neighbor (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hK : 0 < K) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ b ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      |b-p| ≤ K / Real.sqrt (width μ p hT) →
        (width μ b hT:ℝ) ≤ C*width μ p hT ∧ (width μ p hT:ℝ) ≤ C*width μ b hT := by
  obtain ⟨ε,B,hε,hB,hb⟩ := nearby_labels hμ hp₀ hI
  obtain ⟨L,hL,hl⟩ := shrink_to_cost hμ hp₀ hI hK hε
  obtain ⟨D,hD,hd⟩ := scales_linear hμ hp₀
  let C := max (D*L) (L*B)
  have hC : 0 < C := lt_of_lt_of_le (by positivity) (le_max_left ..)
  refine ⟨C,hC,?_⟩
  intro p hp b hbi T hT he
  rcases le_total (T:ℝ) L with ht | ht
  · have hw (b : ℝ) (hi : b ∈ Icc p₀ p₁) :
        1 ≤ (width μ b hT:ℝ) ∧ (width μ b hT:ℝ) ≤ C :=
      ⟨by exact_mod_cast widthAt_pos hμ (hp₀.trans_le hi.1) (hm:=hT) le_rfl,
        ((hd b hi.1 hT).2.trans (mul_le_mul_of_nonneg_left ht hD.le)).trans (le_max_left ..)⟩
    exact ⟨(hw b hbi).2.trans (le_mul_of_one_le_right hC.le (hw p hp).1),
      (hw p hp).2.trans (le_mul_of_one_le_right hC.le (hw b hbi).1)⟩
  obtain ⟨h,hh,_,hs⟩ := hl hT ht
  obtain ⟨hp₁,hp₂,hp₃⟩ := hs p hp
  obtain ⟨hb₁,hb₂,_⟩ := hs b hbi
  have hw : 0 < (width μ p hh:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  unfold costPerWidth at hp₃
  rw [← mul_div_assoc] at hp₃
  obtain ⟨_,_,h₁,h₂⟩ := hb p hp b hbi hh ((le_div_iff₀ hw).mp (he.trans hp₃))
  have hlt {x y z : ℝ} (hz : 0 ≤ z) (hx : x ≤ B*y) (hy : y ≤ z) : L*x ≤ C*z := by
    refine (mul_le_mul_of_nonneg_left (hx.trans (mul_le_mul_of_nonneg_left hy hB.le)) hL.le).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (le_max_right ..) hz
  exact ⟨hb₂.trans (hlt (Nat.cast_nonneg _) h₁ hp₁),
    hp₂.trans (hlt (Nat.cast_nonneg _) h₂ hb₁)⟩

end LPP.NeighborWidth
