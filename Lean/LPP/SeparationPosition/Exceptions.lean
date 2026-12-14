module

public import LPP.SeparationPosition.Tests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The deterministic count for failed annulus cutoff tests, p. 112 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.SeparationPosition
open Frequency

/-- Cost charged to one annulus with cutoff u. -/
def charge (M ξ u : ℝ) : ℝ := if M < u then 1+2*u/ξ else 0

def badTests (U : ℕ → ℝ) (M ξ : ℝ) (N n : ℕ) : Finset ℕ :=
  (Finset.range (N+1)).filter fun r =>
    ∃ p ∈ Set.Icc 1 n, M + ξ*|(p:ℝ)-r| < U p

theorem charge_nonneg {M ξ u : ℝ} (hM : 0 ≤ M) (hξ : 0 < ξ) :
    0 ≤ charge M ξ u := by
  unfold charge
  split
  · have : 0 < u := by linarith
    positivity
  exact le_rfl

theorem tests_count (U : ℕ → ℝ) {M ξ : ℝ} (hM : 0 ≤ M) (hξ : 0 < ξ) (N n : ℕ) :
    ((badTests U M ξ N n).card : ℝ) ≤ ∑ p ∈ Finset.Icc 1 n, charge M ξ (U p) := by
  let d (p : ℕ) := ⌊U p/ξ⌋₊
  let S (p : ℕ) := if M < U p then Finset.Icc (p-d p) (p+d p) else ∅
  have hh : badTests U M ξ N n ⊆ (Finset.Icc 1 n).biUnion S := by
    intro r hr
    obtain ⟨_,p,hp,h⟩ := Finset.mem_filter.mp hr
    have hU : M < U p := (le_add_of_nonneg_right
      (mul_nonneg hξ.le (abs_nonneg ((p:ℝ)-r)))).trans_lt h
    have hpr : |(p:ℝ)-r| < U p/ξ := by
      rw [lt_div_iff₀ hξ,mul_comm]
      exact (le_add_of_nonneg_left hM).trans_lt h
    refine Finset.mem_biUnion.mpr ⟨p,Finset.mem_Icc.mpr hp,?_⟩
    simp only [S,ite_eq_left hU,Finset.mem_Icc]
    rcases le_total p r with he|he
    · have h₁ : r-p ≤ d p := by
        apply Nat.le_floor
        rw [Nat.cast_sub he]
        rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr (Nat.cast_le.mpr he))] at hpr
        exact hpr.le
      omega
    have h₁ : p-r ≤ d p := by
      apply Nat.le_floor
      rw [Nat.cast_sub he]
      rw [abs_of_nonneg (sub_nonneg.mpr (Nat.cast_le.mpr he))] at hpr
      exact hpr.le
    omega
  apply (Nat.cast_le (α := ℝ) |>.mpr ((Finset.card_le_card hh).trans Finset.card_biUnion_le)).trans
  rw [Nat.cast_sum]
  apply Finset.sum_le_sum
  intro p _
  by_cases hp : M < U p
  · simp only [S,charge,ite_eq_left hp,Nat.card_Icc]
    have hd : (d p:ℝ) ≤ U p/ξ := Nat.floor_le (div_nonneg (hM.trans hp.le) hξ.le)
    have hb : p+d p+1-(p-d p) ≤ 1+2*d p := by omega
    exact (Nat.cast_le (α := ℝ) |>.mpr hb).trans (by
      rw [Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat,mul_div_assoc]
      exact add_le_add_right (mul_le_mul_of_nonneg_left hd (by norm_num)) _)
  simp [S,charge,hp]

/-- A single random cutoff suffices for the simultaneous test input at
every record outside the charged set. -/
theorem retained_tests {μ : Measure ℝ} [IsProbabilityMeasure μ] {p a c C : ℝ} {j₀ : ℕ}
    {Ξ : Tilts μ p a j₀ c C} {v M ξ J : ℝ} {e t i : ℤ} {n r N : ℕ} {ω : Site → ℝ}
    {U : ℕ → ℝ} (hr : r ≤ N) (hg : r ∉ badTests U M ξ N n)
    (ht : ∀ m ∈ Icc 1 n, ∀ j ≤ r, ∀ hj : j ∈ records μ p a, ∀ hj₀ : j₀ ≤ j,
      ∀ σ : ℝ, ∀ hσ : |σ| = 1, U m ≤ (m:ℝ)-j →
      let g := Ξ j hj hj₀ σ hσ
      Grid v e t i (2^m) σ (g.q (m-j)) (g.d (m-j))
        ((2:ℝ)^(J*((m:ℝ)-j)) * W μ p m) ω) :
    AllTests Ξ v e t i n r M ξ J ω := by
  intro j hj hj' hj₀ σ hσ m hm he
  refine ht m hm j hj hj' hj₀ σ hσ (le_trans ?_ he)
  exact le_of_not_gt fun hh => hg (Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hr),m,hm,hh⟩)


theorem tests_count_cost (cost : ℕ → ℕ) {M ξ : ℝ} (hM : 0 ≤ M) (hξ : 0 < ξ)
    (N n : ℕ) :
    ((badTests (fun i => max M (cost i:ℝ)) M ξ N n).card : ℝ) ≤
      (1 + 2/ξ) * ∑ i ∈ Finset.Icc 1 n, (cost i:ℝ) := by
  apply (tests_count _ hM hξ N n).trans
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  by_cases h : M < (cost i:ℝ)
  · have hn : 0 < cost i := Nat.cast_pos.mp (hM.trans_lt h)
    have h₁ : 1 ≤ (cost i:ℝ) := by exact_mod_cast hn
    rw [max_eq_right h.le,charge,ite_eq_left h,add_mul,one_mul,div_mul_eq_mul_div]
    exact add_le_add_left h₁ _
  rw [max_eq_left (le_of_not_gt h),charge,ite_eq_right (lt_irrefl M)]
  positivity

end LPP.SeparationPosition
