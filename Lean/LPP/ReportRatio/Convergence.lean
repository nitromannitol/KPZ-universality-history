module

public import LPP.ReportRatio.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # From comparisons on [k,k²] to a rate for the limit -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

open scoped Topology
variable {q : ℕ → ℝ} {ρ C : ℝ} {k₀ : ℕ}

/-- The quadratic step decreases the next error by at least half. -/
theorem extend_comparison (hρ : 0 < ρ) (hC : 0 < C) (k₀ : ℕ) :
    ∃ N ≥ max k₀ 2, ∀ q : ℕ → ℝ,
    (∀ k : ℕ, k₀ ≤ k → ∀ j ∈ Icc k (k^2), |q k-q j| ≤ C*(k:ℝ)^(-ρ)) →
    ∀ k : ℕ, N ≤ k → ∀ j ≥ k, |q k-q j| ≤ 2*C*(k:ℝ)^(-ρ) := by
  obtain ⟨N,hN⟩ := eventually_atTop.mp (((tendsto_rpow_neg_atTop hρ).comp
    tendsto_natCast_atTop_atTop).eventually_le_const (by norm_num : (0:ℝ) < 1/2))
  refine ⟨max N (max k₀ 2),le_max_right ..,?_⟩
  intro q h k hk j hj
  induction hd : j-k using Nat.strong_induction_on generalizing k with
  | ind d ih =>
    obtain ⟨hn,hk'⟩ := max_le_iff.mp hk
    obtain ⟨hk₀,hk₂⟩ := max_le_iff.mp hk'
    have hs : (k:ℝ)^(-ρ) ≤ 1/2 := hN k hn
    have hpos : 0 < (k:ℝ) := by exact_mod_cast (by omega : 0 < k)
    by_cases hl : j ≤ k^2
    · exact (h k hk₀ j ⟨hj,hl⟩).trans (mul_le_mul_of_nonneg_right (by linarith) (by positivity))
    have hklt : k < k^2 := by nlinarith
    have hj' : k^2 ≤ j := by omega
    have hstep := ih (j-k^2) (by omega) (k^2) (by omega) hj' rfl
    have hpow : ((↑(k^2):ℝ))^(-ρ) = ((k:ℝ)^(-ρ))^2 := by
      rw [Nat.cast_pow,← Real.rpow_natCast_mul hpos.le,← Real.rpow_mul_natCast hpos.le,mul_comm]
    rw [hpow] at hstep
    have hsmall : ((k:ℝ)^(-ρ))^2 ≤ 1/2*((k:ℝ)^(-ρ)) := by
      rw [sq]
      exact mul_le_mul_of_nonneg_right hs (by positivity)
    refine (abs_sub_le _ (q (k^2)) _).trans ?_
    linarith only [h k hk₀ (k^2) ⟨hklt.le,le_rfl⟩,hstep,
      mul_le_mul_of_nonneg_left hsmall hC.le]

theorem comparison_limit (hρ : 0 < ρ) (hC : 0 < C) (k₀ : ℕ) :
    ∃ N ≥ max k₀ 2, ∀ q : ℕ → ℝ,
    (∀ k : ℕ, k₀ ≤ k → ∀ j ∈ Icc k (k^2), |q k-q j| ≤ C*(k:ℝ)^(-ρ)) →
    Tendsto q atTop (𝓝 (limUnder atTop q)) ∧
      ∀ k : ℕ, N ≤ k → |q k-limUnder atTop q| ≤ 2*C*(k:ℝ)^(-ρ) := by
  obtain ⟨N,hN,h⟩ := extend_comparison hρ hC k₀
  refine ⟨N,hN,?_⟩
  intro q hq
  have ht : Tendsto (fun n : ℕ => 2*C*(n:ℝ)^(-ρ)) atTop (𝓝 0) := by
    simpa using ((tendsto_rpow_neg_atTop hρ).comp
      (tendsto_natCast_atTop_atTop (R:=ℝ))).const_mul (2*C)
  have hc : CauchySeq q := by
    apply Metric.cauchySeq_iff'.mpr
    intro ε hε
    obtain ⟨k,hk,he⟩ := ((eventually_ge_atTop N).and (ht.eventually_lt_const hε)).exists
    refine ⟨k,?_⟩
    intro j hj
    rw [dist_comm,Real.dist_eq]
    exact (h q hq k hk j hj).trans_lt he
  obtain ⟨a,ha⟩ := cauchySeq_tendsto_of_complete hc
  rw [ha.limUnder_eq]
  refine ⟨ha,?_⟩
  exact fun k hk => le_of_tendsto (tendsto_const_nhds.sub ha).abs
    ((eventually_ge_atTop k).mono fun j hj => h q hq k hk j hj)

end LPP.ReportRatio
