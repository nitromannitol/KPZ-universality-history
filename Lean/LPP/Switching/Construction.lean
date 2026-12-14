module

public import LPP.Switching.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A switching grid with polynomially many centers, p. 163 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family)
open LocalChange (joint)

variable {h r ε a b Δ C c : ℝ} {hh : 0 < h} {S O : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

theorem grid_exists (hab : a < b) (hr : 1 ≤ r) (O : Finset ℝ) :
    ∃ (S : Finset ℝ) (g : Grid S r a b), O ⊆ S ∧
      (g.N:ℝ) ≤ b-a+1 ∧ (S.card:ℝ) ≤ O.card + 3*(b-a+2) := by
  let N := ⌈(b-a)/(4*r)⌉₊
  have h₀ : 0 < 4*r := by linarith
  have hn : 0 < N := Nat.ceil_pos.mpr (div_pos (sub_pos.mpr hab) h₀)
  have hn' : (N:ℝ) ≤ b-a+1 :=
    (Nat.ceil_lt_add_one (div_nonneg (sub_nonneg.mpr hab.le) h₀.le)).le.trans
      (add_le_add_left (div_le_self (sub_nonneg.mpr hab.le) (by linarith : 1 ≤ 4*r)) _)
  let u (i : ℕ) := min b (a+i*(4*r))
  have hi {i : ℕ} (h : i < N) : a+i*(4*r) < b := by
    linarith only [(lt_div_iff₀ h₀).mp (Nat.lt_ceil.mp h)]
  have hl {i : ℕ} (h : i < N) : u i = a+i*(4*r) := min_eq_right (hi h).le
  have hu {i : ℕ} (h : N ≤ i) : u i = b := by
    refine min_eq_left ?_
    have hle : (b-a)/(4*r) ≤ (i:ℝ) := (Nat.le_ceil _).trans (Nat.cast_le.mpr h)
    linarith only [(div_le_iff₀ h₀).mp hle]
  let T := (Finset.range (N+1)).image u
  have hm (i : ℕ) : u i ∈ T := by
    rcases le_total i N with h|h
    · exact Finset.mem_image.mpr ⟨i,Finset.mem_range.mpr (by omega),rfl⟩
    exact Finset.mem_image.mpr ⟨N,Finset.mem_range.mpr (by omega),(hu le_rfl).trans (hu h).symm⟩
  let S := O ∪ (T ∪ (T.image (· - 4*r) ∪ T.image (· + 4*r)))
  let t (i : ℕ) : S := ⟨u i,Finset.mem_union_right _ (Finset.mem_union_left _ (hm i))⟩
  have ht : T.card ≤ N+1 := Finset.card_image_le.trans_eq (Finset.card_range _)
  have hs : S.card ≤ O.card + ((N+1)+((N+1)+(N+1))) := by
    refine (Finset.card_union_le ..).trans (Nat.add_le_add_left ?_ _)
    exact (Finset.card_union_le ..).trans (Nat.add_le_add ht
      ((Finset.card_union_le ..).trans (Nat.add_le_add (Finset.card_image_le.trans ht)
        (Finset.card_image_le.trans ht))))
  refine ⟨S,⟨N,t,hn,?_,hu le_rfl,?_,?_,?_,?_⟩,Finset.subset_union_left,hn',?_⟩
  · change u 0 = _
    rw [hl hn]
    simp
  · intro i h
    change u i < u (i+1) ∧ u (i+1) ≤ u i + 4*r
    rw [hl h]
    simp only [u,Nat.cast_add,Nat.cast_one]
    exact ⟨lt_min (hi h) (by linarith), (min_le_right _ _).trans_eq (by ring)⟩
  · intro i h
    change u (i+1) = u i + 4*r
    rw [hl h,hl (by omega : i < N)]
    push_cast
    ring
  · intro i _
    exact Finset.mem_union_right _ (Finset.mem_union_right _
      (Finset.mem_union_left _ (Finset.mem_image_of_mem _ (hm i))))
  · intro i _
    exact Finset.mem_union_right _ (Finset.mem_union_right _
      (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (hm i))))
  have hsc := Nat.cast_le (α:=ℝ) |>.mpr hs
  push_cast at hsc
  linarith only [hsc,hn']

end LPP.Switching
