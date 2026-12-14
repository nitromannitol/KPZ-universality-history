module

public import LPP.Density.PerturbWeightsBasic

/-! # Product of the unmarked factors, p. 62

The old density loses at most a fixed factor on all changed edges
together. The bound depends on the common scale bound U alone.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density

variable {ι : Type*} {R : ℕ} {τ c₀ U : ℝ}

namespace PerturbScale

variable (hs : PerturbScale τ c₀ U R) {S : Finset ι} {f g : ι → ℝ}
include hs

theorem prod_lower (hc : S.card ≤ (4*(R+1)+3)^2) (hn : ∀ i ∈ S, 0 ≤ f i)
    (hb : ∀ i ∈ S,
      Real.exp (-((R:ℝ)^(-3:ℝ) + c₀*(R:ℝ)^(-9:ℝ)*R)) * f i ≤ g i) :
    Real.exp (-U) * (∏ i ∈ S, f i) ≤ ∏ i ∈ S, g i := by
  let D := (R:ℝ)^(-3:ℝ) + c₀*(R:ℝ)^(-9:ℝ)*R
  have hD : 0 ≤ D :=
    add_nonneg (by positivity) (mul_nonneg hs.θ_mem.1.le (Nat.cast_nonneg _))
  have hc' : (S.card:ℝ) ≤ (4*((R:ℝ)+1)+3)^2 := by exact_mod_cast hc
  have htot : (S.card:ℝ)*D ≤ U :=
    (mul_le_mul_of_nonneg_right hc' hD).trans hs.density
  calc
    _ ≤ Real.exp (-D)^S.card * (∏ i ∈ S, f i) := by
      apply mul_le_mul_of_nonneg_right _ (Finset.prod_nonneg hn)
      rw [← Real.exp_nat_mul, Real.exp_le_exp, mul_neg]
      exact neg_le_neg htot
    _ = ∏ i ∈ S, (Real.exp (-D) * f i) := by
      rw [Finset.prod_mul_distrib, Finset.prod_const]
    _ ≤ _ := Finset.prod_le_prod₀ (fun i hi => mul_nonneg (Real.exp_pos _).le (hn i hi)) hb

theorem prod_le (hc : S.card ≤ (4*(R+1)+3)^2) (hn : ∀ i ∈ S, 0 ≤ f i)
    (hb : ∀ i ∈ S,
      Real.exp (-((R:ℝ)^(-3:ℝ) + c₀*(R:ℝ)^(-9:ℝ)*R)) * f i ≤ g i) :
    (∏ i ∈ S, f i) ≤ Real.exp U * (∏ i ∈ S, g i) := by
  have h := mul_le_mul_of_nonneg_left (hs.prod_lower hc hn hb) (Real.exp_pos U).le
  rwa [← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul] at h

/-- It suffices to count the factors that can change, even if there are
arbitrarily many other vertices. -/
theorem prod_le_of_filter (P : ι → Prop) [DecidablePred P]
    (hc : (S.filter P).card ≤ (4*(R+1)+3)^2) (hn : ∀ i ∈ S, 0 ≤ f i)
    (hb : ∀ i ∈ S, P i →
      Real.exp (-((R:ℝ)^(-3:ℝ) + c₀*(R:ℝ)^(-9:ℝ)*R)) * f i ≤ g i)
    (he : ∀ i ∈ S, ¬ P i → f i = g i) :
    (∏ i ∈ S, f i) ≤ Real.exp U * (∏ i ∈ S, g i) := by
  have hp := hs.prod_le hc (fun i hi => hn i (Finset.mem_filter.mp hi).1)
    (fun i hi => hb i (Finset.mem_filter.mp hi).1 (Finset.mem_filter.mp hi).2)
  have hu : (∏ i ∈ S.filter (fun i => ¬ P i), f i) =
      ∏ i ∈ S.filter (fun i => ¬ P i), g i :=
    Finset.prod_congr rfl fun i hi => he i (Finset.mem_filter.mp hi).1 (Finset.mem_filter.mp hi).2
  rw [← S.prod_filter_mul_prod_filter_not P f, ← S.prod_filter_mul_prod_filter_not P g,
    ← mul_assoc, ← hu]
  exact mul_le_mul_of_nonneg_right hp
    (Finset.prod_nonneg fun i hi => hn i (Finset.mem_filter.mp hi).1)

end PerturbScale

namespace Retained

variable [Fintype ι] {A : ι → ι → Prop} {M : Set ι}
  {len : (ι → ℝ) → ι → ι → ℝ} {z : ι} {anchor y : ι → ℝ}
  {μ : Measure ℝ} [IsProbabilityMeasure μ] {a : ℝ}
  (h : Retained A M R len z anchor y) (hs : PerturbScale τ c₀ U R)
  (hμ : ConditionB μ) (ha : 0 < a) (hF : cdf μ a = Real.exp (-(R:ℝ)))

include h hs hμ ha hF

theorem unmarked_prod (S : Finset ι) (p : ι → ι)
    (hc : S.card ≤ (4*(R+1)+3)^2)
    (he : ∀ u ∈ S, A u (p u))
    (hl : ∀ u ∈ S, len y u (p u) =
      parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y u-y (p u)))
    (hanchor : ∀ u ∈ S, anchor u - anchor (p u) = a)
    (hw : ∀ u ∈ S, a ≤ y u-y (p u)) :
    let θ := c₀*(R:ℝ)^(-9:ℝ)
    let y' := y + perturb A M R len z anchor θ y
    (∏ u ∈ S, f₀ μ (y u-y (p u))) ≤ Real.exp U * (∏ u ∈ S, f₀ μ (y' u-y' (p u))) := by
  dsimp only
  exact hs.prod_le hc (fun _ _ => f₀_nonneg hμ _) fun u hu =>
    h.unmarked_f₀ hs hμ ha hF (he u hu) (hl u hu) (hanchor u hu) (hw u hu)

end Retained

end LPP.Density
