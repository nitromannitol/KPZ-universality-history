module

public import LPP.Growth.Boost
public import LPP.Growth.Reach
public import LPP.Growth.WidthRatioSlope
import Mathlib.Tactic.Ring

/-! # Suppression of high paths in a tube at the shifted label, pp. 69–70 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped Topology

namespace LPP.Growth.FlatSeq
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ σ u M : ℝ}
  {l : ℕ → ℤ} (f : FlatSeq μ p₀ p₁) (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
  (hl : ∀ n, 0 < l n) (hml : ∀ᶠ n in atTop, f.m n ≤ l n ∧ l n ≤ 2*f.m n)
  (hσ : |σ| = 1) (ha : 0 < f.side σ)

include hμ hp₀ hl hml hσ ha

theorem shift_cost_near :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n in atTop,
      costScale μ (f.shift σ n) (hl n) ≤ C * f.A n := by
  obtain ⟨B,hB,hb⟩ := f.shift_cost_bound hμ hp₀ hσ ha
  have hs := slopeFactor_pos
  refine ⟨slopeFactor * 2 * B, by positivity, ?_⟩
  have h₀ : ∀ᶠ n in atTop, costScale μ (f.shift σ n) (f.mpos n) ≤ B * f.A n := by
    simpa only [Nat.cast_zero,neg_zero,m,A] using! hb 0
  filter_upwards [hml,h₀,f.shift_gt_mean hμ hp₀ σ] with n hn hcost hp
  have hm := f.mpos n
  have hm' : 0 < (f.m n:ℝ) := Int.cast_pos.mpr hm
  have hdiv : (l n:ℝ) / f.m n ≤ 2 :=
    (div_le_iff₀ hm').mpr (by exact_mod_cast hn.2)
  have ht := costScale_le_of_le_twice hμ hp hm (hl n) (by omega)
  rw [mul_assoc (slopeFactor * 2)]
  exact ht.trans (mul_le_mul (mul_le_mul_of_nonneg_left hdiv hs.le) hcost
    (costScale_pos hμ hp hm).le (by positivity))

/-- An earlier slab reaches any fixed number of disjoint translates of this
tube at cost at most one eighth of the original threshold. -/
theorem shift_tube (hu : 0 < u) (hM : 0 < M) :
    Tendsto (fun n => iid μ (originTube (l n) (f.ρ n) (M*f.W n) (f.shift σ n)
      (price μ (f.shift σ n)) (u*f.A n/2))) atTop (𝓝 0) := by
  obtain ⟨C,hC,hcost⟩ := f.shift_cost_near hμ hp₀ hl hml hσ ha
  obtain ⟨i,hv,hw⟩ := (f.reach hμ hp₀ hσ ha (show 0 < u/8 by positivity)).exists
  have hW := (f.W_top hμ hp₀).eventually (eventually_ge_atTop 1)
  exact originTube_tendsto hμ hu hC.le (f.hpos (-(i:ℤ))) hl (f.shift_gt_mean hμ hp₀ σ)
    (Eventually.of_forall fun n => (mul_pos hM (f.Wpos hμ hp₀ n)).le)
    (Eventually.of_forall (f.Apos hμ hp₀))
    (Eventually.of_forall fun n => le_of_eq (show u/8 * f.A n = u*f.A n/8 by ring))
    hv (boost_width_of_tendsto (M := M) hW (Eventually.of_forall fun _ => le_rfl) hw)
    hcost f.ρ

end LPP.Growth.FlatSeq
