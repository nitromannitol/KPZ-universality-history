module

public import LPP.RecoveryBox.Output
public import LPP.RecoveryShift.Basic
public import LPP.RecoveryError.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Reconstructing all normalized coordinate tests in a translated window -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.RecoveryBox
open BlockDensity ReportGrid Priced Layer Stationary Profile ReportMarks
open scoped Classical


open ReportAges Reports ReportLaw InitialRatio
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ t : ℤ} {D : Set Site} {z : Data} {σ : State}
    {K b v : ℝ} {n : ℕ}

open RecoveryShift (shift invariant)
open RecoveryError (Ustar)
open SeparationLaw (Sample observed displaced)
open ReportRatio (q δ)
open Shape (simplex)

variable {j l : ℤ} {k : ℕ} {B C M L Q : ℝ} {φ : Row → ℝ} {r : Realization μ v}

/-- A test on the normalized, pinned profile of radius n, with uniform
bound M and Lipschitz bound L in the supremum norm. -/
structure WindowTest (n : ℕ) (φ : Row → ℝ) (M L : ℝ) : Prop where
  measurable : Measurable φ
  bound : ∀ x, |φ x| ≤ M
  positive : 0 ≤ M
  slope : 0 ≤ L
  variation : ∀ (x y : Row) (u : ℝ), 0 ≤ u →
    (∀ i : ℤ, |i| ≤ (n:ℤ) → |(x i-x 0) - (y i-y 0)| ≤ u) →
    |φ x-φ y| ≤ L / Real.sqrt n * u

theorem WindowTest.invariant (h : WindowTest n φ M L) : invariant φ := by
  intro x a
  have he := h.variation (fun i => x i+a) x 0 le_rfl (by
    intro i _
    simp only [add_sub_add_right_eq_sub,sub_self,abs_zero,le_refl])
  rw [mul_zero] at he
  exact sub_eq_zero.mp (abs_nonpos_iff.mp he)

def test (k : ℕ) (K : ℝ) (j : ℤ) (φ : Row → ℝ) (y : Report) :=
  φ (shift j (output k K y))

theorem WindowTest.measurable_test (h : WindowTest n φ M L) (k : ℕ) (K : ℝ) (j : ℤ) :
    Measurable (test k K j φ) :=
  h.measurable.comp ((RecoveryShift.measurable_shift j).comp (measurable_output k K))

omit [IsProbabilityMeasure μ] in
theorem WindowTest.ordinary (h : WindowTest n φ M L) (hg : g.Valid)
    (hσ : SeparationLaw.Regular μ σ) (k : ℕ) (K b : ℝ) (j : ℤ) :
    |φ (shift j (H 0 σ))-test k K j φ (InitialRatio.first k K b g σ)| ≤
      L / Real.sqrt n * (8*g.T) := by
  have ht := hg.time
  apply h.variation _ _ _ (by positivity)
  intro i _
  exact difference hg hσ k K (usual (-startAge k K) g k k K ((k:ℝ)^(-b)) σ)
    rfl (i-j) (0-j)

theorem WindowTest.displaced (h : WindowTest n φ M L) (hg : g.Valid)
    (hj : |j| ≤ (n:ℤ)) {s : Sample}
    (hs : SeparationLaw.Regular μ s.2) (k : ℕ) (K b : ℝ) :
    |φ (shift j (observed μ s))-test k K j φ (marked μ k K b g s)| ≤
      L / Real.sqrt n * (2*Ustar n s + 8*g.T) := by
  have ht := hg.time
  have hu := RecoveryError.Ustar_nonneg n s
  apply h.variation _ _ _ (by positivity)
  intro i hi
  have hx := RecoveryError.pair_error (n:=n) (i:=i-j) (j:=0-j) s hs
    ((abs_sub ..).trans (by linarith)) (by simp; omega)
  have hy := difference hg hs k K
    (Reports.shifted μ (-startAge k K) k ((k:ℝ)^(-b)) s) rfl (i-j) (0-j)
  exact (abs_sub_le _ _ _).trans (add_le_add hx hy)

end LPP.RecoveryBox
