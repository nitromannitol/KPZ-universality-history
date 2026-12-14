module

public import LPP.ReportAges.Cells
public import LPP.ReportGrid.Bands
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Every retained box is strictly between the input and output layers -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportAges
open ReportGrid

def startAge (n : ℕ) (K : ℝ) : ℤ := ⌈(n:ℝ)^(K+4)⌉

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α γ ζ K : ℝ} {n j J L l : ℕ}
    {P F : Finset ℕ} {g g' : Grid} {c : Cell}

theorem level_small (hn : 2^8 ≤ n) (hγ : γ ≤ 1)
    (h : Bands μ p α γ ζ (Nat.log 2 n) L P F) (hj : j ∈ P ∪ F)
    (v D : ℝ) (J l : ℕ) :
    16*(Grid.level μ p j J l v D).T ≤ (n:ℤ) := by
  let N := Nat.log 2 n
  have hN : 8 ≤ N := Nat.le_log_of_pow_le (by decide) hn
  have hu : ∀ i ∈ P, 2*i ≤ N := by
    intro i hi
    have he : (2:ℝ)*i ≤ N := by
      have he' : (i:ℝ) ≤ 9*γ/20*N := (h.high i hi).2
      linarith only [he',mul_le_mul_of_nonneg_right hγ (Nat.cast_nonneg N : (0:ℝ) ≤ N),
        (Nat.cast_nonneg N : (0:ℝ) ≤ N)]
    exact_mod_cast he
  have hh : 2*j ≤ N := by
    rcases Finset.mem_union.mp hj with he|he
    · exact hu _ he
    obtain ⟨i,hi⟩ := h.principal
    have hc := h.cross j he i hi
    have hh := hu i hi
    omega
  have hp := (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 4+j ≤ N)).trans
    (Nat.pow_log_le_self 2 (by omega : n ≠ 0))
  rw [pow_add] at hp
  change 16*(2:ℤ)^j ≤ n
  exact_mod_cast hp

theorem time_margins (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : 16*g.T ≤ (n:ℤ)) :
    3*g.T < ((n:ℤ)+3)/4 ∧ (⌊(n:ℝ)^K⌋₊:ℤ)+3*g.T < startAge n K := by
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have h₁ : n ≤ ⌊(n:ℝ)^K⌋₊ := by
    simpa using floor_power (m := 1) (n := n) (K := K) (by omega) (by simpa using hK)
  have hh : 2*(⌊(n:ℝ)^K⌋₊:ℤ) ≤ startAge n K := by
    have he : (2:ℝ)*⌊(n:ℝ)^K⌋₊ ≤ (n:ℝ)^(K+4) := by
      rw [Real.rpow_add (by positivity),mul_comm ((n:ℝ)^K)]
      have h₄ : (2:ℝ) ≤ (n:ℝ)^(4:ℝ) := hn'.trans
        (Real.self_le_rpow_of_one_le (by linarith only [hn']) (by norm_num))
      exact mul_le_mul h₄ (Nat.floor_le (by positivity)) (by positivity) (by positivity)
    exact_mod_cast he.trans (Int.le_ceil _)
  omega

theorem retained_time (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : g.Valid)
    (ht : 16*g.T ≤ (n:ℤ)) (hc : c ∈ cells g n K) :
    -startAge n K < g.bottom c ∧ g.top c < 0 := by
  obtain ⟨h₁,h₂⟩ := time_margins hn hK ht
  exact hg.retained_time h₁ h₂ hc

theorem descendant_time (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : g.Valid) (hg' : g'.Valid)
    (hr : g'.Nested g) (ht : 16*g.T ≤ (n:ℤ)) (hc : c ∈ g'.retainedBelow g (region n K)) :
    -startAge n K < g'.bottom c ∧ g'.top c < 0 := by
  obtain ⟨h₁,h₂⟩ := time_margins hn hK ht
  exact hr.retained_time hg' hg h₁ h₂ hc

end LPP.ReportAges
