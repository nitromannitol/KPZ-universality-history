module

public import LPP.Frequency.Count
public import LPP.Frequency.Index
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # A record in a polynomial range, for (7.11) -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Ancestors
open Frequency Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

theorem polynomial_record (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (m : ℕ) (hm : 0 < m) :
    ∃ (B : ℝ) (N : ℕ), 1 ≤ B ∧ 0 < N ∧ ∀ n : ℕ, N ≤ n → ∀ p ∈ Icc p₀ p₁,
      ∃ T : ℕ, ∃ hT : 0 < (T:ℤ), IsRecord μ p hT (1/6) B ∧
        (n^m)^2 ≤ T ∧ T ≤ n^(4*m+1) := by
  have hα : (1/6:ℝ) ∈ Ioo (0:ℝ) (1/3) := by norm_num
  let u := 4*m
  have hu : 0 < (u:ℝ) := Nat.cast_pos.mpr (by unfold u; omega)
  obtain ⟨k,hk,N,hN⟩ := count_records hμ hp₀ hI hα hu (lt_add_one _)
  obtain ⟨B,hB,hrec⟩ := record_of_mem hμ hp₀ hI
  refine ⟨B,2^(N+1),hB,by positivity,?_⟩
  intro n hn p hp
  let l := Nat.log 2 n
  have hl : N+1 ≤ l := Nat.le_log_of_pow_le (by decide) hn
  have hl' : 0 < (l:ℝ) := Nat.cast_pos.mpr (by omega)
  have nh : 0 < n := lt_of_lt_of_le (by positivity) hn
  have hc := Nat.cast_pos.mp ((mul_pos hk hl').trans_le (hN l (by omega) p hp))
  obtain ⟨j,hj⟩ := Finset.card_pos.mp hc
  obtain ⟨h',hmem⟩ := Finset.mem_filter.mp hj
  obtain ⟨h₁,h₂⟩ := Finset.mem_Icc.mp h'
  have ha : u*l ≤ j := by exact_mod_cast Nat.ceil_le.mp h₁
  have hb : j ≤ (u+1)*l := by exact_mod_cast (Nat.le_floor_iff (by positivity : 0 ≤ ((u:ℝ)+1)*l)).mp h₂
  have he : ((2^j:ℕ):ℤ) = 2^j := by norm_cast
  refine ⟨2^j,by positivity,?_,?_,?_⟩
  · have hrec' := hrec p hp (by norm_num : (1/6:ℝ) ∈ Icc (0:ℝ) 1) hmem
    exact (show ∀ (a : ℤ) (ha : 0 < a), a = 2^j → IsRecord μ p ha (1/6) B
      from fun _ _ h => by subst h; exact hrec') _ _ he
  · have hh : n ≤ 2^(2*l) := (Nat.lt_pow_succ_log_self (by decide : 1 < 2) n).le.trans
      (Nat.pow_le_pow_right (by decide) (by change l+1 ≤ 2*l; omega))
    refine (Nat.pow_le_pow_left (Nat.pow_le_pow_left hh m) 2).trans ?_
    rw [← pow_mul,← pow_mul,show 2*l*(m*2) = u*l by unfold u; ring]
    exact Nat.pow_le_pow_right (by decide) ha
  · refine (Nat.pow_le_pow_right (by decide : 0 < 2) hb).trans ?_
    rw [mul_comm (u+1),pow_mul]
    exact Nat.pow_le_pow_left (Nat.pow_log_le_self 2 nh.ne') _

end LPP.Ancestors
