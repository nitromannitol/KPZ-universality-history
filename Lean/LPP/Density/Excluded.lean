module

public import LPP.Density.ExcludedProbability
public import LPP.Density.HeightBoosted
import Mathlib.Data.Set.Card
import Mathlib.Tactic.Ring

/-!
# Boosted density of the excluded events, p. 61

The conditional probability estimate is uniform over both boosts. The
square of admissible additions has area B², which yields the same factor
in the unnormalized density comparison.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {B τ a : ℝ}
  {ι : Type*} [Fintype ι] [DecidableEq ι] {i j : ι}
  (hμ : ConditionB μ) (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
  (hm : ∀ i, Measurable (base i))
  (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z)

theorem liftSquare_univ (hB : 0 ≤ B) : liftSquare B univ = ENNReal.ofReal (B^2) := by
  rw [liftSquare,← univ_prod_univ,Measure.prod_prod,Measure.restrict_apply_univ,
    Real.volume_Ioc,sub_zero,sq,ENNReal.ofReal_mul hB]

include hμ hm ht

theorem boostedDensity_le_of_probability (hij : i ≠ j) (hB : 0 ≤ B)
    {E : Set (ι → ℝ)} (hE : MeasurableSet E) {q : ℝ}
    (hp : ∀ z : ℝ × ℝ, (Measure.pi (fun _ : ι => μ)).real
      (boostedHeight t base hm ht (additions i j z) ⁻¹' E) ≤ q) :
    (∫⁻ y in E, ENNReal.ofReal (boostedDensity μ i j B (fun k => y k - base k y))) ≤
      ENNReal.ofReal (B^2*q) := by
  rw [← boostedHeight_integral hμ t base hm ht hij hB hE]
  refine le_trans (lintegral_mono (g := fun _ => ENNReal.ofReal q) ?_) ?_
  · intro z
    exact (ofReal_measureReal (measure_ne_top _ _)).symm.le.trans
      (ENNReal.ofReal_le_ofReal (hp z))
  · rw [lintegral_const,liftSquare_univ hB,ENNReal.ofReal_mul (sq_nonneg _),mul_comm]

variable {A : ι → ι → Prop} {R D : ℕ} {len : (ι → ℝ) → ι → ι → ℝ}

/-- The full mass of the two excluded events under the boosted density.
This also bounds their intersection with any ancestor event. -/
theorem boostedDensity_badHeights_le (hij : i ≠ j) (hB : 0 ≤ B)
    (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos) (z : ℤ × ℤ)
    (hM : ∀ k ∈ ({i,j} : Set ι), |(pos k).1-z.1| ≤ 1 ∧ |(pos k).2-z.2| ≤ 1)
    (he : ∀ ⦃k l⦄, A k l → |(pos k).1-(pos l).1| ≤ 2 ∧ |(pos k).2-(pos l).2| ≤ 2)
    (ha : ∀ ⦃k l⦄, A k l → A l k)
    (hl : ∀ ⦃k l⦄, A k l → Measurable (fun y => len y k l))
    (hs : ∀ y, ∀ ⦃k l⦄, A k l → len y k l = len y l k)
    (hD : ∀ k, Nat.card {l // A k l} ≤ D) (hd : 0 < D)
    (hτ : 0 < τ) (hR : 0 < R) (hF : cdf μ a = Real.exp (-(R:ℝ)))
    (hsmall : ∀ u : ℝ, μ {x | u+x ∈ shortWindow μ τ R} < ENNReal.ofReal ((1/(2*(D:ℝ)))^2))
    (hshort : ∀ ⦃k l⦄, A k l → t l ≤ t k → ∀ y, len y k l < 1 →
      horizontalLen τ (y k - y l) < 1 ∨
      parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y k - y l) < 1) :
    (∫⁻ y in badHeights A {i,j} R len base a,
      ENNReal.ofReal (boostedDensity μ i j B (fun k => y k - base k y))) ≤
      ENNReal.ofReal (258 * B^2 * Real.exp (-(1/2:ℝ)*R)) := by
  rw [show 258 * B^2 * Real.exp (-(1/2:ℝ)*R) =
    B^2 * (258 * Real.exp (-(1/2:ℝ)*R)) by ring]
  refine boostedDensity_le_of_probability hμ t base hm ht hij hB
    (measurableSet_badHeights _ _ _ hm hl) ?_
  intro b
  have hb : ∀ k ∉ ({i,j} : Set ι), additions i j b k = 0 := by
    intro k hk
    simp only [mem_insert_iff,mem_singleton_iff,not_or] at hk
    simp only [additions,ite_eq_right hk.1,ite_eq_right hk.2]
  have hcard : Nat.card ({i,j} : Set ι) ≤ 2 := by
    rw [Nat.card_coe_set_eq,Set.ncard_pair hij]
  exact (badHeights_le t base hm ht _ hb pos hinj z hM he ha hs hcard hD hd
    hτ hR hF hsmall hshort).trans (excluded_error_le R)

end LPP.Density
