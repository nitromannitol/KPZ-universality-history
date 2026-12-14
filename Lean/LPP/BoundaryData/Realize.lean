module

public import LPP.BoundaryData.Good
public import LPP.StrictCut.Proposition

/-! # Tests on selected realizations from the actual path estimates -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Deviation
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

variable [IsProbabilityMeasure μ] {σ : State} {g : Grid} {c : Cell}
    {r n k : ℕ} {d b Y B A L C γ b₀ z₀ ℓ : ℝ} {O : Source}

/-- Simultaneous inputs to the boundary calculation at one retained cell. -/
structure Tests (μ : Measure ℝ) [IsProbabilityMeasure μ] (σ : State) (z : Data)
    (t₀ : ℤ) (k n r : ℕ) (g : Grid) (c : Cell) (d b A b₀ γ C L B Y : ℝ) : Prop where
  data : ReportMarks.Represents t₀ σ z
  rule : ∀ x, Update x σ
  unit : ∀ a, weights σ a ∈ Icc (0:ℝ) 1
  valid : g.Valid
  velocity : |g.v| ≤ 1
  time : g.T = (2:ℤ)^r
  span : Span g c t₀ n
  age : -(g.bottom c:ℝ) ≤ Y
  error : 0 ≤ B
  control : Controlled k Y B σ
  scale : 2*(1+B) ≤ A
  wide : radius g L ≤ g.D+2
  cost : 0 ≤ C
  drift : 0 ≤ γ
  tests : Tested μ z g c d b A b₀ γ C

theorem Tests.ordinary (h : Tests μ σ z t₀ k n r g c d b A b₀ γ C L B Y)
    (hc : point O ∈ g.cell c) (hm : meeting k O σ)
    (hf : Position g.v (L*(g.W:ℝ)) r σ (point O) (site 0 0) 1 (layer (point O)) (point O).1)
    (hj : Position g.v (L*(g.W:ℝ)) r σ (point O) (site k 0) 1 (layer (point O)) (point O).1)
    (hu : Position g.v (L*(g.W:ℝ)) r σ (before σ (point O) n) (point O)
      (-1) (layer (point O)) (point O).1)
    (hstrict : StrictCut.Strict μ k (StrictCut.cut g c) none ℓ σ)
    (hz : ReportMarks.ordinaryDiff t₀ k z ∈ Ico z₀ (z₀+ℓ)) :
    Good μ none z t₀ k g c d b A (radius g L) (bound C γ (radius g L)) z₀ ℓ := by
  have hp := ordinary_pair (μ := μ) h.data h.rule h.valid h.velocity h.time h.span hc hm hf hj hu
  obtain ⟨h₁,h₂,h₃⟩ := cell_time h.valid h.span hc
  exact hp.good h.data h.rule h.unit h.valid h.span h.age h.error h.control h.scale
    h.wide h.cost h.drift h.tests (by simp [Candidate])
    (hstrict.ordinarySlack h.data h.rule (h₁.trans h₂).le h₃.le hz)

theorem Tests.marked (h : Tests μ σ z t₀ k n r g c d b A b₀ γ C L B Y)
    (hc : point O ∈ g.cell c) (hm : success μ k O σ)
    (hf : Position g.v (L*(g.W:ℝ)) r σ (point O) (site 0 0) 1 (layer (point O)) (point O).1)
    (hj : Position g.v (L*(g.W:ℝ)) r σ (child O) (site k 0) 1 (layer (child O)) (child O).1)
    (hu : Position g.v (L*(g.W:ℝ)) r σ (before σ (parent O σ) n) (parent O σ)
      (-1) (layer (parent O σ)) (parent O σ).1)
    (hstrict : StrictCut.Strict μ k (StrictCut.cut g c) (some O) ℓ σ)
    (hz : ReportMarks.markedDiff μ t₀ k (point O) z ∈ Ico z₀ (z₀+ℓ)) :
    Good μ (some (point O)) z t₀ k g c d b A
      (radius g L) (bound C γ (radius g L)) z₀ ℓ := by
  have hp := marked_pair h.data h.rule h.valid h.velocity h.time h.span hc hm hf hj hu
  obtain ⟨h₁,h₂,h₃⟩ := cell_time h.valid h.span hc
  refine hp.good h.data h.rule h.unit h.valid h.span h.age h.error h.control h.scale
    h.wide h.cost h.drift h.tests ?_ ?_
  · intro a he
    exact (Option.some.inj he) ▸ hc
  rw [future_mark h₂.le,future_mark h₂.le]
  rw [layer_point] at h₁ h₂
  exact hstrict.markedSlack h.data h.rule h₁ h₂ h₃.le hz

end LPP.BoundaryData
