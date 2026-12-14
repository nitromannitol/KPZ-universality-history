module

public import LPP.PieceTest.Tail
public import LPP.TestPieces.Reads
public import LPP.TestLayers.Selected
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Only the counted layers of each signed piece enter its test -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers Priced RewardTubes ReportGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

def miss (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ R B ρ : ℝ)
    (G : ℕ → Grid) (line : ℕ → Cell → ℝ) (i : ℕ) (c : Cell) : Set ArrayEnv :=
  {ω | ¬∀ o, Regular μ o ω (x (velocity μ p) (line i c) (W μ p i))
    (Shape.slope μ p) (Shape.price μ p) (F μ p i) b₀ γ R B (ρ*2^i)
    ((G i).tc c-8*(G i).T) ((G i).tc c+8*(G i).T)}

theorem reads_neg {D : Set Site} {P : ArrayEnv → Prop} (h : Reads D {ω | P ω}) :
    Reads D {ω | ¬P ω} :=
  ⟨h.1.compl,fun ω η he => not_congr (h.2 ω η he)⟩

theorem reads_miss (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ R B ρ : ℝ)
    (G : ℕ → Grid) (line : ℕ → Cell → ℝ) (i : ℕ) (c : Cell) :
    Reads (layers ((G i).tc c-8*(G i).T) ((G i).tc c+8*(G i).T))
      (miss μ p b₀ γ R B ρ G line i c) :=
  reads_neg (reads_all fun _ => reads_regular ..)

def clipped (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ B ξ Z C : ℝ)
    (G : ℕ → Grid) (line : ℕ → Cell → ℝ) (z : Site) (j₀ i m : ℕ) (e : Fin 3) : Set ArrayEnv :=
  let g := G i
  let c := g.locate z
  bad μ p (line i c) b₀ B ξ Z C j₀ i m
    (max (g.tc c-8*g.T) (bounds (layer z) m e).1)
    (min (g.tc c+8*g.T) (bounds (layer z) m e).2)

theorem reads_clipped (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ B ξ Z C : ℝ)
    (G : ℕ → Grid) (line : ℕ → Cell → ℝ) (z : Site) (j₀ i m : ℕ) (e : Fin 3) :
    Reads (part (layer z) m e) (clipped μ p b₀ B ξ Z C G line z j₀ i m e) := by
  rw [part_eq]
  unfold clipped bad
  refine Reads.mono (reads_neg (reads_all fun _ => reads_good ..)) ?_
  exact fun _ h => ⟨(le_max_right ..).trans_lt h.1,h.2.trans (min_le_right ..)⟩

end LPP.PieceTest
