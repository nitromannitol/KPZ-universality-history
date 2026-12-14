module

public import LPP.Passing.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Frequency, density and overlap consequences used by the ratio comparison -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Passing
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

open InnerBox CommonPrefix RewardTrial BoxChecks

variable {G : ℕ → Grid} {S : Finset ℕ} {E : ℕ → Cell → Set ArrayEnv}
    {v ρ R C₀ C₁ α : ℝ} {o : Source} {w : Raw} {q : Plan} {ω : ArrayEnv}

open ReportRatio (Model)
open PrefixFrequency (readout Family)
open PrefixCells (goodReport typicalReport Geometry Coherent)

variable {x : Model μ} {P : ℕ → Plan} {V W : ℕ → Set Report}
    {F : ℕ → Cell → Set ArrayEnv} {M a m Δ γ ξ β B₀ C₂ : ℝ}

variable {z L₀ κ b₁ Cfull Bfull σ₀ : ℝ} {l₀ : ℕ}
    {y y' : Report} {x' : Model μ} {T : Model μ → ℕ → Set Report}

/-- The threshold and the allowance for exceptional observations are uniform
over all levels on a band. -/
structure Most (x : Model μ) (G : ℕ → Grid) (S : Finset ℕ)
    (V : ℕ → Set Report) (ε M c : ℝ) : Prop where
  measurable : ∀ i ∈ S, MeasurableSet (V i)
  plain : ∀ i ∈ S, ∀ y ∈ V i, y.1.1 = false
  loss : rare x G S V ε (M*(x.n:ℝ)^(-(10:ℝ)))
  density : ∀ i ∈ S, ∀ y ∈ V i,
    ENNReal.ofReal c * ENNReal.ofReal (x.ℓ/Frequency.F μ x.r.p i) ≤ (x.pair (G i) y).1

def failures (x : Model μ) (G : ℕ → Grid) (S : Finset ℕ)
    (V : ℕ → Set Report) (ε : ℝ) : Set State :=
  {s | ε*S.card < ((S.filter fun i => x.obs (G i) s ∉ V i).card:ℝ)}

def displacedFailures (x : Model μ) (G : ℕ → Grid) (S : Finset ℕ)
    (V : ℕ → Set Report) (ε : ℝ) : Set Sample :=
  {s | ε*S.card < ((S.filter fun i => x.alt (G i) s ∉ V i).card:ℝ)}

variable {d : ℝ}

theorem Most.usual (h : Most x G S V ε M d)
    (hf : (x.r.ν : Measure State).real (flag x.root x.n x.k x.K) ≤ B*(x.n:ℝ)^(-(10:ℝ))) :
    (x.r.ν : Measure State).real (failures x G S V ε) ≤ (B+M)*(x.n:ℝ)^(-(10:ℝ)) := by
  rw [add_mul]
  refine le_trans ?_ ((measureReal_union_le ..).trans (add_le_add hf h.loss.1))
  refine measureReal_mono ?_
  intro s hs
  by_cases hh : s ∈ flag x.root x.n x.k x.K
  · exact Or.inl hh
  exact Or.inr ⟨hh,hs⟩

theorem Most.shifted (h : Most x G S V ε M d) :
    (truncated μ x.r.ν x.root x.n x.k x.K).real (displacedFailures x G S V ε) ≤
      M*(x.n:ℝ)^(-(10:ℝ)) := h.loss.2

/-- The two models may have different terminal separations. The restriction
on the finer grid will be obtained by skipping a fixed number of levels. -/
def Shared (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (G : ℕ → Grid) (S : Finset ℕ)
    (T : Model μ → ℕ → Set Report) (η d : ℝ) : Prop :=
  ∀ i ∈ S, ∀ g : Grid, g.Valid → g.Nested (G i) →
    2*g.T ≤ ⌊η/2*(G i).T⌋ → g.D*g.W ≤ ((G i).W:ℝ)/2 →
    ∀ (x x' : Model μ), x'.ℓ = x.ℓ → x.ℓ ≤ Frequency.F μ p i →
    ∀ y ∈ T x i, ∀ y' ∈ T x' i, ∀ M : ℝ≥0∞, M ≠ ∞ →
    (x.pair (G i) y).1 ≤ M * ENNReal.ofReal (x.ℓ/Frequency.F μ p i) →
    (x'.pair (G i) y').1 ≤ M * ENNReal.ofReal (x.ℓ/Frequency.F μ p i) →
    ∃ π : Measure Refinements.Pair,
      π ≤ (x.view y).law μ (G i) g ∧ π ≤ (x'.view y').law μ (G i) g ∧
      ENNReal.ofReal d / M ≤ π univ

end LPP.Passing
