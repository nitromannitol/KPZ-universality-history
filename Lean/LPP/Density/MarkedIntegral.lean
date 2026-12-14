module

public import LPP.Density.Marked
public import LPP.Profile.GreenArea

/-! # The two marked factors in the height densities, pp. 60 and 62 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density
open Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {τ θ R B a u u' v v' : ℝ}

theorem integral_marked_pair (hμ : ConditionB μ) (u v : ℝ) (hB : 0 ≤ B) :
    (∫ z, f₀ μ (u-z.1) * f₀ μ (v-z.2) ∂liftSquare B) =
      (cdf μ u - cdf μ (u-B)) * (cdf μ v - cdf μ (v-B)) := by
  rw [liftSquare, integral_prod_mul (fun x => f₀ μ (u-x)) (fun y => f₀ μ (v-y)),
    ← integral_Icc_f₀_shift hμ u hB, ← integral_Icc_f₀_shift hμ v hB,
    integral_Icc_eq_integral_Ioc, integral_Icc_eq_integral_Ioc]

/-- The cdf kernel already vanishes outside the open unit square. -/
theorem KF_zero_outside (hμ : ConditionB μ)
    (h : (u,v) ∉ Ioo (0:ℝ) 1 ×ˢ Ioo (0:ℝ) 1) : KF μ u v = 0 := by
  by_cases hl : min u v ≤ 0
  · have he := le_antisymm ((monotone_cdf μ hl).trans hμ.cdf_zero.le) (cdf_nonneg ..)
    rw [KF, he, zero_mul]
  have hu : 1 ≤ max u v := by
    by_contra! hh
    exact h ⟨⟨(lt_min_iff.mp (not_le.mp hl)).1,(max_lt_iff.mp hh).1⟩,
      ⟨(lt_min_iff.mp (not_le.mp hl)).2,(max_lt_iff.mp hh).2⟩⟩
  have he := le_antisymm (cdf_le_one μ (max u v)) (hμ.cdf_one.ge.trans (monotone_cdf μ hu))
  rw [KF, he, sub_self, mul_zero]

theorem KF_indicator (hμ : ConditionB μ) (u v : ℝ) :
    (Ioo (0:ℝ) 1 ×ˢ Ioo (0:ℝ) 1).indicator (fun z => KF μ z.1 z.2) (u,v) = KF μ u v := by
  by_cases h : (u,v) ∈ Ioo (0:ℝ) 1 ×ˢ Ioo (0:ℝ) 1
  · exact indicator_of_mem h _
  · exact (indicator_of_notMem h _).trans (KF_zero_outside hμ h).symm

theorem marked_KF_integral (hμ : ConditionB μ) (hτ : 0 < τ)
    (hθ : θ ∈ Ioc (0:ℝ) (1/8)) (hR : θ*R ≤ 1)
    (ha : a ∈ Ioc (0:ℝ) (1/4)) (hF : cdf μ a = Real.exp (-R)) (hB : B = θ/8)
    (hu : u ∈ Ioo (0:ℝ) (1+B))
    (hu' : u' ∈ Icc (τ/2) (1-τ/2) ∨ u' = (1-θ)*u + θ*a)
    (hv : v ∈ Ioo (0:ℝ) (1+B))
    (hv' : v' ∈ Icc (τ/2) (1-τ/2) ∨ v' = (1-θ)*v + θ*a) :
    markedConstant μ τ ^ 2 * (∫ z, f₀ μ (u-z.1) * f₀ μ (v-z.2) ∂liftSquare B) ≤
      KF μ u' v' := by
  have hb : 0 ≤ B := hB.symm ▸ div_nonneg hθ.1.le (by norm_num)
  rw [integral_marked_pair hμ u v hb, ← mul_assoc]
  exact marked_KF hμ hτ hθ hR ha hF hB hu hu' hv hv'

end LPP.Density
