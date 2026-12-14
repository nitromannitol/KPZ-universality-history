module

public import LPP.Density.PerturbScale
public import LPP.Density.Weight
public import LPP.Density.WeightCompression
import Mathlib.Data.Fintype.Prod
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.Linarith

/-!
# Uniform parameter choices for the density comparison, pp. 60–62

Every neighbor lies in a five-by-five lattice square. This fixes the
one-dimensional small probability before the radius and the lower
quantile are chosen. Neither choice depends on the finite height graph.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace LPP.Density

/-- Injecting the neighbors into the square of displacements also works
when the ambient vertex set is infinite. -/
theorem degree_le_25 {ι : Type*} {A : ι → ι → Prop}
    (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos)
    (he : ∀ ⦃i j⦄, A i j → |(pos i).1-(pos j).1| ≤ 2 ∧ |(pos i).2-(pos j).2| ≤ 2) :
    ∀ k, Nat.card {l // A k l} ≤ 25 := by
  intro k
  let f : {l // A k l} → Fin 5 × Fin 5 := fun l =>
    (⟨((pos k).1 - (pos l).1 + 2).toNat,by
      have h := abs_le.mp (he l.property).1
      omega⟩,
     ⟨((pos k).2 - (pos l).2 + 2).toNat,by
      have h := abs_le.mp (he l.property).2
      omega⟩)
  have hf : Function.Injective f := by
    intro x z h
    have h₁ := congrArg (fun p : Fin 5 × Fin 5 => p.1.val) h
    have h₂ := congrArg (fun p : Fin 5 × Fin 5 => p.2.val) h
    simp only [f] at h₁ h₂
    apply Subtype.ext
    apply hinj
    apply Prod.ext
    · have hx := abs_le.mp (he x.property).1
      have hz := abs_le.mp (he z.property).1
      omega
    · have hx := abs_le.mp (he x.property).2
      have hz := abs_le.mp (he z.property).2
      omega
  exact (Nat.card_le_card_of_injective f hf).trans (by norm_num [Nat.card_eq_fintype_card])

structure Parameters (μ : Measure ℝ) [IsProbabilityMeasure μ] (τ U : ℝ) (R : ℕ) (a : ℝ) :
    Prop where
  scale : PerturbScale τ 1 U R
  small : τ ≤ 1/4
  anchor : a ∈ Ioc (0:ℝ) (1/4)
  cdf_eq : cdf μ a = Real.exp (-(R:ℝ))
  window : ∀ u : ℝ, μ {x | u+x ∈ shortWindow μ τ R} < ENNReal.ofReal ((1/(2*(25:ℝ)))^2)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem exists_parameters (hμ : ConditionB μ) :
    ∃ τ U : ℝ, 0 < τ ∧ ∃ R₀ : ℕ, ∀ R ≥ R₀, ∃ a, Parameters μ τ U R a := by
  obtain ⟨τ,hτ,hw⟩ := exists_small_shortWindow hμ
    (show 0 < (1/(2*(25:ℝ)))^2 by norm_num)
  refine ⟨τ,882,hτ.1,eventually_atTop.mp ?_⟩
  filter_upwards [hw,eventually_exists_anchor hμ,eventually_ge_atTop (9:ℕ)] with R h hq hR
  obtain ⟨a,ha,hF⟩ := hq
  exact ⟨a,perturbScale_of_mesh ⟨zero_lt_one,le_rfl⟩ hR h.1.spacing,
    by linarith only [hτ.2],ha,hF,fun u => (h.2 u).1⟩

end LPP.Density
