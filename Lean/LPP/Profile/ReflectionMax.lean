module

public import LPP.Profile.ReflectionBasic

/-!
# Exact preservation of the maximal constant by reflection, p. 62

The horizontal and vertical maxima trade places. On the antidiagonal
the direction vector changes sign, which preserves a two-sided maximum.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Profile
open Stationary Directional Shape

theorem centered_transpose (p q : ℝ) (x y : Site) (σ : State) :
    centered q p x y (transposeState σ) = centered p q x.swap y.swap σ := by
  simp only [centered, increment, height, transposeState, Prod.fst_sub, Prod.snd_sub,
    Prod.fst_swap, Prod.snd_swap]
  rw [add_comm]

theorem centeredMax_transpose (p q : ℝ) (x u : Site) (k : ℕ) :
    centeredMax q p x u k ∘ transposeState = centeredMax p q x.swap u.swap k := by
  funext σ
  unfold centeredMax
  simp only [Function.comp_apply, centered_transpose]
  rfl

private theorem centeredMax_neg_le (p q : ℝ) (x u : Site) (k : ℕ) (σ : State) :
    centeredMax p q x (-u) k σ ≤ centeredMax p q x u k σ := by
  refine Real.iSup_le (fun i => ?_) (centeredMax_nonneg ..)
  rw [smul_neg, ← neg_smul]
  exact le_centeredMax _ _ _ _ (by rw [abs_neg]; exact abs_le.mpr i.property) _

theorem centeredMax_neg (p q : ℝ) (x u : Site) (k : ℕ) :
    centeredMax p q x (-u) k = centeredMax p q x u k := by
  funext σ
  refine le_antisymm (centeredMax_neg_le ..) ?_
  simpa only [neg_neg] using centeredMax_neg_le p q x (-u) k σ

namespace Realization

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ} (r : Realization μ v)
  (hμ : ConditionB μ)

theorem maximal_reflection (s : Realization μ (1-v)) (hμ : ConditionB μ) :
    MaxBound μ s.p s.ν r.C := by
  intro x u hu t ht k
  rw [r.label_reflection hμ s, price_price hμ r.label_gt,
    ← eLpNorm_comp_measurePreserving (measurable_centeredMax ..).aestronglyMeasurable
      (r.transpose_preserving s), centeredMax_transpose]
  rcases hu with rfl | rfl | rfl
  · exact r.maximal _ (0,1) (Or.inr (Or.inl rfl)) t ht k
  · exact r.maximal _ (1,0) (Or.inl rfl) t ht k
  · rw [show ((1,-1):Site).swap = -((1,-1):Site) by ext <;> simp,
      centeredMax_neg]
    exact r.maximal _ _ (Or.inr (Or.inr rfl)) t ht k

/-- Select a reflected realization and use the given maximal constant. -/
def reflect (r : Realization μ v) (hμ : ConditionB μ) : Realization μ (1-v) :=
  let s := Classical.choice (realization_exists hμ r.reflected_interior)
  { s with C := r.C, constant_pos := r.constant_pos, maximal := r.maximal_reflection s hμ }

theorem reflect_C : (r.reflect hμ).C = r.C := rfl

theorem reflect_p : (r.reflect hμ).p = price μ r.p :=
  r.label_reflection hμ _

theorem reflect_slope : Shape.slope μ (r.reflect hμ).p = - Shape.slope μ r.p := by
  rw [reflect_p, r.slope_price hμ]

end Realization
end LPP.Profile
