module

public import LPP.Growth.BoostBasic
public import LPP.Tube.Deviation
import Mathlib.Tactic.Linarith

/-! # Decomposing a high free score according to the visited vertices, p. 69 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape Tube

/-- A successful free maximizer either stays inside the tube or
witnesses (3.17) at a vertex beyond the chosen radius. -/
theorem free_le_tube_add_deviation {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}
    (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) {m l : ℤ}
    (hl : 0 < l) (hlm : l ≤ 2*m) {w : ℕ} (hw : 0 < w) (ρ : ℝ)
    {A c u z R : ℝ} (hA : 0 < A) (hc : 0 < c) (hu : 0 ≤ u)
    (hR : z * w ≤ c * R) :
    (iid μ).real {ω | u*A < freeScore p (price μ p) hl ω} ≤
      (iid μ).real (originTube l ρ R p (price μ p) (u*A)) +
      (iid μ).real (deviation m ρ 0 w p (price μ p) A c z) := by
  refine le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_))
    (measureReal_union_le _ _)
  filter_upwards [freeScore_attained hμ hp hl] with ω hω
  intro h
  obtain ⟨i,hi⟩ := hω
  have hle : (0 : Site) ≤ ((i:ℤ),l-1) := ⟨Int.natCast_nonneg _, by dsimp; omega⟩
  obtain ⟨a,ha⟩ := exists_optimal_piece ω p (price μ p) hle
  have hs : u*A < a.rowScore ω p (price μ p) := by
    rw [ha]
    exact lt_of_lt_of_eq h hi
  by_cases hpath : ∀ v, a.Visits v → |position ρ v| ≤ R
  · exact Or.inl ⟨(i:ℤ),a,hpath,hs⟩
  · push Not at hpath
    obtain ⟨v,hv,hd⟩ := hpath
    right
    refine ⟨⟨0,((i:ℤ),l-1),a⟩,le_rfl,by dsimp; omega,
      by simp [position],v,hv,?_⟩
    have hz := (lt_div_iff₀ (Nat.cast_pos.mpr hw)).mpr
      (hR.trans_lt (mul_lt_mul_of_pos_left hd hc))
    rw [sub_zero]
    exact hz.trans_le (le_add_of_nonneg_left
      (div_nonneg ((mul_nonneg hu hA.le).trans hs.le) hA.le))

end LPP.Growth
