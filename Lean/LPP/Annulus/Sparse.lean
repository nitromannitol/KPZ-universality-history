module

public import LPP.Annulus.Cutoff
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Discarding a small fraction of the record indices, p. 112 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Frequency Contact Real

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ α c C a b ε B J A M ξ δ K D : ℝ}
    {j₀ : ℕ} {e t i : ℤ}

def high (Ξ : Tilts μ p α j₀ c C) (M J ξ δ : ℝ) (e t i : ℤ) (N n : ℕ) :
    Set ArrayEnv :=
  {ω | δ*N/(1+2/ξ) < ∑ m ∈ Finset.Icc 1 n, (cost Ξ M J e t i m ω:ℝ)}

theorem small_loss {Ξ : Tilts μ p α j₀ c C} {N n : ℕ} {ω : ArrayEnv} (hM : 1 ≤ M)
    (hξ : 0 < ξ) (hh : ω ∉ high Ξ M J ξ δ e t i N n) :
    ((lost Ξ M J ξ e t i N n ω).card:ℝ) ≤ δ*N := by
  refine (tests_count_cost _ (zero_le_one.trans hM) hξ N n).trans ?_
  exact (le_div_iff₀' (by positivity : 0 < 1+2/ξ)).mp (le_of_not_gt hh)

theorem high_bound (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha : (∫ x,x ∂μ) < a) (hab : a ≤ b)
    (hc : 0 < c) (hC : 0 < C) (he : 0 < ε) (hB : 0 < B) (hJ : 0 ≤ J)
    (hξ : 0 < ξ) (hδ : 0 < δ) (T : ℕ) (hD : 0 < D) :
    ∀ᶠ M : ℝ in atTop, 1 ≤ M ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {α : ℝ} {j₀ : ℕ} (Ξ : Tilts μ p α j₀ c C), Family Ξ a b ε B →
      ∀ e : ℤ, |e| = 1 → ∀ (t i : ℤ) (N : ℕ),
        MeasurableSet (high Ξ M J ξ δ e t i N (T*N)) ∧
        (iid μ).real (high Ξ M J ξ δ e t i N (T*N)) ≤ 5*exp (-D*N) := by
  let A := (log 4*T+D)*5*(1+2/ξ)/δ
  have hA : 0 < A := by
    have : 0 < log 4 := Real.log_pos (by norm_num)
    unfold A
    positivity
  filter_upwards [cutoff_cost hμ hp₀ hI ha hab hc hC he hB hJ hA] with M hm
  refine ⟨hm.1,?_⟩
  intro p hp α j₀ Ξ hΞ e he' t i N
  have h := hm.2 p hp Ξ hΞ e t i
  constructor
  · exact measurableSet_lt measurable_const (Finset.measurable_fun_sum _ fun m _ =>
      (measurable_of_countable (f:=fun k : ℕ => (k:ℝ))).comp (h m).measurable)
  refine (five_tail he' hA h (T*N) (δ*N/(1+2/ξ))).trans_eq ?_
  have hh : (4:ℝ)^(T*N) = exp (((T*N:ℕ):ℝ)*log 4) := by
    rw [exp_nat_mul,exp_log (by norm_num : (0:ℝ)<4)]
  rw [hh,← exp_add,Nat.cast_mul]
  congr 2
  unfold A
  field_simp
  ring

end LPP.Annulus
