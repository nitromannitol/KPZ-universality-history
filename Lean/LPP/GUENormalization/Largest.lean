module

public import LPP.GUENormalization.Basic
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Measurability of the top Hermitian eigenvalue -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Topology ENNReal

namespace LPP.GUENormalization

variable {n : ℕ}

/-- The top eigenvalue is the maximum of the real spectrum. -/
def largest (n : ℕ) [NeZero n] (x : Coords n) : ℝ := sSup (spectrum ℝ (matrix n x))

theorem greatest [NeZero n] (x : Coords n) :
    IsGreatest (spectrum ℝ (matrix n x)) (largest n x) :=
  (matrix n x).finite_real_spectrum.isCompact.isGreatest_sSup
    ⟨_,(hermitian n x).eigenvalues_mem_spectrum_real 0⟩

theorem top_eigenvalue [NeZero n] (x : Coords n) :
    IsGreatest (range (hermitian n x).eigenvalues) (largest n x) := by
  rw [← (hermitian n x).spectrum_real_eq_range_eigenvalues]
  exact greatest x

theorem spectrum_real (x : Coords n) :
    spectrum ℂ (matrix n x) = Complex.ofReal '' spectrum ℝ (matrix n x) := by
  rw [(hermitian n x).spectrum_real_eq_range_eigenvalues]
  exact (hermitian n x).spectrum_eq_image_range

theorem real_mem_iff (x : Coords n) (s : ℝ) :
    s ∈ spectrum ℝ (matrix n x) ↔ (algebraMap ℝ (Mat n) s - matrix n x).det = 0 := by
  rw [spectrum.mem_iff,Matrix.isUnit_iff_isUnit_det,isUnit_iff_ne_zero,not_not]

theorem closed_in_band (n : ℕ) (a b : ℝ) :
    IsClosed {x : Coords n | ∃ s ∈ Icc a b, s ∈ spectrum ℝ (matrix n x)} := by
  let E := {z : Coords n × Icc a b |
    (algebraMap ℝ (Mat n) z.2.val - matrix n z.1).det = 0}
  have he : IsClosed E :=
    isClosed_eq (((continuous_algebraMap ℝ (Mat n)).comp
      (continuous_subtype_val.comp continuous_snd)).sub
        ((continuous_matrix n).comp continuous_fst)).matrix_det continuous_const
  have hs : {x : Coords n | ∃ s ∈ Icc a b, s ∈ spectrum ℝ (matrix n x)} = Prod.fst '' E := by
    ext x
    constructor
    · rintro ⟨s,hs,hm⟩
      exact ⟨(x,⟨s,hs⟩),(real_mem_iff x s).mp hm,rfl⟩
    · rintro ⟨⟨y,s⟩,hy,rfl⟩
      exact ⟨s,s.property,(real_mem_iff y s).mpr hy⟩
  rw [hs]
  exact isClosedMap_fst_of_compactSpace E he

@[fun_prop] theorem measurable_largest (n : ℕ) [NeZero n] : Measurable (largest n) := by
  refine measurable_of_Ici fun t => ?_
  have he : largest n ⁻¹' Ici t = ⋃ m : ℕ, {x : Coords n |
      ∃ s ∈ Icc t (m:ℝ), s ∈ spectrum ℝ (matrix n x)} := by
    ext x
    rw [mem_iUnion]
    constructor
    · intro ht
      obtain ⟨m,hm⟩ := exists_nat_ge (largest n x)
      exact ⟨m,largest n x,⟨ht,hm⟩,(greatest x).1⟩
    · rintro ⟨m,s,hs,hm⟩
      exact hs.1.trans ((greatest x).2 hm)
  rw [he]
  exact MeasurableSet.iUnion fun m => (closed_in_band ..).measurableSet

end LPP.GUENormalization

