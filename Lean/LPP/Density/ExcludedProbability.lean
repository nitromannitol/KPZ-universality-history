module

public import LPP.Density.ExcludedBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Uniform probability of the two excluded events, p. 61

Condition on a fixed vector of boosts. A simple light path forces
constraints at the later endpoints of a deterministic selection of edges.
The earlier endpoint of a selected edge is on the same or a lower layer,
so the one-dimensional window estimate applies to each fresh increment.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Density

theorem excluded_error_le (R : ℕ) :
    (4*((R:ℝ)+1)+3)^2 * Real.exp (-(R:ℝ)) + 2*(1/2:ℝ)^R ≤
      258 * Real.exp (-(1/2:ℝ)*R) := by
  have h₁ : 4*((R:ℝ)+1)+3 ≤ 16 * Real.exp ((R:ℝ)/4) := by
    linarith only [Real.add_one_le_exp ((R:ℝ)/4)]
  have h₂ : (4*((R:ℝ)+1)+3)^2 * Real.exp (-(R:ℝ)) ≤
      256 * Real.exp (-(1/2:ℝ)*R) := by
    refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) h₁ 2)
      (Real.exp_pos _).le).trans_eq ?_
    rw [mul_pow,sq (Real.exp _),mul_assoc,← Real.exp_add,← Real.exp_add,
      show (R:ℝ)/4 + R/4 + -R = -(1/2:ℝ)*R by ring]
    norm_num
  have h₃ : 1/2 ≤ Real.exp (-(1/2:ℝ)) := by
    linarith only [Real.add_one_le_exp (-(1/2:ℝ))]
  have h₄ := pow_le_pow_left₀ (by norm_num) h₃ R
  rw [← Real.exp_nat_mul,mul_comm (R:ℝ)] at h₄
  linarith only [h₂,h₄]

variable {ι : Type*} [Fintype ι] {A : ι → ι → Prop} {M : Set ι}
  {μ : Measure ℝ} [IsProbabilityMeasure μ] {R D : ℕ} {τ a : ℝ}
  {len : (ι → ℝ) → ι → ι → ℝ}
  (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
  (hm : ∀ i, Measurable (base i))
  (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z)
  (boost : ι → ℝ)

theorem lightPaths_le (ha : ∀ ⦃i j⦄, A i j → A j i)
    (hs : ∀ y, ∀ ⦃i j⦄, A i j → len y i j = len y j i)
    (hcard : Nat.card M ≤ 2) (hD : ∀ i, Nat.card {j // A i j} ≤ D) (hd : 0 < D)
    (hτ : 0 < τ) (hR : 0 < R)
    (hsmall : ∀ z : ℝ, μ {x | z+x ∈ shortWindow μ τ R} < ENNReal.ofReal ((1/(2*(D:ℝ)))^2))
    (hshort : ∀ ⦃i j⦄, A i j → t j ≤ t i → ∀ y, len y i j < 1 →
      horizontalLen τ (y i - y j) < 1 ∨
      parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y i - y j) < 1) :
    (Measure.pi (fun _ : ι => μ)).real
      {w | ¬NoLightPath A M R (len (boostedHeight t base hm ht boost w))} ≤ 2*(1/2:ℝ)^R := by
  obtain ⟨index,hi,hord⟩ := fresh_index_exists t
  refine measureReal_bad_paths_le (L := fun w => len (boostedHeight t base hm ht boost w))
    index hi ha (fun _ => hs _) hcard hD hd ?_ R
  intro S nbr h
  refine fresh_short_edges_le t base hm ht boost index hi hord S nbr
    (fun i h' => (h i h').2) hτ hR (sq_nonneg _) hsmall len ?_
  intro i h'
  obtain ⟨he,hle⟩ := h i h'
  exact hshort he (le_of_not_gt fun hlt => hle.not_ge (hord _ _ hlt).le)

theorem badHeights_le (hboost : ∀ i ∉ M, boost i = 0)
    (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos) (z : ℤ × ℤ)
    (hM : ∀ i ∈ M, |(pos i).1-z.1| ≤ 1 ∧ |(pos i).2-z.2| ≤ 1)
    (he : ∀ ⦃i j⦄, A i j → |(pos i).1-(pos j).1| ≤ 2 ∧ |(pos i).2-(pos j).2| ≤ 2)
    (ha : ∀ ⦃i j⦄, A i j → A j i)
    (hs : ∀ y, ∀ ⦃i j⦄, A i j → len y i j = len y j i)
    (hcard : Nat.card M ≤ 2) (hD : ∀ i, Nat.card {j // A i j} ≤ D) (hd : 0 < D)
    (hτ : 0 < τ) (hR : 0 < R) (hF : cdf μ a = Real.exp (-(R:ℝ)))
    (hsmall : ∀ u : ℝ, μ {x | u+x ∈ shortWindow μ τ R} < ENNReal.ofReal ((1/(2*(D:ℝ)))^2))
    (hshort : ∀ ⦃i j⦄, A i j → t j ≤ t i → ∀ y, len y i j < 1 →
      horizontalLen τ (y i - y j) < 1 ∨
      parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y i - y j) < 1) :
    (Measure.pi (fun _ : ι => μ)).real
      (boostedHeight t base hm ht boost ⁻¹' badHeights A M R len base a) ≤
      (4*((R:ℝ)+1)+3)^2 * Real.exp (-(R:ℝ)) + 2*(1/2:ℝ)^R := by
  rw [badHeights,preimage_union,union_comm]
  exact (measureReal_union_le _ _).trans (add_le_add
    (lowIncrements_le t base hm ht boost hboost pos hinj z hM he hF)
    (lightPaths_le t base hm ht boost ha hs hcard hD hd hτ hR hsmall hshort))

end LPP.Density
