module

public import LPP.Density.PerturbWeightsBasic

/-! # The two marked factors after the height perturbation, p. 62 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density.Retained
open Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*} [Fintype ι]
  {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
  {len : (ι → ℝ) → ι → ι → ℝ} {z u v i j : ι} {anchor y : ι → ℝ}
  {τ c₀ U a : ℝ} {E : Set ℝ}
  (h : Retained A M R len z anchor y) (hs : PerturbScale τ c₀ U R)
  (hμ : ConditionB μ) (ha : a ∈ Ioc (0:ℝ) (1/4))
  (hF : cdf μ a = Real.exp (-(R:ℝ)))

include h hs hμ ha hF

/-- Each of the two tails at the new weight dominates the marked factor.
Only the identity of the selected maximizing parent is needed. -/
theorem marked_tails (e : A u v) (hu : u ∈ M)
    (hl : len y u v = parentLen τ ((R:ℝ)^(-5:ℝ)) E (y u-y v))
    (he : anchor u - anchor v = a)
    (hw : y u-y v ∈ Ioo (0:ℝ) (1 + c₀*(R:ℝ)^(-9:ℝ)/8)) :
    let θ := c₀*(R:ℝ)^(-9:ℝ)
    let y' := y + perturb A M R len z anchor θ y
    let d := markedConstant μ τ * (cdf μ (y u-y v) - cdf μ (y u-y v-θ/8))
    y' u-y' v ∈ Ioo (0:ℝ) 1 ∧ d ≤ cdf μ (y' u-y' v) ∧ d ≤ 1 - cdf μ (y' u-y' v) :=
  marked_compare hμ hs.τ_pos hs.θ_mem hs.θR ha hF rfl hw (h.marked_change hs e hu hl he hw)

/-- Pointwise marked-density estimate for the actual perturbation.
The selected parents may coincide and the two marks may be in either
height order after the update. -/
theorem marked_pair (e : A u v) (hu : u ∈ M)
    (hl : len y u v = parentLen τ ((R:ℝ)^(-5:ℝ)) E (y u-y v))
    (he : anchor u - anchor v = a)
    (hw : y u-y v ∈ Ioo (0:ℝ) (1 + c₀*(R:ℝ)^(-9:ℝ)/8))
    (e' : A i j) (hi : i ∈ M)
    (hl' : len y i j = parentLen τ ((R:ℝ)^(-5:ℝ)) E (y i-y j))
    (he' : anchor i - anchor j = a)
    (hw' : y i-y j ∈ Ioo (0:ℝ) (1 + c₀*(R:ℝ)^(-9:ℝ)/8)) :
    let θ := c₀*(R:ℝ)^(-9:ℝ)
    let y' := y + perturb A M R len z anchor θ y
    markedConstant μ τ ^ 2 * (cdf μ (y u-y v) - cdf μ (y u-y v-θ/8)) *
      (cdf μ (y i-y j) - cdf μ (y i-y j-θ/8)) ≤ KF μ (y' u-y' v) (y' i-y' j) :=
  marked_KF hμ hs.τ_pos hs.θ_mem hs.θR ha hF rfl
    hw (h.marked_change hs e hu hl he hw) hw' (h.marked_change hs e' hi hl' he' hw')

/-- When an original marked weight is outside the support, the old
density vanishes. This form needs no support hypothesis. -/
theorem marked_pair_all (e : A u v) (hu : u ∈ M)
    (hl : len y u v = parentLen τ ((R:ℝ)^(-5:ℝ)) E (y u-y v))
    (he : anchor u - anchor v = a)
    (e' : A i j) (hi : i ∈ M)
    (hl' : len y i j = parentLen τ ((R:ℝ)^(-5:ℝ)) E (y i-y j))
    (he' : anchor i - anchor j = a) :
    let θ := c₀*(R:ℝ)^(-9:ℝ)
    let y' := y + perturb A M R len z anchor θ y
    markedConstant μ τ ^ 2 * (cdf μ (y u-y v) - cdf μ (y u-y v-θ/8)) *
      (cdf μ (y i-y j) - cdf μ (y i-y j-θ/8)) ≤ KF μ (y' u-y' v) (y' i-y' j) := by
  have hb : 0 < c₀*(R:ℝ)^(-9:ℝ)/8 := div_pos hs.θ_mem.1 (by norm_num)
  have hz {w : ℝ} (hw : w ∉ Ioo (0:ℝ) (1 + c₀*(R:ℝ)^(-9:ℝ)/8)) :
      cdf μ w - cdf μ (w - c₀*(R:ℝ)^(-9:ℝ)/8) = 0 :=
    le_antisymm (not_lt.mp fun hp => hw ((marked_diff_pos_iff hμ hb).mp hp))
      (marked_diff_mem μ w hb.le).1
  dsimp only
  by_cases hw : y u-y v ∈ Ioo (0:ℝ) (1 + c₀*(R:ℝ)^(-9:ℝ)/8)
  · by_cases hw' : y i-y j ∈ Ioo (0:ℝ) (1 + c₀*(R:ℝ)^(-9:ℝ)/8)
    · exact h.marked_pair hs hμ ha hF e hu hl he hw e' hi hl' he' hw'
    · rw [hz hw', mul_zero]
      exact KF_nonneg ..
  · rw [hz hw, mul_zero, zero_mul]
    exact KF_nonneg ..

end LPP.Density.Retained
