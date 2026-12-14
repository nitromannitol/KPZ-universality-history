module

public import LPP.Density.PerturbWeightsMarked
public import LPP.Density.PerturbWeightsProduct
public import LPP.Density.HeightMarked
import Mathlib.Tactic.Ring

/-!
# Density comparison for the full perturbation, p. 62

Only the vertices in the ball of radius R+1 require witnesses for the
parent realizing each weight. All other weights may include fixed
boundary data, since they agree before and after the perturbation.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density
open Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*}
  {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
  {len : (ι → ℝ) → ι → ι → ℝ} {z : ι} {anchor y : ι → ℝ}
  {τ c₀ U a : ℝ} {w w' : ι → ℝ}

theorem PerturbScale.prod_le_of_cutoffBall (hs : PerturbScale τ c₀ U R)
    (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos) (c : ℤ × ℤ)
    (hM : ∀ x ∈ M, |(pos x).1-c.1| ≤ 1 ∧ |(pos x).2-c.2| ≤ 1)
    (hadj : ∀ ⦃x z⦄, A x z → |(pos x).1-(pos z).1| ≤ 2 ∧ |(pos x).2-(pos z).2| ≤ 2)
    (S : Finset ι) {f g : ι → ℝ} (hn : ∀ i ∈ S, 0 ≤ f i)
    (hb : ∀ i ∈ S, InCutoffBall A M (R+1) i →
      Real.exp (-((R:ℝ)^(-3:ℝ) + c₀*(R:ℝ)^(-9:ℝ)*R)) * f i ≤ g i)
    (he : ∀ i ∈ S, ¬ InCutoffBall A M (R+1) i → f i = g i) :
    (∏ i ∈ S, f i) ≤ Real.exp U * (∏ i ∈ S, g i) := by
  classical
  refine hs.prod_le_of_filter (InCutoffBall A M (R+1)) ?_ hn hb he
  rw [← Fintype.card_coe]
  exact card_le_of_subset_cutoffBall pos hinj c hM hadj fun _ hi => (Finset.mem_filter.mp hi).2

variable [Fintype ι] [DecidableEq ι] {i j : ι}

/-- Combine the two marked factors and the product over all other vertices. -/
theorem boostedDensity_le_kernelDensity (hμ : ConditionB μ) (hτ : 0 < τ) {B : ℝ}
    (hp : markedConstant μ τ ^ 2 * (cdf μ (w i) - cdf μ (w i-B)) *
      (cdf μ (w j) - cdf μ (w j-B)) ≤ KF μ (w' i) (w' j))
    (hu : otherFactors μ i j w ≤ Real.exp U * otherFactors μ i j w') :
    boostedDensity μ i j B w ≤
      (Real.exp U / markedConstant μ τ ^ 2) * kernelDensity μ i j w' := by
  rw [div_mul_eq_mul_div, le_div_iff₀ (pow_pos (markedConstant_pos hμ hτ) 2)]
  unfold boostedDensity kernelDensity
  convert mul_le_mul hp hu (otherFactors_nonneg hμ _ _ _) (KF_nonneg ..) using 1 <;> ring

/-- A pointwise comparison with constant independent of R and of the
size of the height graph. The witnesses are common maximizing parents
before and after the perturbation. -/
theorem Retained.boostedDensity_le (h : Retained A M R len z anchor y)
    (hs : PerturbScale τ c₀ U R) (hμ : ConditionB μ)
    (ha : a ∈ Ioc (0:ℝ) (1/4)) (hF : cdf μ a = Real.exp (-(R:ℝ)))
    (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos) (c : ℤ × ℤ)
    (hM : ∀ x ∈ M, |(pos x).1-c.1| ≤ 1 ∧ |(pos x).2-c.2| ≤ 1)
    (hadj : ∀ ⦃x z⦄, A x z → |(pos x).1-(pos z).1| ≤ 2 ∧ |(pos x).2-(pos z).2| ≤ 2)
    (hi : i ∈ M) (hj : j ∈ M)
    (hparent : ∀ k, InCutoffBall A M (R+1) k →
      let y' := y + perturb A M R len z anchor (c₀*(R:ℝ)^(-9:ℝ)) y
      ∃ v, A k v ∧
        len y k v = parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y k-y v) ∧
        anchor k-anchor v = a ∧ w k = y k-y v ∧ w' k = y' k-y' v)
    (hw : ∀ k, InCutoffBall A M (R+1) k → k ≠ i → k ≠ j → a ≤ w k)
    (hfar : ∀ k, ¬ InCutoffBall A M (R+1) k → w k = w' k) :
    boostedDensity μ i j (c₀*(R:ℝ)^(-9:ℝ)/8) w ≤
      (Real.exp U / markedConstant μ τ ^ 2) * kernelDensity μ i j w' := by
  apply boostedDensity_le_kernelDensity hμ hs.τ_pos
  · obtain ⟨u,e,l,d,f,g⟩ := hparent i ⟨.mark hi,Nat.zero_le _⟩
    obtain ⟨v,e',l',d',f',g'⟩ := hparent j ⟨.mark hj,Nat.zero_le _⟩
    rw [f,g,f',g']
    exact h.marked_pair_all hs hμ ha hF e hi l d e' hj l' d'
  · refine hs.prod_le_of_cutoffBall pos hinj c hM hadj ((Finset.univ.erase i).erase j)
      (f := fun k => f₀ μ (w k)) (g := fun k => f₀ μ (w' k))
      (fun _ _ => f₀_nonneg hμ _) ?_ (fun k _ hk => congrArg (f₀ μ) (hfar k hk))
    intro k hk hnear
    obtain ⟨v,e,l,d,f,g⟩ := hparent k hnear
    obtain ⟨hkj,hki,_⟩ := (show k ≠ j ∧ k ≠ i ∧ k ∈ (Finset.univ : Finset ι) by
      simpa only [Finset.mem_erase] using hk)
    have hwk := hw k hnear hki hkj
    rw [f] at hwk
    rw [f,g]
    exact h.unmarked_f₀ hs hμ ha.1 hF e l d hwk

end LPP.Density
