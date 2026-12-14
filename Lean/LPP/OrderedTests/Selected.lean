module

public import LPP.OrderedTests.Overlap
public import LPP.OverlapLemma.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The common set of principal trial reports in Lemma 10.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.OrderedTests
open ReportGrid ReportRadius Reports ReportAges ReportRatio Frequency Stationary
open Passing
open SeparationLaw (Sample)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ}
    {P : Finset ℕ} {G : ℕ → Grid} {V : ℕ → Set Report}
    {i k : ℕ} {ε M d U B : ℝ}

open OverlapLemma ReportCoupling Refinements

variable {p C ζ : ℝ} {s : Principal} {f : Fine} {w : Design}
    {n : ℕ} {T : Model μ → ℕ → Set Report}

/-- A comparison uses the same root and the same sequence of grids
for both terminal separations. -/
structure Uses (x : Model μ) (p C : ℝ) (n : ℕ) (s : Principal) (f : Fine)
    (w : Design) : Prop extends Applies x p C n s.K s.b where
  root : x.root = sequence μ p s f w 0

theorem ready (h : Selected μ p C n ε ζ s f w) (hx : Uses x p C n s f w)
    (i : ℕ) (hi : i < w.P.card) : x.Ready (sequence μ p s f w i) := by
  have hm := Finset.mem_union_left w.Q (level_mem hi)
  refine ⟨h.levels.valid _ hm,?_⟩
  rw [hx.root]
  exact h.levels.refines _ hm

theorem nested (h : Selected μ p C n ε ζ s f w)
    {i k : ℕ} (hk : k < w.P.card) (hi : i < k) :
    (sequence μ p s f w k).Nested (sequence μ p s f w i) :=
  h.levels.hierarchy.nested_at _ hk hi

structure Tests (μ : Measure ℝ) [IsProbabilityMeasure μ] (p C : ℝ) (n : ℕ)
    (ε : ℝ) (s : Principal) (f : Fine) (w : Design) (T : Model μ → ℕ → Set Report) :
    Prop where
  measurable : ∀ {x : Model μ}, Uses x p C n s f w →
    ∀ i < w.P.card, MeasurableSet (T x i)
  plain : ∀ {x : Model μ}, Uses x p C n s f w →
    ∀ i < w.P.card, ∀ y ∈ T x i, y.1.1 = false
  frequency : ∀ {x : Model μ}, Uses x p C n s f w →
    let G := sequence μ p s f w
    (x.r.ν : Measure State).real (many w.P.card (fun i => x.obs (G i)) (T x) ε) ≤
      (s.A+s.M)*(n:ℝ)^(-(10:ℝ))+s.H*(n:ℝ)^(-s.τ)
  shared : ∀ {x x' : Model μ}, Uses x p C n s f w → Uses x' p C n s f w →
    ∀ i, i+s.lag < w.P.card → ∀ y ∈ T x i, ∀ y' ∈ T x' i,
    let G := sequence μ p s f w
    ∃ π : Measure Pair,
      π ≤ (step x (G i) (G (i+s.lag)) y).map (x.pair (G (i+s.lag))) ∧
      π ≤ (step x' (G i) (G (i+s.lag)) y').map (x'.pair (G (i+s.lag))) ∧
      ENNReal.ofReal s.d / ENNReal.ofReal (2*s.U) ≤ π univ

/-- One set of tests for every admissible separation. The shared mass
is pointwise on these sets, so no absolute continuity qualifier is needed. -/
theorem selected_tests (h : Selected μ p C n ε ζ s f w) :
    ∃ T : Model μ → ℕ → Set Report, Tests μ p C n (2*ε) s f w T := by
  obtain ⟨E,hE,hsh⟩ := h.first
  let G := gridsAt μ p s f w
  refine ⟨fun x => eligible x G w.P (E x) (2*s.U),?_,?_,?_,?_⟩
  · intro x hx i hi
    exact measurable_eligible (hE x hx.toApplies) _ hi
  · intro x hx i hi y hy
    exact hy.1.2.1
  · intro x hx
    have hf := (h.ages x hx.toApplies).1
    have hu := h.upper x hx.toApplies
    rw [← hx.size,← hx.cutoff] at hf
    have hu' : (x.r.ν : Measure State).real
        (ReportMartingale.highDensity μ x.r.p w.P (sequence μ p s f w)
          x.n x.k x.K x.ℓ s.U ε) ≤ s.H*(x.n:ℝ)^(-s.τ) := by
      rw [hx.speed,hx.size,hx.cutoff,hx.bin]
      exact hu
    have hh := eligible_probability (hE x hx.toApplies) s.upper.le hx.root (ready h hx) hf hu'
    rw [← add_mul,hx.size] at hh
    exact hh
  intro x x' hx hx' i hi y hy y' hy'
  have hi' : i < w.P.card := by omega
  have hs := hsh h.levels.principal
  obtain ⟨ht,hw⟩ := h.lag i hi
  have hℓ : x.ℓ ≤ F μ p (level w.P i) :=
    hx.bin.trans_le (h.levels.cost _ (Finset.mem_union_left _ (level_mem hi')))
  exact overlap (k := i+s.lag) hs s.lower hx.speed hx'.speed
    (hE x hx.toApplies) (hE x' hx'.toApplies) (hx'.bin.trans hx.bin.symm) hi' hℓ
    (ready h hx _ hi').1 (ready h hx _ hi).1 (nested h hi
      (by have := s.separation; omega : i < i+s.lag)) ht hw hy hy'

end LPP.OrderedTests

