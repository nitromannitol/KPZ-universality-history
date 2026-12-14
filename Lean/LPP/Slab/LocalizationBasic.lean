module

public import LPP.Slab.RowsSigned
public import LPP.Tube.Deviation
import Mathlib.Tactic.Ring

/-!
# The first entrance of every recovering path, Lemma 6.3

The quantifier over paths allows both choices at ties. A time k is no
later than first entrance precisely when every time strictly before k has
height less than m. The terminal vertex of the counted piece is one step
below the entrance, in the same column.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Stationary Directional Shape LowerTail Tube

/-- Simultaneous control up to and including first entrance into row m. -/
def Localized (p q ρ : ℝ) (m j : ℤ) (A : ℝ) (w : ℕ) (z : ℝ) (s : State) : Prop :=
  |centered p q 0 (j,m) s| / A ≤ z ∧
    ∀ γ : ℕ → Site, RecoveringPath s γ → γ 0 = 0 →
      ∀ k : ℕ, (∀ i < k, (γ i).2 < m) → |((γ k).1 : ℝ) - ρ * (γ k).2| / w ≤ z

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p q ρ z Z A : ℝ} {m j : ℤ}
  {w : ℕ} {s : State} {γ : ℕ → Site}

theorem Localized.mono (h : Localized p q ρ m j A w z s) (hz : z ≤ Z) :
    Localized p q ρ m j A w Z s :=
  ⟨h.1.trans hz, fun γ hγ h₀ k hk => (h.2 γ hγ h₀ k hk).trans hz⟩

/-- Keep the intermediate vertices when taking a finite prefix. -/
theorem recovering_prefix_visits (hγ : RecoveringPath s γ) (n : ℕ) :
    ∃ a : Path (γ 0) (γ n), a.departure (weights s) = increment s (γ 0) (γ n) ∧
      ∀ i ≤ n, a.Visits (γ i) := by
  induction n with
  | zero =>
    refine ⟨Path.nil _, (sub_self _).symm, ?_⟩
    intro i hi
    rw [Nat.eq_zero_of_le_zero hi]
    exact Path.visits_start _
  | succ n ih =>
    obtain ⟨a,ha,hv⟩ := ih
    let b := Path.cons (hγ n).1 (Path.nil _)
    refine ⟨a.append b, ?_, ?_⟩
    · unfold b
      rw [Path.departure_append, Path.departure_cons, Path.departure_nil, add_zero,
        ha, ← (hγ n).2, increment_add]
    · intro i hi
      rcases hi.eq_or_lt with rfl | hi
      · exact Path.visits_end _
      obtain ⟨l,r,he⟩ := hv _ (Nat.le_of_lt_succ hi)
      rw [he]
      exact ⟨l,r.append b,Path.append_assoc ..⟩

/-- The piece counted in (3.17) recovers the centered increment through
the last north step. There is no need to select a measurable recovering path. -/
theorem recovering_entrance_piece (hs : DirectedState μ p s) (hm : 0 < m)
    (hγ : RecoveringPath s γ) (h₀ : γ 0 = 0) (q : ℝ) :
    ∃ (n : ℕ) (y : ℤ), γ (n+1) = (y,m) ∧ (∀ i < n+1, (γ i).2 < m) ∧
      ∃ a : Path 0 (y,m-1), a.rowScore (weights s) p q = centered p q 0 (y,m) s ∧
        ∀ i ≤ n, a.Visits (γ i) := by
  obtain ⟨u,hu⟩ := hγ.exists_direction
  have hr := reaches_row hu (hs.2 γ hγ u hu).1 m
  let N := firstWitness (fun n => m ≤ (γ n).2)
  have ht : m ≤ (γ N).2 := firstWitness_spec hr
  have hlt (i : ℕ) (hi : i < N) : (γ i).2 < m :=
    lt_of_not_ge fun he => hi.not_ge (firstWitness_le (P := fun n => m ≤ (γ n).2) he)
  cases hN : N with
  | zero =>
    rw [hN,h₀] at ht
    exact False.elim (hm.not_ge ht)
  | succ n =>
    rw [hN] at ht hlt
    have hprev := hlt n (Nat.lt_succ_self _)
    have hv : γ (n+1) = north (γ n) := by
      rcases (hγ n).1 with he | he
      · rw [he] at ht
        exact False.elim (hprev.not_ge ht)
      exact he
    rw [hv] at ht
    change m ≤ (γ n).2 + 1 at ht
    let y := (γ n).1
    have hl : γ n = (y,m-1) := Prod.ext rfl (by dsimp; omega)
    have hh : γ (n+1) = (y,m) := by rw [hv,hl]; simp [north]
    refine ⟨n,y,hh,hlt,?_⟩
    have hp := recovering_prefix_visits hγ n
    have he := (hγ n).2
    rw [h₀,hl] at hp
    rw [hl,hh] at he
    obtain ⟨a,ha,hv⟩ := hp
    refine ⟨a,?_,hv⟩
    rw [Path.rowScore,ha,← he,increment_add,centered]
    simp
    ring

end LPP.Slab
