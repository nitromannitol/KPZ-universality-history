module

public import LPP.FieldLimit.Observation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Simultaneous approximation of finitely many observation points -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.FieldLimit
open Landscape

open Layer LimitCut TightGrid
variable {ι : Type*} {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → ι → Site}

def Approaches (k : ℕ → ℕ) (v β : ℝ) (u : ℕ → Site) (p : ℝ × ℝ) : Prop :=
  Tendsto (fun n => (layer (u n):ℝ)/k n) atTop (𝓝 p.1) ∧
    Tendsto (fun n => pos (k n) v β (u n)) atTop (𝓝 p.2)

theorem approaches_snap (hk : Tendsto k atTop atTop) (hβ : 0 < β) (v : ℝ)
    (p : ℝ × ℝ) :
    Approaches k v β (fun n => snap (k n) v β p.1 p.2) p :=
  ⟨tendsto_time hk v β p.1 p.2,tendsto_pos hk hβ v p.1 p.2⟩

theorem grid_points (p : ι → Domain)
    (ha : ∀ i, Approaches k v β (fun n => a n i) (p i).val.1)
    (hz : ∀ i, Approaches k v β (fun n => z n i) (p i).val.2) :
    Tendsto (fun n i => gridPoint (k n) v β (a n i) (z n i)) atTop (𝓝 p) :=
  tendsto_pi_nhds.mpr fun i => tendsto_gridPoint (p i).property
    (ha i).1 (hz i).1 (ha i).2 (hz i).2

theorem ordered [Fintype ι] (hk : Tendsto k atTop atTop) (p : ι → Domain)
    (ha : ∀ i, Approaches k v β (fun n => a n i) (p i).val.1)
    (hz : ∀ i, Approaches k v β (fun n => z n i) (p i).val.2) :
    ∀ᶠ n in atTop, ∀ i, layer (a n i) < layer (z n i) :=
  eventually_all.mpr fun i => eventually_layer_lt hk (p i).property (ha i).1 (hz i).1

end LPP.FieldLimit
