module

public import LPP.Switching.Transfer
import Mathlib.Tactic.Linarith

/-! # Independent increments and kernels at each candidate switch -/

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

namespace Grid
variable (g : Grid S r a b)
    {O : Finset ℝ} {L U : ℝ → ℝ}

def earlierSites (S : Finset ℝ) (v : ℝ) : Set ↥S := {t | (t:ℝ) ≤ v}

theorem cut_independent (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q) (hr : 1 ≤ r)
    {u v w : ℝ} (hu : u ≤ v) (hw : v ≤ w) :
    IndepFun (piece u v (earlierSites S v)) (piece v w (laterSites S r v)) (joint W Q) := by
  have hd : Disjoint (zones r (earlierSites S v)) (zones r (laterSites S r v)) := by
    apply Set.disjoint_left.mpr
    intro t ht ht'
    obtain ⟨i,hi,h₁⟩ := mem_iUnion₂.mp ht
    obtain ⟨j,hj,h₂⟩ := mem_iUnion₂.mp ht'
    change (i:ℝ) ≤ v at hi
    change v+4*r ≤ (j:ℝ) at hj
    linarith only [h₁.2,h₂.1,hi,hj,hr]
  let l : Bool → ℝ := fun e => if e then v else u
  let t : Bool → ℝ := fun e => if e then w else v
  let G : Bool → Set ↥S := fun e => if e then laterSites S r v else earlierSites S v
  have hb (e : Bool) : l e ≤ t e := by cases e; exact hu; exact hw
  have hs : Pairwise fun i j => t i ≤ l j ∨ t j ≤ l i := by
    intro i j hne
    cases i <;> cases j <;> first | exact (hne rfl).elim | exact Or.inl le_rfl | exact Or.inr le_rfl
  have hg : Pairwise fun i j => Disjoint (zones r (G i)) (zones r (G j)) := by
    intro i j hne
    cases i <;> cases j <;> first | exact (hne rfl).elim | exact hd | exact hd.symm
  exact (independent_pieces hW hQ hb hs G hg).indepFun (show false ≠ true by decide)

theorem cut_bounds (hr : 1 ≤ r) {i j : ℕ} (_hij : i ≤ j) (hj : j ≤ g.N)
    {e : Bool} {u : ℝ} (hu : g.Starts i e u) :
    u ≤ (g.t i:ℝ) ∧ (g.t j:ℝ) ≤ g.endpoint j e ∧ g.endpoint j e ≤ b+4*r := by
  have h := (g.mem hj).2
  cases e <;> simp [Starts,endpoint] at hu ⊢ <;> constructor <;>
    first | linarith | constructor <;> linarith

theorem feed_piece (hh : 0 < h) (hr : 1 ≤ r) {i j : ℕ} (hij : i ≤ j) (hj : j ≤ g.N)
    {e : Bool} {u : ℝ} (hu : g.Starts i e u) (z : ℝ) (w : Sample S) :
    g.feed hh i j e u z (piece u (g.endpoint j e) (earlierSites S (g.endpoint j e)) w) =
      g.feed hh i j e u z w := by
  obtain ⟨h₁,h₂,_⟩ := g.cut_bounds hr hij hj hu
  have h₃ := (h₁.trans (g.mono hij hj)).trans h₂
  have hB (t : ℝ) (ht : t ∈ Icc u (g.endpoint j e)) :=
    piece_B (earlierSites S (g.endpoint j e)) ht (show u ∈ Icc u _ from ⟨le_rfl,h₃⟩) w
  apply Prod.ext
  · funext t
    by_cases ht : t ∈ g.sites i j
    swap
    · simp only [feed,ite_eq_right ht]
    obtain ⟨hl,hh'⟩ := g.mem_sites.mp ht
    have h := hB t ⟨h₁.trans hl,hh'.trans h₂⟩
    simp only [feed,ite_eq_left ht,levels,h]
    cases e
    · rfl
    have hd := piece_d hh (show 0 ≤ r by linarith)
      (show t ∈ earlierSites S (g.endpoint j true) from hh'.trans h₂)
      (show u ≤ (t:ℝ)-r/2 by simp [Starts] at hu; linarith)
      (show (t:ℝ)+r/2 ≤ g.endpoint j true by simp [endpoint]; linarith) w
    simp only [hd]
  simp only [feed,hB _ ⟨h₃,le_rfl⟩]

end Grid

end LPP.Switching
