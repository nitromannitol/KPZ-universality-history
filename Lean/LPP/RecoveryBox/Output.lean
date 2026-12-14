module

public import LPP.RecoveryBox.Elapsed
public import LPP.RecoveryError.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Observable reconstruction and pinning at the initial layer -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.RecoveryBox
open BlockDensity ReportGrid Priced Layer Stationary Profile ReportMarks
open scoped Classical


open ReportAges Reports ReportLaw InitialRatio
variable {μ : Measure ℝ} {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ t : ℤ} {D : Set Site} {z : Data} {σ : State}
    {K b v : ℝ} {n : ℕ}

def output (n : ℕ) (K : ℝ) (y : Report) : Row :=
  row (-startAge n K) 0 y.2

theorem measurable_output (n : ℕ) (K : ℝ) : Measurable (output n K) :=
  (ReportMarks.measurable_row ..).comp measurable_snd

theorem row_error (hg : g.Valid) (hs : D ⊆ g.box c) (hσ : SeparationLaw.Regular μ σ)
    (ht : t₀ ≤ 0) (i : ℤ) :
    |row t₀ 0 (expose t₀ D (actual t₀ σ)) i - (H 0 σ i-H t₀ σ 0)| ≤ 4*(g.T:ℝ) := by
  have he : ReportMarks.Represents t₀ σ (actual t₀ σ) := represents_actual ..
  have hw : ∀ a, (actual t₀ σ).2 a ∈ Icc (0:ℝ) 1 := fun a => hσ.unit (0-a)
  have hh := zero_fill hg hs hw t₀ i
  rw [he.row_eq hσ.rule ht] at hh
  exact hh

theorem visible_row (hg : g.Valid) (hσ : SeparationLaw.Regular μ σ)
    (n : ℕ) (K : ℝ) (y : Raw) (he : y.2 = actual (-startAge n K) σ) (i : ℤ) :
    |output n K (observe (-startAge n K) g y) i -
      (H 0 σ i-H (-startAge n K) σ 0)| ≤ 4*(g.T:ℝ) := by
  have ht : -startAge n K ≤ 0 := neg_nonpos.mpr (Int.ceil_nonneg (by positivity))
  unfold output observe
  split
  · simp only [he]
    exact row_error hg (empty_subset (g.box 0)) hσ ht i
  simp only [he]
  exact row_error hg (Subset.rfl) hσ ht i

theorem difference (hg : g.Valid) (hσ : SeparationLaw.Regular μ σ)
    (n : ℕ) (K : ℝ) (y : Raw) (he : y.2 = actual (-startAge n K) σ) (i j : ℤ) :
    let ξ := output n K (observe (-startAge n K) g y)
    |(H 0 σ i-H 0 σ j) - (ξ i-ξ j)| ≤ 8*(g.T:ℝ) := by
  have h₁ := abs_le.mp (visible_row hg hσ n K y he i)
  have h₂ := abs_le.mp (visible_row hg hσ n K y he j)
  dsimp only
  rw [abs_le]
  constructor <;> linarith only [h₁.1,h₁.2,h₂.1,h₂.2]

end LPP.RecoveryBox
