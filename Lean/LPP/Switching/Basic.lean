module

public import LPP.EdgeTests.Comparison
import Mathlib.Tactic.Linarith

/-! # A finite switching grid for Lemma 14.3 -/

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

structure Grid (S : Finset ℝ) (r a b : ℝ) where
  N : ℕ
  t : ℕ → ↥S
  pos : 0 < N
  left : (t 0 : ℝ) = a
  right : (t N : ℝ) = b
  step : ∀ i, i < N → (t i : ℝ) < t (i+1) ∧ (t (i+1) : ℝ) ≤ t i + 4*r
  full : ∀ i, i+1 < N → (t (i+1) : ℝ) = t i + 4*r
  before : ∀ i, i ≤ N → (t i : ℝ)-4*r ∈ S
  after : ∀ i, i ≤ N → (t i : ℝ)+4*r ∈ S

namespace Grid
variable (g : Grid S r a b)

theorem mono {i j : ℕ} (hij : i ≤ j) (hj : j ≤ g.N) : (g.t i : ℝ) ≤ g.t j := by
  induction hij with
  | refl => exact le_rfl
  | step h ih => exact (ih (by omega)).trans (g.step _ hj).1.le

theorem mem {i : ℕ} (hi : i ≤ g.N) : (g.t i : ℝ) ∈ Icc a b :=
  ⟨g.left.symm.le.trans (g.mono (Nat.zero_le i) hi), (g.mono hi le_rfl).trans g.right.le⟩

def sites (i j : ℕ) : Finset ↥S :=
  Finset.univ.filter fun t => (t:ℝ) ∈ Icc (g.t i:ℝ) (g.t j:ℝ)

@[simp] theorem mem_sites {i j : ℕ} {t : S} : t ∈ g.sites i j ↔
    (t:ℝ) ∈ Icc (g.t i:ℝ) (g.t j:ℝ) := by simp [sites]

theorem window (hr : 1 ≤ r) {i j : ℕ} (hij : i ≤ j) (hj : j ≤ g.N) :
    Window r (g.sites i j) ⟨_,g.before i (hij.trans hj)⟩ (g.t i) (g.t j) ⟨_,g.after j hj⟩ :=
  ⟨hr,(g.mem_sites).mpr ⟨le_rfl,g.mono hij hj⟩,(g.mem_sites).mpr ⟨g.mono hij hj,le_rfl⟩,
    fun _ ht => g.mem_sites.mp ht,rfl,rfl⟩

end Grid

end LPP.Switching
