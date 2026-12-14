module

public import LPP.Priced.Upper
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The density assertions of Lemma 7.2, pp. 91–93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail Shape Directional Contact Layer Slab
open scoped Classical



variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ} {k : ℕ}

/-- A single choice of density, including the zero law on the real line.
The upper bound has no size requirement beyond the length of the counted
interval. The lower bound holds a.e. on each fixed compact interval. -/
theorem density_bounds (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hk : BlockDensity.Regular μ k) :
    ∃ C P : ℝ, 1 ≤ C ∧ 1 ≤ P ∧ ∀ R : ℝ, 2 ≤ R → ∀ D : ℝ, 2 ≤ D →
    ∃ (c : ℝ) (T₀ : ℤ), 0 < c ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices},
      X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
      (T:ℝ)/R ≤ (t:ℝ)-s → (k:ℤ) ≤ t-s →
      let ν := X.law μ s t (Shape.slope μ p) (price μ p) (costScale μ p hT)
      let f := density ν (C*R^P)
      Measurable f ∧ (∀ x, f x ≤ ENNReal.ofReal (C*R^P)) ∧ ν = volume.withDensity f ∧
      (T₀ ≤ T → ∀ᵐ x ∂(volume : Measure ℝ).restrict (Icc (-D) D), ENNReal.ofReal c ≤ f x) := by
  obtain ⟨C,P,hC,hP,hu⟩ := upper_density hμ hp₀ hI hα hB hk
  refine ⟨C,P,hC,hP,?_⟩
  intro R hR D hD
  obtain ⟨c,T₀,hc,hT₀,hl⟩ := lower_density hμ hp₀ hI hα hB hR hD
  refine ⟨c,T₀,hc,hT₀,?_⟩
  intro p hp T hT hr s₀ s t c₀ X hw hg hlen ν f
  obtain ⟨hm,hb,he⟩ := density_bounded (hu p hp hT hr R hR hw hg hlen)
  exact ⟨hm,hb,he,fun ht => density_lower_ae measurableSet_Icc he (hl p hp hT ht hr hw hg)⟩

end LPP.Priced
