module

public import LPP.ReportRatio.Mass
public import LPP.ReportRatio.Convergence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform mass convergence including bounded separations -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

open Profile Shape Landscape ProbabilityTheory
open scoped Topology
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w d C ρ : ℝ}

variable {V : ℝ}

/-- The threshold is fixed across the entire family of realizations.
For shorter separations we use (4.7) and the linear variance bound. -/
theorem uniform_rate (hμ : ConditionB μ) (hρ : 0 < ρ) (hC : 0 < C) (V : ℝ) (k₀ : ℕ) :
    ∃ B D : ℝ, 0 < B ∧ 0 < D ∧ ∀ {v} (r : Realization μ v), r.C ≤ V →
    (∀ k : ℕ, k₀ ≤ k → ∀ j ∈ Icc k (k^2), |q r k-q r j| ≤ C*(k:ℝ)^(-ρ)) →
    let a := δ μ (deriv (simplex μ) v)
    Tendsto (q r) atTop (𝓝 a) ∧ a ≤ B ∧
      ∀ k : ℕ, 1 ≤ k → q r k ≤ B ∧ |q r k-a| ≤ D*(k:ℝ)^(-ρ) := by
  obtain ⟨N,hN,h⟩ := comparison_limit hρ hC k₀
  have hN₁ : 1 ≤ N := by omega
  have hN' : (1:ℝ) ≤ N := by exact_mod_cast hN₁
  let B := 2*V^2*N + 4*C
  let D := B * (N:ℝ)^ρ
  have hB : 0 < B := by unfold B; positivity
  have hD : 0 < D := by unfold D; positivity
  refine ⟨B,D,hB,hD,?_⟩
  intro v r hr hs a
  obtain ⟨ht,he⟩ := h (q r) hs
  have ha : limUnder atTop (q r) = a := (δ_eq hμ r ht).symm
  rw [ha] at he ht
  have hlin (k : ℕ) (hk : 1 ≤ k) (hk' : k ≤ N) : q r k ≤ 2*V^2*N :=
    (q_linear hμ r hk).trans (mul_le_mul
      (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ r.constant_pos.le hr 2) (by norm_num))
      (Nat.cast_le.mpr hk') (by positivity) (by positivity))
  have htail (k : ℕ) (hk : N ≤ k) : |q r k-a| ≤ 2*C :=
    (he k hk).trans (mul_le_of_le_one_right (by positivity)
      (Real.rpow_le_one_of_one_le_of_nonpos (hN'.trans (Nat.cast_le.mpr hk)) (neg_nonpos.mpr hρ.le)))
  have hab : a ≤ 2*V^2*N + 2*C := by
    linarith only [hlin N hN₁ le_rfl,(abs_le.mp (htail N le_rfl)).1]
  have hab' : a ≤ B := by unfold B; linarith only [hab,hC]
  refine ⟨ht,hab',?_⟩
  intro k hk
  rcases le_total N k with hk'|hk'
  · constructor
    · unfold B
      linarith only [(abs_le.mp (htail k hk')).2,hab]
    have hle : 2*C ≤ B := by unfold B; linarith only [hC,show 0 ≤ 2*V^2*N by positivity]
    have hle' : B ≤ D := le_mul_of_one_le_right hB.le (Real.one_le_rpow hN' hρ.le)
    exact (he k hk').trans (mul_le_mul_of_nonneg_right (hle.trans hle') (by positivity))
  have hq : q r k ≤ B := by unfold B; linarith only [hlin k hk hk',hC]
  refine ⟨hq,?_⟩
  have hb : |q r k-a| ≤ B := by
    have ha' : 0 ≤ a := δ_nonneg ..
    rw [abs_le]
    constructor <;> linarith only [q_nonneg r k,hq,ha',hab']
  have hk₀ : (0:ℝ) < k := by exact_mod_cast (show 0 < k by omega)
  calc
    _ ≤ B := hb
    _ = D*(N:ℝ)^(-ρ) := by
      unfold D
      rw [mul_assoc,← Real.rpow_add (by positivity),add_neg_cancel,Real.rpow_zero,mul_one]
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_nonpos hk₀ (Nat.cast_le.mpr hk') (neg_nonpos.mpr hρ.le)) hD.le

end LPP.ReportRatio
