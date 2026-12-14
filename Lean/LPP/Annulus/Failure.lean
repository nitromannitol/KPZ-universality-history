module

public import LPP.Annulus.Decay
public import LPP.Annulus.Group
public import LPP.Annulus.Worst
public import LPP.SeparationPosition.Exceptions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A local random cutoff for the simultaneous slope tests, p. 111 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Frequency Contact
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α c C : ℝ} {j₀ : ℕ}

def failure (Ξ : Tilts μ p α j₀ c C) (M J : ℝ) (e t i : ℤ) (m l : ℕ) : Set ArrayEnv :=
  let j := m-l
  if h : M ≤ (l:ℝ) ∧ l ≤ m ∧ j ∈ records μ p α ∧ j₀ ≤ j then
    let F := fun (σ : ℝ) (hσ : |σ| = 1) =>
      let g := Ξ j h.2.2.1 h.2.2.2 σ hσ
      (mesh (fraction (ρ μ p)) e t i (2^m) σ (g.q l) (g.d l)
        ((2:ℝ)^(J*l)*W μ p m))ᶜ
    F 1 abs_one ∪ F (-1) (by norm_num)
  else ∅

def cost (Ξ : Tilts μ p α j₀ c C) (M J : ℝ) (e t i : ℤ) (m : ℕ) :=
  worst m (failure Ξ M J e t i m)

variable {Ξ : Tilts μ p α j₀ c C} {e t i : ℤ} {M J : ℝ}

theorem reads_failure (Ξ : Tilts μ p α j₀ c C) (M J : ℝ) (e t i : ℤ) (m l : ℕ) :
    Reads (sites e t m) (failure Ξ M J e t i m l) := by
  unfold failure
  dsimp only
  split
  · have hu {S : Set Site} {F G : Set ArrayEnv} (hf : Reads S F) (hg : Reads S G) :
        Reads S (Fᶜ ∪ Gᶜ) :=
      ⟨hf.1.compl.union hg.1.compl,fun ω η he =>
        or_congr (not_congr (hf.2 ω η he)) (not_congr (hg.2 ω η he))⟩
    exact hu (reads_mesh ..) (reads_mesh ..)
  exact ⟨MeasurableSet.empty,fun _ _ _ => Iff.rfl⟩

def lost (Ξ : Tilts μ p α j₀ c C) (M J ξ : ℝ) (e t i : ℤ) (N n : ℕ)
    (ω : ArrayEnv) : Finset ℕ :=
  badTests (fun m => max M (cost Ξ M J e t i m ω:ℝ)) M ξ N n

theorem all_tests (he : |e| = 1) {ω : ArrayEnv} {N n r : ℕ} {ξ : ℝ}
    (hr : r ≤ N) (h : r ∉ lost Ξ M J ξ e t i N n ω) :
    AllTests Ξ (fraction (ρ μ p)) e t i n r M ξ J ω := by
  refine retained_tests hr h ?_
  intro m hm j hj hj' hj₀ σ hσ hlag
  obtain ⟨hM,hk⟩ := max_le_iff.mp hlag
  have hjm : j ≤ m := by
    have : (j:ℝ) ≤ m := by linarith only [hk,Nat.cast_nonneg (α:=ℝ) (cost Ξ M J e t i m ω)]
    exact_mod_cast this
  rw [← Nat.cast_sub hjm] at hM hk ⊢
  have hn := pass (E:=failure Ξ M J e t i m) (ω:=ω)
    (Nat.sub_le m j) (Nat.cast_le (α:=ℝ) |>.mp hk)
  generalize hl : m-j = l at hn hM ⊢
  have heq : j = m-l := by omega
  have hl' : l ≤ m := by omega
  subst j
  unfold failure at hn
  dsimp only at hn
  rw [dite_eq_left ⟨hM,hl',hj',hj₀⟩] at hn
  apply tests he hσ
  rcases (abs_eq (show (0:ℝ) ≤ 1 by norm_num)).mp hσ with rfl | rfl
  · exact not_not.mp fun hh => hn (Or.inl hh)
  exact not_not.mp fun hh => hn (Or.inr hh)

end LPP.Annulus
