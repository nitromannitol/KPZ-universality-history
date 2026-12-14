module

public import LPP.Density.PerturbEdges
public import LPP.Density.PerturbScale

/-! # Uniform weighted volume comparison on finite height graphs, p. 61 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density

variable {ι : Type*} [Fintype ι] {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
    {len : (ι → ℝ) → ι → ι → ℝ} {τ c₀ U : ℝ}

theorem PerturbScale.density_bound (hs : PerturbScale τ c₀ U R) (hτ : 0 < τ)
    (hn : ∀ y, ∀ ⦃u v⦄, A u v → 0 ≤ len y u v)
    (hl : ∀ x y, ∀ ⦃u v⦄, A u v →
      |len x u v - len y u v| ≤ 2*(τ⁻¹ + ((R:ℝ)^(-5:ℝ))⁻¹)*dist x y)
    (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos) (c : ℤ × ℤ)
    (hM : ∀ x ∈ M, |(pos x).1-c.1| ≤ 1 ∧ |(pos x).2-c.2| ≤ 1)
    (hadj : ∀ ⦃x z⦄, A x z → |(pos x).1-(pos z).1| ≤ 2 ∧ |(pos x).2-(pos z).2| ≤ 2)
    (z : ι) (anchor : ι → ℝ)
    {f q : (ι → ℝ) → ℝ≥0∞} (hq : Measurable q) (bad : Set (ι → ℝ)) (C : ℝ≥0∞)
    (he : ∀ y, y ∉ bad → f y ≤ C*q (y + perturb A M R len z anchor (c₀*(R:ℝ)^(-9:ℝ)) y)) :
    (∫⁻ y, f y) ≤ C * ENNReal.ofReal (Real.exp (2*U)) * (∫⁻ y, q y) +
      ∫⁻ y, bad.indicator f y := by

  classical
  let frozen (i : ι) := ¬ InCutoffBall A M R i
  have hK : 0 ≤ 2*(τ⁻¹ + ((R:ℝ)^(-5:ℝ))⁻¹) := by positivity
  have hcard : Fintype.card {i // ¬ frozen i} ≤ (4*R+3)^2 :=
    card_le_of_subset_cutoffBall pos hinj c hM hadj (fun _ hi => not_not.mp hi)
  have hcard' : (Fintype.card {i // ¬ frozen i}:ℝ) ≤ (4*(R:ℝ)+3)^2 := by
    exact_mod_cast hcard
  have hg := perturb_lipschitz hn hK hl hs.θ_mem.1.le M R z anchor
  refine shift_density_bound frozen hg (fun y _ hv => perturb_eq_zero hv y) hs.lip ?_ hq bad C he
  exact (mul_le_mul_of_nonneg_right hcard' (NNReal.coe_nonneg _)).trans hs.volume

end LPP.Density
