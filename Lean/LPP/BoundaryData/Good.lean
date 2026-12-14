module

public import LPP.BoundaryData.Bounds
public import LPP.BoundaryData.Terminal
public import LPP.BoundaryData.AttainExterior
import Mathlib.Tactic.Linarith

/-! # The boundary test on old report data -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

variable [IsProbabilityMeasure μ] {σ : State} {g : Grid} {c : Cell}
    {n k : ℕ} {d b Y B A L C γ b₀ z₀ ℓ : ℝ} {sel : Option Site}

/-- Test on the old realization. All options use the same reference P₀
and the same pair of terminal heights. -/
structure Good (μ : Measure ℝ) (sel : Option Site) (z : Data) (t₀ : ℤ) (k : ℕ)
    (g : Grid) (c : Cell) (d b A L D z₀ ℓ : ℝ) : Prop where
  candidate : Candidate g c sel
  first : |g.X c (vertex (future μ sel z t₀ 0) (g.top c))| ≤ L
  last : |g.X c (vertex (future μ sel z t₀ k) (g.top c))| ≤ L
  slack : StrictCut.DataSlack (g.top c) k (future μ sel z t₀ 0 (g.top c))
    (future μ sel z t₀ k (g.top c)) z₀ ℓ z
  common : ∃ a : Site, layer a = lower g c ∧ ∀ o, Candidate g c o → ∀ i : ℤ, i = 0 ∨ i = k →
    Bounds μ o z t₀ g c d b A (Z μ sel z t₀ d b a) (Z μ sel z t₀ d b (site i 0)) D (site i 0)

theorem Pair.good (h : Pair μ sel z t₀ g c L a k)
    (hd : ReportMarks.Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (hw : ∀ a, weights σ a ∈ Icc (0:ℝ) 1)
    (hg : g.Valid) (ht : Span g c t₀ n)
    (hy : -(g.bottom c:ℝ) ≤ Y) (hB : 0 ≤ B) (hc : Controlled k Y B σ)
    (hA : 2*(1+B) ≤ A) (hL : L ≤ g.D+2) (hC : 0 ≤ C) (hγ : 0 ≤ γ)
    (hb : Tested μ z g c d b A b₀ γ C) (hsel : Candidate g c sel)
    (hsl : StrictCut.DataSlack (g.top c) k (future μ sel z t₀ 0 (g.top c))
      (future μ sel z t₀ k (g.top c)) z₀ ℓ z) :
    Good μ sel z t₀ k g c d b A L (bound C γ L) z₀ ℓ := by
  refine ⟨hsel,h.first.top,h.last.top,hsl,a,h.first.time,?_⟩
  intro o ho i hi
  have ht' : Branch μ sel z t₀ g c L a i := by
    rcases hi with rfl|rfl
    · exact h.first
    exact h.last
  exact old_bounds hg ht hsel ho ht'.time layer_high ht'.start ht'.high hL
    ht'.prefix_optimal ht'.suffix_optimal (by linarith only [hA,hB]) hC hγ
    (terminal_bound hd hs hw hg ht hy hB hc hA hsel ho hi d b) hb

end LPP.BoundaryData
