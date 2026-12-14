module

public import LPP.BoxChecks.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Every tested layer outside the box is visible in the report -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.BoxChecks
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers Priced RewardTubes ReportGrid
open ReportAges Reports ReportLaw BoundaryData
open BoundaryTest (grid)
open Profile (Realization)
open SeparationLaw (Source Sample point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b₀ γ₀ C B η ε L ℓ K : ℝ}
    {J l : ℕ → ℕ} {D : ℕ → ℝ} {i k n : ℕ} {g u : Grid} {c : Cell} {σ : State}

variable {α γ ζ : ℝ} {m : ℕ} {P Q : Finset ℕ}

theorem scale (hn : 2^16 ≤ n) (hγ : γ ≤ 1)
    (hb : Bands μ p α γ ζ (Nat.log 2 n) m P Q) (hi : i ∈ P ∪ Q) :
    128*(grid μ p J l D i).T ≤ (n:ℤ) ∧ i ≤ Nat.log 2 n := by
  let N := Nat.log 2 n
  have hN : 16 ≤ N := Nat.le_log_of_pow_le (by decide) hn
  have hu (j : ℕ) (hj : j ∈ P) : 2*j ≤ N := by
    have he : (2:ℝ)*j ≤ N := by
      have ht : (j:ℝ) ≤ 9*γ/20*N := (hb.high j hj).2
      linarith only [ht,mul_le_mul_of_nonneg_right hγ (Nat.cast_nonneg N : (0:ℝ) ≤ N),
        (Nat.cast_nonneg N : (0:ℝ) ≤ N)]
    exact_mod_cast he
  have hh : 2*i ≤ N := by
    rcases Finset.mem_union.mp hi with he|he
    · exact hu _ he
    obtain ⟨j,hj⟩ := hb.principal
    have hc := hb.cross i he j hj
    have h := hu j hj
    omega
  refine ⟨?_,by change i ≤ N; omega⟩
  have hp := (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 7+i ≤ N)).trans
    (Nat.pow_log_le_self 2 (by omega : n ≠ 0))
  rw [pow_add] at hp
  change 128*(2:ℤ)^i ≤ n
  exact_mod_cast hp

theorem visible {o : Source} (hn : 2 ≤ n) (hK : 1 ≤ K)
    (hu : u.Valid) (ht : 16*u.T ≤ (n:ℤ)) (ho : kept u n K o)
    (hg : g.Valid) (hs : 128*g.T ≤ (n:ℤ)) :
    let c := g.locate (point o)
    layers (g.tc c-8*g.T) (g.tc c+8*g.T) ⊆ layers (-startAge n K) 0 := by
  obtain ⟨z,hz,he⟩ := Grid.mem_retained.mp ho
  obtain ⟨h₁,h₂,-⟩ := Grid.mem_rectangle.mp hz
  have ha := abs_le.mp (hu.s_le_T he)
  have hb := abs_le.mp (hu.s_le_T (u.mem_locate (point o)))
  have hc := abs_le.mp (hg.s_le_T (g.mem_locate (point o)))
  unfold Grid.s at ha hb hc
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hm : n ≤ ⌊(n:ℝ)^K⌋₊ := by
    simpa using floor_power (m := 1) (n := n) (K := K) (by omega) (by simpa using hK)
  have hh : 2*(⌊(n:ℝ)^K⌋₊:ℤ) ≤ startAge n K := by
    have ha : (2:ℝ)*⌊(n:ℝ)^K⌋₊ ≤ (n:ℝ)^(K+4) := by
      rw [Real.rpow_add (by positivity),mul_comm ((n:ℝ)^K)]
      have h₄ : (2:ℝ) ≤ (n:ℝ)^(4:ℝ) := hn'.trans
        (Real.self_le_rpow_of_one_le (by linarith only [hn']) (by norm_num))
      exact mul_le_mul h₄ (Nat.floor_le (by positivity)) (by positivity) (by positivity)
    exact_mod_cast ha.trans (Int.le_ceil _)
  intro c a h
  obtain ⟨hl,hr⟩ := h
  dsimp [c] at hl hr
  exact ⟨by omega,by omega⟩

theorem fresh_report {o : Source} (hn : 2 ≤ n) (hK : 1 ≤ K)
    (hu : u.Valid) (ht : 16*u.T ≤ (n:ℤ)) (ho : kept u n K o)
    (hg : (grid μ p J l D i).Valid) (hs : 128*(grid μ p J l D i).T ≤ (n:ℤ)) :
    let g := grid μ p J l D i
    let c := g.locate (point o)
    (report (-startAge n K) g c σ).2 ∈ fresh μ p b₀ γ₀ C B η J l D i c ↔
      halfTurn 0 (weights σ) ∈ fresh μ p b₀ γ₀ C B η J l D i c := by
  intro g c
  apply reads_fresh.2
  intro a ha
  have h : a ∈ layers (-startAge n K) 0 \ g.box c :=
    ⟨visible hn hK hu ht ho hg hs ha.1,ha.2⟩
  simp only [report,expose,splice,h,ite_true,actual]

end LPP.BoxChecks
