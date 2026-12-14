module

public import LPP.FixedSlope.Power
public import LPP.FixedSlope.Average
public import LPP.Truncated.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Approximation of the rescaled dual shape by one Gaussian convolution, (12.2) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.FixedSlope
open Stationary Profile RecoveryBox GaussianMax BlockMaximum

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {a k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open Shape (simplex)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v e p r R C n γ K F : ℝ}
    {j T : ℤ}

open Truncated (Fits offset Br radius)
open Shape (label)
open Contact (velocity)

def profile (μ : Measure ℝ) [IsProbabilityMeasure μ] (d r n : ℝ)
    (hf : Fits T j a) (p : ℝ) : ℝ :=
  GaussianProjection.F (iid μ) (base μ d r hf) r (ReportRatio.D μ d) n p

theorem approximation (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ ε C : ℝ, 0 < ε ∧ 0 < C ∧ ∀ᶠ n : ℝ in atTop,
      ∀ d : ℝ, |d| ≤ R → ∀ r : ℝ, 0 < r → r^2*n = 1 →
        let T := Slab.height μ (label μ d) n
        ∀ j : ℤ, |(j:ℝ)-velocity μ d*T| ≤ 1 → ∃ hf : Fits T j (radius n),
          ∀ p : ℝ, |p| ≤ 2 →
            |Br μ d r T p - profile μ d r n hf p| ≤ C*r^ε := by
  have hR' : 0 ≤ R+2 := by linarith
  obtain ⟨V,hV,hf⟩ := realization_family hμ hR'
  obtain ⟨A,hA,ht⟩ := Truncated.truncation hμ hR hV
  obtain ⟨γ,β,B,C,hγ,hβ,hB,hC,hb⟩ := pointwise hμ hR'
  obtain ⟨_,_,hg⟩ := gaussian
  let ε := min γ (β/2)
  have hε : 0 < ε := lt_min hγ.1 (by linarith [hβ.1])
  refine ⟨ε,A+B+C,hε,by positivity,?_⟩
  filter_upwards [ht,Truncated.radius_bounds hε zero_lt_one,eventually_ge_atTop (1:ℝ)]
    with n hu ha hn d hd r hr he T j hj
  have hT : 0 < T := Slab.height_pos ..
  obtain ⟨hw,hw'⟩ := hu d hd r hr he j hj
  refine ⟨hw,?_⟩
  intro p hp
  have h₁ : |d+r*p-d| ≤ 2*r := by
    rw [add_sub_cancel_left,abs_mul,abs_of_pos hr,mul_comm r]
    exact mul_le_mul_of_nonneg_right hp hr.le
  have h₂ : |d+r*p| ≤ R+2 := by
    have hd' := abs_sub_le (d+r*p) d 0
    rw [sub_zero,sub_zero] at hd'
    linarith only [hd',hd,h₁,small_r hn he]
  obtain ⟨v,l,hv,_,hl⟩ := hf _ h₂
  have hk : 1 ≤ radius n := by exact_mod_cast hn.trans ha.1
  have hh := hw' p hp l hv.le hl
  have hx := stationary l
  rw [hl] at hx
  have hy := average hx (hg (radius n) (ReportRatio.D μ d))
    (Truncated.measurable_offset μ d (d+r*p) hw)
    (Truncated.integrable_offset hμ d (d+r*p) hT hw)
    (hb d (by linarith) r hr (d+r*p) h₂ h₁ l hl (radius n) hk)
  have hm : (radius n:ℝ) ≤ n^(1+ε) := by linarith only [ha.2]
  rw [profile,gaussian_eq μ d p hr he hw]
  refine (abs_sub_le _ _ _).trans ((add_le_add hh ?_).trans
    (total_error hn hr he hm hε hγ (min_le_left ..) (min_le_right ..) hA.le hB.le hC.le))
  rw [← mul_sub,abs_mul,abs_of_pos hr]
  exact mul_le_mul_of_nonneg_left hy hr.le

end LPP.FixedSlope
