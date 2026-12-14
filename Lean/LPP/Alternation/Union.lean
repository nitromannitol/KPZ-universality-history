module

public import LPP.Alternation.Force
public import LPP.Alternation.Probability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Union bound over endpoints and marks, p. 99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Alternation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel
open scoped Classical


open Comparison
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B r b R D ε ξ θ X M δ : ℝ}
    {P N : ℕ} {G : Finset ℝ}

def tests (Z : Finset Prices) (U : Finset ℤ) (G : Finset ℝ) (n : ℤ) (P : ℕ)
    (T : ℤ) (R d q A ε v c W r : ℝ) : Set ArrayEnv :=
  ⋃ Y ∈ Z, ⋃ m ∈ schedules U G n P, {ω | Eligible T R r m ∧
    ∀ i, ω ∈ agrees Y 0 T d q A ε v c W r m i}

theorem tests_le {T n : ℤ} {U : Finset ℤ} {Z : Finset Prices}
    {d q A v c W t : ℝ} (hT : 0 < T) (hb : 0 < b) (hU : Spaced U T b)
    (hZ : Z.card ≤ 9*N^2) (ht : 0 ≤ t)
    (he : ∀ (m : Fin P → Mark), Eligible T R r m → ∀ Y : Prices,
      (iid μ).real {ω | ∀ i, ω ∈ agrees Y 0 T d q A ε v c W r m i} ≤ t) :
    (iid μ).real (tests Z U G n P T R d q A ε v c W r) ≤
      9*(N:ℝ)^2*countBound b G P*t := by
  let E (Y : Prices) (m : Fin P → Mark) : Set ArrayEnv :=
    {ω | Eligible T R r m ∧ ∀ i, ω ∈ agrees Y 0 T d q A ε v c W r m i}
  have he' (Y : Prices) (m : Fin P → Mark) : (iid μ).real (E Y m) ≤ t := by
    by_cases hm : Eligible T R r m
    · exact (measureReal_mono (fun _ h => h.2 : E Y m ⊆ _)).trans (he m hm Y)
    · simp [E,hm,ht]
  refine (measureReal_biUnion_finset_le Z (fun Y => ⋃ m ∈ schedules U G n P, E Y m)).trans ?_
  refine (Finset.sum_le_sum (s:=Z) fun Y _ =>
    (measureReal_biUnion_finset_le (schedules U G n P) (E Y)).trans
      (Finset.sum_le_sum (s:=schedules U G n P) fun m _ => he' Y m)).trans ?_
  rw [Finset.sum_const,Finset.sum_const,nsmul_eq_mul,nsmul_eq_mul,← mul_assoc]
  exact mul_le_mul_of_nonneg_right (mul_le_mul (by exact_mod_cast hZ)
    (Nat.cast_le.mpr (schedules_card hU hT hb G n P)) (by positivity) (by positivity)) ht

end LPP.Alternation
