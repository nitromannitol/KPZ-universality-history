module

public import LPP.Landscape.Interpolation
public import LPP.Layer.Kernel
public import LPP.Layer.Basic
public import LPP.NeighborWidth.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Moving grid coordinates, fixed cuts and short paths, pp. 144–145 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b c v R θ ψ B U X : ℝ}
  {ω : Site → ℝ} {s T : ℤ} {N : ℕ} {a z : Site}

def space (N : ℕ) (β : ℝ) : ℝ := β * (N:ℝ)^(2/3:ℝ)

def scale (N : ℕ) (α : ℝ) : ℝ := α * (N:ℝ)^(1/3:ℝ)

def pos (N : ℕ) (v β : ℝ) (a : Site) : ℝ := x v 0 (space N β) a

def Inside (N : ℕ) (v β R : ℝ) (a : Site) : Prop :=
  |(layer a:ℝ)| ≤ R*N ∧ |pos N v β a| ≤ R

def value (N : ℕ) (α d b : ℝ) (ω : Site → ℝ) (a z : Site) : ℝ :=
  Landscape.grid N α d b ω (layer a) a.1 (layer z) z.1

structure Fixed (N : ℕ) (v α β d b R θ B : ℝ) (ω : Site → ℝ) : Prop where
  le : ∀ {a z : Site}, Inside N v β R a → Inside N v β R z →
    (N:ℝ)/R ≤ (layer z:ℝ)-layer a → a ≤ z
  score : ∀ {a z : Site}, Inside N v β R a → Inside N v β R z →
    (N:ℝ)/R ≤ (layer z:ℝ)-layer a → |value N α d b ω a z| ≤ B
  spatial : ∀ {a z a' z' : Site}, Inside N v β R a → Inside N v β R z →
    Inside N v β R a' → Inside N v β R z' →
    layer a = layer a' → layer z = layer z' → (N:ℝ)/R ≤ (layer z:ℝ)-layer a →
    |value N α d b ω a z - value N α d b ω a' z'| ≤
      B * (|pos N v β a - pos N v β a'| + |pos N v β z - pos N v β z'|)^θ

/-- In units of N instead of the enclosing interval. -/
def Short (N : ℕ) (v α β d b R ψ c B : ℝ) (ω : Site → ℝ) : Prop :=
  ∀ {a z : Site} (π : Path a z), |(layer a:ℝ)| ≤ R*N → |(layer z:ℝ)| ≤ R*N →
    layer a < layer z → (|pos N v β a| ≤ R ∨ |pos N v β z| ≤ R) →
    let H := (layer z:ℝ)-layer a
    π.centeredArrival ω d b / scale N α ≤
      B*(H/N)^ψ - c*((N:ℝ)/H)^ψ*diam v (space N β) π

theorem scale_pos (hN : 0 < N) (hα : 0 < α) : 0 < scale N α := by
  unfold scale
  positivity

theorem space_pos (hN : 0 < N) (hβ : 0 < β) : 0 < space N β := by
  unfold space
  positivity

theorem value_eq (N : ℕ) (α d b : ℝ) (ω : Site → ℝ)
    (ht : layer a < layer z) (h : a ≤ z) :
    value N α d b ω a z = K ω d b h / scale N α := by
  have hh := site_le_site_iff.mp (show site a.1 (layer a) ≤ site z.1 (layer z) by
    rw [site_layer, site_layer]; exact h)
  rw [value,Landscape.grid,dite_eq_left ⟨ht,hh⟩,← K_site]
  simp only [site_layer,scale]

end LPP.TightGrid
