module

public import LPP.Slab.TreeScaleBasic
public import LPP.Slab.RecordCompare
public import LPP.Tube.Comparison
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Heights and displacement errors in a stage of the tree, p. 78 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)

include hμ hp₀ hI

/-- If a dyadic stage had height larger than H, width comparison in
the opposite direction would force its target width to be large. -/
theorem stage_height :
    ∃ c C : ℝ, 0 < c ∧ c ≤ 1 ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      ∀ n : ℝ, 1 ≤ n → n ≤ c * width μ p hH → height μ p n ≤ H ∧
        (height μ p n:ℝ) ≤ C * (n / width μ p hH) * H := by
  obtain ⟨B,hB,hb⟩ := height_bounds hμ hp₀ hI
  obtain ⟨K,hK,hk⟩ := scales_of_height_le hμ hp₀ hI 1
  obtain ⟨D,hD,hd⟩ := Growth.width_linear_growth hμ hp₀ hI
  have hK' := zero_lt_one.trans_le hK
  have hB' := zero_lt_one.trans_le hB
  refine ⟨min 1 (2*K*B)⁻¹,D*B,by positivity,min_le_left ..,by positivity,?_⟩
  intro p hp H hH n hn hu
  have hW : 0 < (width μ p hH:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hh := height_pos μ p n
  have hh' : 0 < (height μ p n:ℝ) := Int.cast_pos.mpr hh
  have hb' := (hb p hp n hn).2.2
  have hle : height μ p n ≤ H := by
    by_contra! hgt
    have he := (hk p hp hh hH (by rw [one_mul]; exact_mod_cast hgt.le)).1
    have hi := hu.trans (mul_le_mul_of_nonneg_right (min_le_right ..) hW.le)
    rw [le_inv_mul_iff₀ (by positivity)] at hi
    linarith only [hW,he,hi,mul_le_mul_of_nonneg_left hb' hK'.le]
  refine ⟨hle,?_⟩
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have h := (hd p hp hh hH hle).trans (mul_le_mul_of_nonneg_left hb' (by positivity))
  field_simp at h ⊢
  linarith only [h]

/-- Each of the two prescribed displacements is within a constant
times the stage width of the contact line. -/
theorem stage_displacement :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p, ∀ j : ℕ,
      |(treeLeft μ p j:ℝ) - ρ * treeHeight μ p j| ≤ C * 2^(j+1) ∧
      |((treeLeft μ p j:ℝ) + 2^j) - ρ * treeHeight μ p j| ≤ C * 2^(j+1) := by
  obtain ⟨B,hB,hb⟩ := height_bounds hμ hp₀ hI
  obtain ⟨D,_,_,hD,_,_,hd⟩ := Tube.contact_estimates hμ hp₀ hI
  have hB' := zero_lt_one.trans_le hB
  refine ⟨(1+D)*B,by positivity,?_⟩
  intro p hp ρ hρ j
  have hp' := hp₀.trans_le hp.1
  have hh := treeHeight_pos μ p j
  have hw : (width μ p hh:ℝ) ≤ B * 2^(j+1) :=
    (hb p hp _ (one_le_pow₀ (by norm_num))).2.2
  have he : |(firstMin μ p hh:ℝ) - ρ * treeHeight μ p j| ≤ D * width μ p hh := by
    rw [mul_comm ρ]
    exact ((hd p hp hh le_rfl).2.2 ρ hρ).1
  have hy (y : ℕ) (hm : y ∈ costBand μ p hh (treeCost μ p j)) :
      |(y:ℝ) - ρ * treeHeight μ p j| ≤ (1+D)*B * 2^(j+1) := by
    have hf := firstMin_mem hμ hp' (hm := hh) le_rfl
    have h₁ : (y:ℝ) ≤ firstMin μ p hh + (width μ p hh:ℝ) := by
      exact_mod_cast (costBand_diameter hμ hp' le_rfl hm hf).le
    have h₂ : (firstMin μ p hh:ℝ) ≤ y + (width μ p hh:ℝ) := by
      exact_mod_cast (costBand_diameter hμ hp' le_rfl hf hm).le
    have hi := mul_le_mul_of_nonneg_left hw hD.le
    rw [abs_le] at he ⊢
    constructor <;> linarith only [he.1,he.2,h₁,h₂,hw,hi]
  obtain ⟨hl,hr⟩ := tree_mem_costBand hμ hp' j
  exact ⟨hy _ hl,by simpa only [Nat.cast_add,Nat.cast_pow,Nat.cast_ofNat] using hy _ hr⟩

end LPP.Slab

