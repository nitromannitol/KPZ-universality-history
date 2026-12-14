module

public import LPP.TightGrid.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # A modulus of continuity on the moving spacetime lattice -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b R θ ψ c B Y U δ η r : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a z a' z' k : Site} {t : ℤ}

/-- All four scaled coordinates can move by at most η. -/
def Equicont (N : ℕ) (v α β d b R η δ : ℝ) (ω : Site → ℝ) : Prop :=
  ∀ a z a' z' : Site,
    Inside N v β R a → Inside N v β R z → (N:ℝ)/R ≤ (layer z:ℝ)-layer a →
    Inside N v β R a' → Inside N v β R z' → (N:ℝ)/R ≤ (layer z':ℝ)-layer a' →
    |(layer a:ℝ)-layer a'| ≤ η*N → |(layer z:ℝ)-layer z'| ≤ η*N →
    |pos N v β a - pos N v β a'| ≤ η → |pos N v β z - pos N v β z'| ≤ η →
    |value N α d b ω a z - value N α d b ω a' z'| ≤ δ

end LPP.TightGrid
