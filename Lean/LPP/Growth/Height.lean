module

public import LPP.Growth.HeightObstruction
public import LPP.Growth.SubaddDyadic
public import LPP.Growth.Dyadic

/-! # Growth in the height, Proposition 5.2, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- Nearly linear growth on a sequence of dyadic squares forces
incompatible limits at the central and neighboring heights. -/
theorem height_contraction (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) : HeightContraction μ p₀ p₁ := by
  by_contra hc
  let d := DyadicFamily.of_not_contraction hc
  obtain ⟨u,hu,ρ,hρ,hl⟩ := d.freeLoss_subseq hμ hp₀
  refine d.impossible hμ hp₀ hI hρ hu.1 ?_
  intro j L hL
  have hp (n) := hp₀.trans_le (d.hp (ρ n)).1
  have hu' : 0 ≤ (L:ℝ)/2^j*u := mul_nonneg (by positivity) hu.1
  exact score_limit hu' (fun n => d.D_pos hμ hp₀ (ρ n))
    (fun n => (freeScore_spec hμ (hp n) (d.height_pos j hL (ρ n))).2.1)
    (fun n => freeAbsMean_le_loss hμ (hp n) (d.height_pos j hL (ρ n)))
    (hl j hL) (d.tendsto_negative hμ hp₀ hρ hl j hL)

/-- The height power in (5.4), uniform on a compact label interval. -/
theorem height_power (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C η : ℝ, 0 < C ∧ η ∈ Ioo (0:ℝ) 1 ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {m N : ℤ} (hm : 0 < m) (hN : 0 < N), m ≤ N →
        costScale μ p hN ≤ C * ((N:ℝ) / m) ^ (1 - η) * costScale μ p hm :=
  height_power_of_contraction hμ hp₀ (height_contraction hμ hp₀ hI)

end LPP.Growth
