module

public import LPP.TightGrid.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Forward and backward rounded characteristic connections, p. 145 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.TightGrid

open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b v R Y : ℝ}
  {ω : Site → ℝ} {s t : ℤ} {N : ℕ} {a z : Site}

structure Connect (N : ℕ) (v α β d b R Y : ℝ) (ω : Site → ℝ) : Prop where
  forward {a : Site} {t : ℤ} (ha : Inside N v β R a) (ht : |(t:ℝ)| ≤ R*N)
    (hlt : layer a < t) : ∃ z : Site, layer z = t ∧ a ≤ z ∧
      |pos N v β z - pos N v β a| ≤ 1/(space N β) ∧
      -Y*(((t:ℝ)-layer a)/N)^(1/4:ℝ) ≤ value N α d b ω a z
  backward {z : Site} {t : ℤ} (hz : Inside N v β R z) (ht : |(t:ℝ)| ≤ R*N)
    (hlt : t < layer z) : ∃ a : Site, layer a = t ∧ a ≤ z ∧
      |pos N v β z - pos N v β a| ≤ 1/(space N β) ∧
      -Y*(((layer z:ℝ)-t)/N)^(1/4:ℝ) ≤ value N α d b ω a z

def Along (N : ℕ) (v α β d b R Y : ℝ) (ω : Site → ℝ) : Prop :=
  ∀ {a z : Site}, |(layer a:ℝ)| ≤ R*N → |(layer z:ℝ)| ≤ R*N →
    (|pos N v β a| ≤ R ∨ |pos N v β z| ≤ R) → layer a < layer z → a ≤ z →
    |((z.1:ℝ)-a.1) - v*((layer z:ℝ)-layer a)| ≤ 1 →
    -Y*(((layer z:ℝ)-layer a)/N)^(1/4:ℝ) ≤ value N α d b ω a z

end LPP.TightGrid
