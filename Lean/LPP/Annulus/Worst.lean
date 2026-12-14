module

public import LPP.Annulus.Cost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The largest failed test on an annulus, pp. 111–112 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Real

def upto (m : ℕ) := Finset.range (m+1)

theorem upto_ne (m : ℕ) : (upto m).Nonempty :=
  ⟨0,Finset.mem_range.mpr (Nat.zero_lt_succ _)⟩

def worst (m : ℕ) (E : ℕ → Set ArrayEnv) (ω : ArrayEnv) : ℕ :=
  (upto m).sup' (upto_ne m) fun l => if ω ∈ E l then l+1 else 0

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {m l : ℕ} {A : ℝ} {D : Set Site}
    {ω : ArrayEnv} {E : ℕ → Set ArrayEnv}

theorem pass (hl : l ≤ m) (hw : worst m E ω ≤ l) : ω ∉ E l := by
  intro he
  have hh := (Finset.le_sup' (fun k => if ω ∈ E k then k+1 else 0)
    (show l ∈ upto m from Finset.mem_range.mpr (Nat.lt_succ_of_le hl))).trans hw
  simp [he] at hh

theorem worst_eq (m : ℕ) (E : ℕ → Set ArrayEnv) (ω : ArrayEnv) :
    worst m E ω = 0 ∨ ∃ l ≤ m, ω ∈ E l ∧ worst m E ω = l+1 := by
  obtain ⟨l,hl,he⟩ := Finset.exists_mem_eq_sup' (upto_ne m)
    (fun k => if ω ∈ E k then k+1 else 0)
  by_cases h : ω ∈ E l
  · exact Or.inr ⟨l,Nat.le_of_lt_succ (Finset.mem_range.mp hl),h,he.trans (ite_eq_left h)⟩
  exact Or.inl (he.trans (ite_eq_right h))

theorem worst_cost (hA : 0 < A)
    (he : ∀ l ≤ m, Reads D (E l))
    (hzero : E 0 = ∅)
    (ht : ∀ l ≤ m, (iid μ).real (E l) ≤ 2*exp (-(2*(A+1))*l)) :
    Cost μ D A (worst m E) := by
  constructor
  · refine ⟨m+2,fun ω => ?_⟩
    rcases worst_eq m E ω with h|⟨l,hl,_,h⟩ <;> omega
  · convert Finset.measurable_sup' (upto_ne m)
      (f:=fun l ω => if ω ∈ E l then l+1 else 0) (fun l hl =>
      Measurable.ite (he l (Nat.le_of_lt_succ (Finset.mem_range.mp hl))).1
        measurable_const measurable_const) using 1
    ext ω
    simp only [worst,Finset.sup'_apply]
  · intro ω η h
    unfold worst
    refine Finset.sup'_congr (upto_ne m) rfl ?_
    intro l hl
    rw [(he l (Nat.le_of_lt_succ (Finset.mem_range.mp hl))).2 ω η h]
  intro k
  cases k with
  | zero =>
    simp only [Nat.cast_zero,mul_zero,exp_zero,mul_one]
    exact measureReal_le_one.trans (by norm_num)
  | succ k =>
    by_cases hk : 1 ≤ k ∧ k ≤ m
    · have hs : {ω | worst m E ω = k+1} ⊆ E k := by
        intro ω hh
        change worst m E ω = k+1 at hh
        rcases worst_eq m E ω with h|⟨l,_,hl,h⟩
        · omega
        rwa [show k = l by omega]
      refine (measureReal_mono hs (measure_ne_top _ _)).trans ((ht k hk.2).trans ?_)
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      rw [exp_le_exp,Nat.cast_succ]
      have h₁ : 1 ≤ (k:ℝ) := by exact_mod_cast hk.1
      nlinarith
    have hs : {ω | worst m E ω = k+1} = ∅ := by
      refine eq_empty_of_forall_notMem fun ω hh => ?_
      change worst m E ω = k+1 at hh
      rcases worst_eq m E ω with h|⟨l,hl,hl',h⟩
      · omega
      have : l = 0 := by omega
      simp [this,hzero] at hl'
    rw [hs,measureReal_empty]
    positivity

end LPP.Annulus
