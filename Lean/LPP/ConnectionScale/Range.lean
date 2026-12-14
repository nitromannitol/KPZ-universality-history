module

public import LPP.ConnectionScale.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform thresholds for the possible connection counts, pp. 106–107 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.ConnectionScale

/-- A single window tolerance and height threshold suffice for all connection
counts in the prescribed finite range.  The original property need not
be monotone in either parameter. -/
theorem uniform_threshold {P : ℝ → ℝ → ℤ → Prop}
    (h : ∀ ξ ∈ Ioc (0:ℝ) 1, ∃ (ν : ℝ) (H : ℤ), 0 < ν ∧ 0 < H ∧ P ξ ν H)
    (Y : ℝ) :
    ∃ (ν : ℝ) (H : ℤ), 0 < ν ∧ 0 < H ∧ ∀ N : ℕ, 2 ≤ N → (N:ℝ) ≤ Y →
      ∃ (ν' : ℝ) (H' : ℤ), ν ≤ ν' ∧ 0 < H' ∧ H' ≤ H ∧ P ((N:ℝ)^(-3:ℝ)) ν' H' := by
  suffices ∀ I : Finset ℕ, ∃ (ν : ℝ) (H : ℤ), 0 < ν ∧ 0 < H ∧
      ∀ N ∈ I, 2 ≤ N →
        ∃ (ν' : ℝ) (H' : ℤ), ν ≤ ν' ∧ 0 < H' ∧ H' ≤ H ∧ P ((N:ℝ)^(-3:ℝ)) ν' H' by
    obtain ⟨ν,H,hν,hH,hall⟩ := this (Finset.range (⌊Y⌋₊+1))
    exact ⟨ν,H,hν,hH,fun N hN hY => hall N
      (Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_floor hY))) hN⟩
  intro I
  induction I using Finset.induction_on with
  | empty => exact ⟨1,1,zero_lt_one,zero_lt_one,by simp⟩
  | @insert n I _ ih =>
    obtain ⟨ν,H,hν,hH,hall⟩ := ih
    by_cases hn : 2 ≤ n
    · have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
      have hn₀ := zero_lt_one.trans_le hn'
      obtain ⟨u,k,hu,hk,hp⟩ := h ((n:ℝ)^(-3:ℝ)) ⟨by positivity,
        Real.rpow_le_one_of_one_le_of_nonpos hn' (by norm_num)⟩
      refine ⟨min ν u,max H k,lt_min hν hu,hH.trans_le (le_max_left ..),?_⟩
      intro N hN hi
      rcases Finset.mem_insert.mp hN with rfl|hN
      · exact ⟨u,k,min_le_right ..,hk,le_max_right ..,hp⟩
      obtain ⟨u',k',hu',hk',hle,hp'⟩ := hall N hN hi
      exact ⟨u',k',(min_le_left ..).trans hu',hk',hle.trans (le_max_left ..),hp'⟩
    · refine ⟨ν,H,hν,hH,?_⟩
      intro N hN hi
      rcases Finset.mem_insert.mp hN with rfl|hN
      · exact (hn hi).elim
      exact hall N hN hi

/-- Taking r = N^(-8) pays for the two halves and the union over N
connections.  The estimates hold for every N above Q-1. -/
theorem eventually_error {r₀ ε : ℝ} (hr : 0 < r₀) (he : 0 < ε) :
    ∀ᶠ Q : ℝ in atTop, ∀ N : ℝ, Q-1 ≤ N →
      0 < N^(-8:ℝ) ∧ N^(-8:ℝ) ≤ r₀ ∧
      2*(N^(-8:ℝ))^2 ≤ N^(-10:ℝ) ∧ N*N^(-10:ℝ) ≤ ε := by
  have hm := (tendsto_rpow_neg_atTop (by norm_num : (0:ℝ)<8)).eventually_lt_const hr
  have hn := (tendsto_rpow_neg_atTop (by norm_num : (0:ℝ)<9)).eventually_lt_const he
  obtain ⟨T,hT⟩ := eventually_atTop.mp (hm.and hn)
  filter_upwards [eventually_ge_atTop (max T 2+1)] with Q hQ
  intro N hN
  have h : max T 2 ≤ N := by linarith only [hQ,hN]
  have h₂ := (le_max_right ..).trans h
  have hN' := one_le_two.trans h₂
  have h₀ := zero_lt_one.trans_le hN'
  obtain ⟨h₁,h₃⟩ := hT N ((le_max_left ..).trans h)
  refine ⟨by positivity,h₁.le,?_,?_⟩
  · refine (mul_le_mul_of_nonneg_right h₂ (sq_nonneg _)).trans ?_
    rw [← Real.rpow_mul_natCast h₀.le,mul_comm,← Real.rpow_add_one h₀.ne']
    exact Real.rpow_le_rpow_of_exponent_le hN' (by norm_num)
  · rw [mul_comm,← Real.rpow_add_one h₀.ne',show (-10:ℝ)+1 = -9 by norm_num]
    exact h₃.le

end LPP.ConnectionScale
