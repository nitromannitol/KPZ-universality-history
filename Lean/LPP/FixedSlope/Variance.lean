module

public import LPP.FixedSlope.Brownian
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # The cost of freezing the variance at the central slope -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.FixedSlope
open Stationary Profile RecoveryBox GaussianMax BlockMaximum

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {a k : ℕ} {s B A d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open Shape (simplex)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v e p r R C n γ K F : ℝ}
    {j T : ℤ}

open ReportRatio (D)

theorem sqrt_rate (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ β K : ℝ, β ∈ Ioo (0:ℝ) 1 ∧ 0 < K ∧
      ∀ d : ℝ, |d| ≤ R → ∀ e : ℝ, |e| ≤ R →
      ∀ r : ℝ, 0 < r → |e-d| ≤ 2*r →
      |Real.sqrt (D μ e)-Real.sqrt (D μ d)| ≤ K*r^β := by
  obtain ⟨c,_,hc,_,ha⟩ := ProfileRate.D_bounds hμ hR
  obtain ⟨β,K,hβ,hK,h⟩ := ProfileRate.D_holder hμ hR
  have hp := hβ.1
  refine ⟨β,K*2^β / Real.sqrt c,hβ,by positivity,?_⟩
  intro d hd e he r hr her
  have hd' := (ha d hd).1
  have hx : Real.sqrt c ≤ Real.sqrt (D μ e) + Real.sqrt (D μ d) :=
    (Real.sqrt_le_sqrt (by linarith only [hd',sq_nonneg d] : c ≤ D μ d)).trans
      (le_add_of_nonneg_left (Real.sqrt_nonneg _))
  rw [div_mul_eq_mul_div,le_div_iff₀ (by positivity)]
  refine (mul_le_mul_of_nonneg_left hx (abs_nonneg _)).trans ?_
  rw [← abs_of_nonneg (show 0 ≤ Real.sqrt (D μ e)+Real.sqrt (D μ d) by positivity),
    ← abs_mul,mul_comm (_-_) (_+_),← sq_sub_sq,Real.sq_sqrt (ProfileRate.D_pos hμ e).le,
    Real.sq_sqrt (ProfileRate.D_pos hμ d).le,mul_assoc,← Real.mul_rpow (by norm_num) hr.le]
  exact (h e he d hd).trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (abs_nonneg _) her hp.le) hK.le)

theorem pointwise (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ γ β B C : ℝ, γ ∈ Ioo (0:ℝ) (1/2) ∧ β ∈ Ioo (0:ℝ) 1 ∧ 0 < B ∧ 0 < C ∧
      ∀ d : ℝ, |d| ≤ R → ∀ r : ℝ, 0 < r → ∀ e : ℝ, |e| ≤ R → |e-d| ≤ 2*r →
      ∀ {v} (law : Realization μ v), deriv (simplex μ) v = e →
      ∀ a : ℕ, 1 ≤ a → ∀ u : Index a → ℝ,
      |expect (law.ν : Measure State) (Z e) u -
        expect (normal (Edge a)) (brownian a (D μ d)) u| ≤
        B * (a:ℝ)^(1/2-γ) + C * r^β * Real.sqrt a := by
  obtain ⟨γ,B,hγ,hB,hs⟩ := proposition11_2 hμ hR
  obtain ⟨β,K,hβ,hK,hh⟩ := sqrt_rate hμ hR
  obtain ⟨C,hC,hb⟩ := single_path
  refine ⟨γ,β,B,K*C,hγ,hβ,hB,by positivity,?_⟩
  intro d hd r hr e he her v law hl a ha u
  refine (abs_sub_le _ _ _).trans (add_le_add (hs law _ hl he a ha u)
    ((hb a (D μ e) (D μ d) u).trans ?_))
  exact (mul_le_mul_of_nonneg_right (hh d hd e he r hr her) (by positivity)).trans_eq (by ring)

end LPP.FixedSlope
