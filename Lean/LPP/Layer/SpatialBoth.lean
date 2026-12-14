module

public import LPP.Layer.SpatialPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Joining input and output comparisons in a communicating window -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ω : Site → ℝ}
  {p θ α B R c₀ M X : ℝ} {s T : ℤ} {hT : 0 < T}

theorem Spatial.mono (h : Spatial μ p hT s c₀ R θ M ω)
    (hA : 0 ≤ costScale μ p hT) (hM : M ≤ X) : Spatial μ p hT s c₀ R θ X ω :=
  fun a b a' b' ha hb ha' hb' ht hu hg hi hj =>
    (h a b a' b' ha hb ha' hb' ht hu hg hi hj).trans
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hM hA) (by positivity))

private theorem input_and_output_sum {u v W A E : ℝ} (hθ : 0 < θ)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hW : 0 < W) (hA : 0 < A) (hM : 0 ≤ M) (hE : 0 ≤ E) :
    (M+E)*A*(u/W)^θ + M*A*(v/W)^θ ≤ (2*M+E)*A*((u+v)/W)^θ := by
  have h₁ := Real.rpow_le_rpow (div_nonneg hu hW.le)
    (div_le_div_of_nonneg_right (le_add_of_nonneg_right hv) hW.le) hθ.le
  have h₂ := Real.rpow_le_rpow (div_nonneg hv hW.le)
    (div_le_div_of_nonneg_right (le_add_of_nonneg_left hu) hW.le) hθ.le
  exact (add_le_add (mul_le_mul_of_nonneg_left h₁ (by positivity : 0 ≤ (M+E)*A))
    (mul_le_mul_of_nonneg_left h₂ (by positivity : 0 ≤ M*A))).trans_eq (by ring)

/-- An intermediate pair a' → b joins two spatial comparisons. Distinct
input sites have lattice displacement at least one, allowing the record
bound to pay for the extra endpoint weight. -/
theorem spatial_of_pairs (hμ : ConditionB μ) (hp : (∫ t,t ∂μ) < p)
    (hrec : IsRecord μ p hT α B) (hB : 1 ≤ B) (hθ : θ ∈ Ioc (0:ℝ) α)
    (hM : 0 ≤ M) (hω : ∀ u, ω u ∈ Icc (0:ℝ) 1)
    (hcom : ∀ i j : Site, inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T i →
      inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T j →
      (T:ℝ)/R ≤ (layer j:ℝ)-layer i → i ≤ j)
    (ho : OutputPair ω (Shape.slope μ p) (price μ p)
      (fraction (ρ μ p)) c₀ (width μ p hT) R s T (M*costScale μ p hT) θ)
    (hi : OutputPair (halfTurn 0 ω) (Shape.slope μ p) (price μ p)
      (fraction (ρ μ p)) (-c₀) (width μ p hT) R (-(s+T)) T (M*costScale μ p hT) θ) :
    Spatial μ p hT s c₀ R θ (2*M+B/weightSpread μ) ω := by
  intro a b a' b' ha hb ha' hb' ht hu hg h₁ h₂
  have h₃ := hcom a' b ha' hb (by rwa [← ht])
  have hW : (0:ℝ) < width μ p hT := by
    exact_mod_cast (show 0 < width μ p hT from widthAt_pos hμ hp le_rfl)
  have hA := costScale_pos hμ hp hT
  have hE := div_nonneg (zero_le_one.trans hB) (weightSpread_pos hμ).le
  have hf : |K ω (Shape.slope μ p) (price μ p) h₁ -
      K ω (Shape.slope μ p) (price μ p) h₃| ≤
      (M+B/weightSpread μ)*costScale μ p hT *
        (|(a.1:ℝ)-a'.1|/width μ p hT)^θ := by
    by_cases he : a.1 = a'.1
    · obtain rfl := same_layer_eq ht he
      rw [sub_self,abs_zero]
      positivity
    have h₄ : (1:ℝ) ≤ |(a.1:ℝ)-a'.1| := by
      exact_mod_cast (show 1 ≤ |a.1-a'.1| from abs_pos.mpr (sub_ne_zero.mpr he))
    rw [add_mul,add_mul]
    exact (hi.common_output hω ha ha' hb hg ht h₁ h₃).trans
      (add_le_add le_rfl (spatial_unit hμ hp hrec hB hθ h₄))
  have hh := ho.common_input ha' hb hb' (by rwa [← hu,← ht]) hu h₃ h₂
  exact ((abs_sub_le _ _ _).trans (add_le_add hf hh)).trans
    (input_and_output_sum hθ.1 (abs_nonneg _) (abs_nonneg _) hW hA hM hE)

end LPP.Layer
