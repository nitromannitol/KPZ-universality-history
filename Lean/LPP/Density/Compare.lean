module

public import LPP.Density.PerturbVolume
public import LPP.Density.PerturbWeights
import Mathlib.Tactic.Linarith

/-! # Comparing masses of stable height events, pp. 60–62 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Density

variable {ι : Type*} [Fintype ι] {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
    {len : (ι → ℝ) → ι → ι → ℝ} {τ c₀ U : ℝ}

/-- Only the portion of the event with positive density outside the
exceptional set needs to be stable under the deformation. -/
theorem PerturbScale.compare_mass (hs : PerturbScale τ c₀ U R)
    (hn : ∀ y, ∀ ⦃u v⦄, A u v → 0 ≤ len y u v)
    (hl : ∀ x y, ∀ ⦃u v⦄, A u v →
      |len x u v - len y u v| ≤ 2*(τ⁻¹ + ((R:ℝ)^(-5:ℝ))⁻¹)*dist x y)
    (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos) (c : ℤ × ℤ)
    (hM : ∀ x ∈ M, |(pos x).1-c.1| ≤ 1 ∧ |(pos x).2-c.2| ≤ 1)
    (hadj : ∀ ⦃x z⦄, A x z → |(pos x).1-(pos z).1| ≤ 2 ∧ |(pos x).2-(pos z).2| ≤ 2)
    (z : ι) (anchor : ι → ℝ)
    {f q : (ι → ℝ) → ℝ} (hq : Measurable q) {bad E : Set (ι → ℝ)}
    (hbad : MeasurableSet bad) (hE : MeasurableSet E) {C : ℝ} (hC : 0 ≤ C)
    (he : ∀ y ∈ E, y ∉ bad → 0 < f y →
      let y' := y + perturb A M R len z anchor (c₀*(R:ℝ)^(-9:ℝ)) y
      y' ∈ E ∧ f y ≤ C*q y') :
    (∫⁻ y in E, ENNReal.ofReal (f y)) ≤
      ENNReal.ofReal C * ENNReal.ofReal (Real.exp (2*U)) * (∫⁻ y in E, ENNReal.ofReal (q y)) +
      ∫⁻ y in bad, ENNReal.ofReal (f y) := by
  classical
  let F y := ENNReal.ofReal (f y)
  let Q y := ENNReal.ofReal (q y)
  have h : ∀ y, y ∉ bad → E.indicator F y ≤
      ENNReal.ofReal C * E.indicator Q (y + perturb A M R len z anchor (c₀*(R:ℝ)^(-9:ℝ)) y) := by
    intro y hy
    by_cases hye : y ∈ E
    · rw [indicator_of_mem hye]
      by_cases hp : 0 < f y
      · obtain ⟨h₁,h₂⟩ := he y hye hy hp
        rw [indicator_of_mem h₁]
        exact (ENNReal.ofReal_le_ofReal h₂).trans_eq (ENNReal.ofReal_mul hC)
      · simp [F, ENNReal.ofReal_of_nonpos (le_of_not_gt hp)]
    · simp [hye]
  have h' := hs.density_bound hs.τ_pos hn hl pos hinj c hM hadj z anchor
    (hq.ennreal_ofReal.indicator hE) bad (ENNReal.ofReal C) h
  rw [lintegral_indicator hE,lintegral_indicator hE,lintegral_indicator hbad] at h'
  exact h'.trans (add_le_add le_rfl (lintegral_mono (indicator_le_self E F)))

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] [DecidableEq ι] {i j : ι}

/-- At the two marked vertices the same previous height is subtracted.
Positivity then bounds the initial height difference. -/
theorem marked_gap (hμ : ConditionB μ) (hs : PerturbScale τ c₀ U R)
    {y : ι → ℝ} {b : ι → ℝ} (hb : b i = b j)
    (hp : 0 < boostedDensity μ i j (c₀*(R:ℝ)^(-9:ℝ)/8) (fun k => y k - b k)) :
    |y i - y j| ≤ 2 := by
  let B := c₀*(R:ℝ)^(-9:ℝ)/8
  have hB : 0 < B := div_pos hs.θ_mem.1 (by norm_num)
  have h₁ : B ≤ 1 := by unfold B; linarith only [hs.θ_mem.2]
  have h (k : ι) (hk : k = i ∨ k = j) : y k - b k ∈ Ioo (0:ℝ) (1+B) := by
    apply (marked_diff_pos_iff hμ hB).mp
    rcases (marked_diff_mem μ (y k - b k) hB.le).1.eq_or_lt with he | he
    · exfalso
      change 0 < boostedDensity μ i j B (fun l => y l - b l) at hp
      rcases hk with rfl | rfl <;> simp [boostedDensity, ← he] at hp
    · exact he
  obtain ⟨hi,hi'⟩ := h i (Or.inl rfl)
  obtain ⟨hj,hj'⟩ := h j (Or.inr rfl)
  rw [abs_le]
  constructor <;> linarith

end LPP.Density
