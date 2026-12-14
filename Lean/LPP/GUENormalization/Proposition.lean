module

public import LPP.GUENormalization.Matrix
public import LPP.GUENormalization.Largest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The GUE edge normalization and the limiting law on p. 3 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Topology ENNReal

namespace LPP.GUENormalization

variable {n : ℕ}

def edge (n : ℕ) [NeZero n] (x : Coords n) : ℝ :=
  (n:ℝ)^(2/3:ℝ) * (largest n x - 2)

@[fun_prop] theorem measurable_edge (n : ℕ) [NeZero n] : Measurable (edge n) :=
  measurable_const.mul ((measurable_largest _).sub measurable_const)

def edgeLaw (n : ℕ) [NeZero n] : ProbabilityMeasure ℝ := (law n).map (edge n)

/-- A measurable extension to all matrices, agreeing with the largest
eigenvalue on the Hermitian subspace. -/
def top (n : ℕ) [NeZero n] (A : Mat n) : ℝ := largest n (coordinates A)

theorem top_spec [NeZero n] {A : Mat n} (h : A.IsHermitian) :
    IsGreatest (spectrum ℝ A) (top n A) := by
  have ht := greatest (coordinates A)
  rw [matrix_coordinates h] at ht
  exact ht

theorem ae_top (n : ℕ) [NeZero n] :
    ∀ᵐ A ∂(matrixLaw n : Measure (Mat n)), IsGreatest (spectrum ℝ A) (top n A) :=
  (ae_hermitian n).mono fun _ h => top_spec h

@[fun_prop] theorem measurable_top (n : ℕ) [NeZero n] : Measurable (top n) :=
  (measurable_largest n).comp (continuous_coordinates _).measurable

theorem edgeLaw_matrix (n : ℕ) [NeZero n] :
    (matrixLaw n).map (fun A => (n:ℝ)^(2/3:ℝ) * (top n A - 2)) = edgeLaw n := by
  apply ProbabilityMeasure.toMeasure_injective
  have hm : Measurable (fun A => (n:ℝ)^(2/3:ℝ) * (top n A - 2)) :=
    measurable_const.mul ((measurable_top _).sub measurable_const)
  rw [matrixLaw,edgeLaw,ProbabilityMeasure.toMeasure_map,ProbabilityMeasure.toMeasure_map,
    ProbabilityMeasure.toMeasure_map,Measure.map_map hm (measurable_matrix _)]
  congr 1
  funext x
  simp only [Function.comp_apply,top,coordinates_matrix,edge]

/-- The definition uses n+1 to run through all positive dimensions.
Existence of the limit is not assumed in this module. -/
def IsGUE (GUE : ProbabilityMeasure ℝ) : Prop :=
  Tendsto (fun n : ℕ => edgeLaw (n+1)) atTop (𝓝 GUE)

theorem IsGUE.unique {P Q : ProbabilityMeasure ℝ} (hp : IsGUE P) (hq : IsGUE Q) : P = Q :=
  tendsto_nhds_unique hp hq

end LPP.GUENormalization

