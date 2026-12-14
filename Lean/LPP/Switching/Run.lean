module

public import LPP.Switching.Basic
import Mathlib.Tactic.Linarith

/-! # The two-profile test and its first skipped interval -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped Classical ENNReal

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family Coupled zones)
open LocalChange (joint)

variable {h r ε a b Δ : ℝ} {hh : 0 < h} {S : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

/-- The value `true` denotes an output stretch. -/
abbrev Profiles (S : Finset ℝ) := Bool → ↥S → ℝ

def margin (L U : ℝ → ℝ) (e : Bool) (t y : ℝ) :=
  if e then y - L t else U t - y

def passes (L U : ℝ → ℝ) (e : Bool) (t y : ℝ) : Prop :=
  if e then y ≤ U t else L t ≤ y

def levels (hh : 0 < h) (r u z : ℝ) (w : Sample S) : Profiles S :=
  fun e i => B w i - B w u + z + (if e then d hh r i w else 0)

namespace Grid
variable (g : Grid S r a b)
    {O : Finset ℝ} {L U : ℝ → ℝ}

def keep (L U : ℝ → ℝ) (i : ℕ) (e : Bool) (X : ↥S → ℝ) : Prop :=
  8*r < margin L U e (g.t i) (X (g.t i))

def check (O : Finset ℝ) (L U : ℝ → ℝ) (i : ℕ) (e : Bool) (X : ↥S → ℝ) : Prop :=
  ∀ t ∈ g.sites i (i+1), (t:ℝ) ∈ O → passes L U e t (X t)

def run (O : Finset ℝ) (L U : ℝ → ℝ) : ℕ → ℕ → Bool → Profiles S → Prop
  | 0, _, _, _ => True
  | n+1, i, e, X =>
    if g.keep L U i e (X e) then
      g.check O L U i e (X e) ∧ run O L U n (i+1) e X
    else run O L U n (i+1) (!e) X

def accepted (hh : 0 < h) (O : Finset ℝ) (L U : ℝ → ℝ) (z : ℝ) : Set (Sample S) :=
  {w | g.run O L U g.N 0 (decide (10*r ≤ z - L a)) (levels hh r (a-4*r) z w)}

def first (O : Finset ℝ) (L U : ℝ → ℝ) (i j : ℕ) (e : Bool) (X : ↥S → ℝ) : Prop :=
  (∀ k, i ≤ k → k < j → g.keep L U k e X ∧ g.check O L U k e X) ∧
  (j < g.N → ¬ g.keep L U j e X)

theorem first_unique {i j k : ℕ} {e : Bool} {X : ↥S → ℝ}
    (hj : j ≤ g.N) (hk : k ≤ g.N)
    (hp : g.first O L U i j e X) (hq : g.first O L U i k e X)
    (hij : i ≤ j) (hik : i ≤ k) : j = k := by
  rcases lt_trichotomy j k with h|h|h
  · exact False.elim (hp.2 (h.trans_le hk) (hq.1 _ hij h).1)
  · exact h
  exact False.elim (hq.2 (h.trans_le hj) (hp.1 _ hik h).1)

theorem run_iff (O : Finset ℝ) (L U : ℝ → ℝ) (i : ℕ) (hi : i ≤ g.N)
    (e : Bool) (X : Profiles S) :
    g.run O L U (g.N-i) i e X ↔ ∃ j ∈ Finset.Icc i g.N,
      g.first O L U i j e (X e) ∧ g.run O L U (g.N-(j+1)) (j+1) (!e) X := by
  induction hi using Nat.decreasingInduction with
  | self =>
    simp [run,first]
    intros
    omega
  | of_succ i hi ih =>
    rw [show g.N-i = g.N-(i+1)+1 by omega, run]
    by_cases hk : g.keep L U i e (X e)
    · rw [ite_eq_left hk,ih]
      constructor
      · rintro ⟨hc,j,hj,⟨hp,hq⟩,hr⟩
        obtain ⟨h₁,h₂⟩ := Finset.mem_Icc.mp hj
        refine ⟨j,Finset.mem_Icc.mpr ⟨by omega,h₂⟩,⟨?_,hq⟩,hr⟩
        intro k hk' hkj
        rcases eq_or_lt_of_le hk' with rfl|h
        · exact ⟨hk,hc⟩
        exact hp k h hkj
      rintro ⟨j,hj,⟨hp,hq⟩,hr⟩
      obtain ⟨h₁,h₂⟩ := Finset.mem_Icc.mp hj
      have hij : i < j := h₁.lt_of_ne fun he => by subst j; exact hq hi hk
      exact ⟨(hp _ le_rfl hij).2,j,Finset.mem_Icc.mpr ⟨hij,h₂⟩,
        ⟨fun k hk' => hp k (by omega),hq⟩,hr⟩
    rw [ite_eq_right hk]
    constructor
    · exact fun hr => ⟨i,Finset.mem_Icc.mpr ⟨le_rfl,by omega⟩,
        ⟨fun _ h₁ h₂ => False.elim (by omega),fun _ => hk⟩,hr⟩
    rintro ⟨j,hj,⟨hp,_⟩,hr⟩
    rcases eq_or_lt_of_le (Finset.mem_Icc.mp hj).1 with rfl|h
    · exact hr
    exact (hk (hp i le_rfl h).1).elim

end Grid

end LPP.Switching
