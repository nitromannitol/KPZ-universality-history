module

public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Real coordinates for complex Hermitian matrices on p. 3 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Topology ENNReal

namespace LPP.GUENormalization

variable {n : ℕ}

abbrev Coords (n : ℕ) := (Fin n × Fin n) → ℝ
abbrev Mat (n : ℕ) := Matrix (Fin n) (Fin n) ℂ

/-- Upper triangular coordinates give the real parts. Transposed lower
coordinates give the imaginary parts of the strict upper triangle. -/
def matrix (n : ℕ) (x : Coords n) : Mat n := Matrix.of fun i j =>
  if i = j then (x (i,i) : ℂ) else
  if i < j then ⟨x (i,j),x (j,i)⟩ else ⟨x (j,i),-x (i,j)⟩

def coordinates (A : Mat n) : Coords n := fun z =>
  if z.1 ≤ z.2 then (A z.1 z.2).re else (A z.2 z.1).im

theorem hermitian (n : ℕ) (x : Coords n) : (matrix n x).IsHermitian := by
  apply Matrix.ext
  intro i j
  rw [Matrix.conjTranspose_apply,Complex.star_def]
  rcases lt_trichotomy i j with h|rfl|h
  · apply Complex.ext <;> simp [matrix,h.ne,h.ne',h,h.not_gt]
  · simp [matrix]
  · apply Complex.ext <;> simp [matrix,h.ne,h.ne',h,h.not_gt]

@[simp] theorem coordinates_matrix (x : Coords n) : coordinates (matrix n x) = x := by
  funext ⟨i,j⟩
  rcases lt_trichotomy i j with h|rfl|h
  · simp [coordinates,matrix,h.le,h.ne,h]
  · simp [coordinates,matrix]
  · simp [coordinates,matrix,h.not_ge,h.ne,h]

theorem matrix_coordinates {A : Mat n} (h : A.IsHermitian) : matrix n (coordinates A) = A := by
  apply Matrix.ext
  intro i j
  rcases lt_trichotomy i j with ht|rfl|ht
  · simp [matrix,coordinates,ht.le,ht.ne,ht,ht.not_ge]
  · simp only [matrix,Matrix.of_apply,coordinates,le_refl,↓reduceIte]
    exact h.coe_re_apply_self i
  · simp only [matrix,Matrix.of_apply,coordinates,ht.le,ht.ne',ht.not_gt,ht.not_ge,↓reduceIte]
    exact h.apply i j

def equivalence (n : ℕ) : Coords n ≃ {A : Mat n // A.IsHermitian} where
  toFun x := ⟨matrix n x,hermitian n x⟩
  invFun y := coordinates y.1
  left_inv := coordinates_matrix
  right_inv y := Subtype.ext (matrix_coordinates y.property)

def linear (n : ℕ) : Coords n →ₗ[ℝ] Mat n where
  toFun := matrix n
  map_add' x y := by
    apply Matrix.ext
    intro i j
    simp only [matrix,Matrix.of_apply,Matrix.add_apply]
    split_ifs <;> apply Complex.ext <;> simp
    ring
  map_smul' a x := by
    apply Matrix.ext
    intro i j
    simp only [matrix,Matrix.of_apply,Matrix.smul_apply,RingHom.id_apply]
    split_ifs <;> apply Complex.ext <;> simp

theorem continuous_complex {α : Type*} [TopologicalSpace α] {f g : α → ℝ}
    (hf : Continuous f) (hg : Continuous g) : Continuous (fun x => (⟨f x,g x⟩ : ℂ)) := by
  have he : (fun x => (⟨f x,g x⟩ : ℂ)) =
      (fun x => (f x : ℂ) + (g x : ℂ) * Complex.I) := by
    funext x
    apply Complex.ext <;> simp
  rw [he]
  fun_prop

@[fun_prop] theorem continuous_matrix (n : ℕ) : Continuous (matrix n) := by
  apply _root_.continuous_matrix
  intro i j
  simp only [matrix,Matrix.of_apply]
  by_cases hi : i = j
  · simp only [ite_eq_left hi]
    fun_prop
  simp only [ite_eq_right hi]
  split
  · exact continuous_complex (continuous_apply _) (continuous_apply _)
  exact continuous_complex (continuous_apply _) (continuous_apply _).neg

end LPP.GUENormalization

