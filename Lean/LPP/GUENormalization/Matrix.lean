module

public import LPP.GUENormalization.Law
public import Mathlib.Analysis.Matrix.MeasurableSpace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Matrix form of the GUE probability measure -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Topology ENNReal

namespace LPP.GUENormalization

variable {n : ℕ}

@[fun_prop] theorem measurable_matrix (n : ℕ) : Measurable (matrix n) :=
  (continuous_matrix n).measurable

@[fun_prop] theorem continuous_coordinates (n : ℕ) : Continuous (coordinates (n:=n)) := by
  refine continuous_pi fun p => ?_
  simp only [coordinates]
  split <;> fun_prop

theorem measurable_hermitian (n : ℕ) : MeasurableSet {A : Mat n | A.IsHermitian} := by
  change MeasurableSet {A : Mat n | A.conjTranspose = A}
  exact (isClosed_eq continuous_id.matrix_conjTranspose continuous_id).measurableSet

/-- Lebesgue measure in the independent real coordinates, embedded into
the space of all matrices and supported on the Hermitian subspace. -/
def matrixVolume (n : ℕ) : Measure (Mat n) := volume.map (matrix n)

def matrixLaw (n : ℕ) [NeZero n] : ProbabilityMeasure (Mat n) := (law n).map (matrix n)

theorem ae_hermitian (n : ℕ) [NeZero n] :
    ∀ᵐ A ∂(matrixLaw n : Measure (Mat n)), A.IsHermitian := by
  rw [matrixLaw,ProbabilityMeasure.toMeasure_map]
  exact (ae_map_iff (measurable_matrix n).aemeasurable (measurable_hermitian n)).mpr
    (ae_of_all _ (hermitian n))

def matrixDensity (n : ℕ) (A : Mat n) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (-(n:ℝ) * (A ^ 2).trace.re / 2) / partition n)

theorem measurable_matrixDensity (n : ℕ) : Measurable (matrixDensity n) := by
  have hc : Continuous (fun A : Mat n => A^2) := by
    simp only [sq]
    exact continuous_id.matrix_mul continuous_id
  exact ENNReal.measurable_ofReal.comp ((Real.continuous_exp.comp
    ((continuous_const.mul (Complex.continuous_re.comp hc.matrix_trace)).div_const _)).div_const _
    ).measurable

theorem matrixLaw_density (n : ℕ) [NeZero n] :
    (matrixLaw n : Measure (Mat n)) = (matrixVolume n).withDensity (matrixDensity n) := by
  ext S hS
  rw [matrixLaw,ProbabilityMeasure.toMeasure_map,Measure.map_apply (measurable_matrix _) hS,
    law_apply ((measurable_matrix _ ) hS),withDensity_apply _ hS,
    ← lintegral_indicator hS,matrixVolume,
    lintegral_map ((measurable_matrixDensity _).indicator hS) (measurable_matrix _),
    ← lintegral_indicator ((measurable_matrix _) hS)]
  exact lintegral_congr fun x => by
    by_cases hx : matrix n x ∈ S
    · rw [indicator_of_mem hx,indicator_of_mem (show x ∈ matrix n ⁻¹' S from hx)]
      rfl
    rw [indicator_of_notMem hx,indicator_of_notMem (show x ∉ matrix n ⁻¹' S from hx)]

end LPP.GUENormalization

