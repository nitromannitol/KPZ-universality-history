module

public import LPP.InitialRatio.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Compact bounds for the untruncated two-site laws -/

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

open SeparationLaw (Sample observed displaced)
open ReportRatio (q δ)
open Shape (simplex)

variable {j l : ℤ} {k : ℕ} {B C M L Q : ℝ} {φ : Row → ℝ} {r : Realization μ v}

theorem mass_bound {R : ℝ} (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ Q : ℝ, 0 < Q ∧ ∀ {v} (r : Realization μ v), |Shape.slope μ r.p| ≤ R →
      ∀ i j, (Dij μ r.ν i j (fun _ => 1)).toReal ≤ Q := by
  obtain ⟨_,Q,_,_,hQ,_,hu⟩ :=
    ReportRatio.compact_rate hμ hR (InitialRatio.local_rate hμ R hR)
  refine ⟨Q,hQ,?_⟩
  intro v r hr i j
  by_cases hij : j ≤ i
  · rw [Dij_reverse μ r.ν hij,ENNReal.toReal_zero]
    exact hQ.le
  have hm := ((hu _ hr).2 r r.slope_eq.symm (j-i).toNat (by omega)).1
  rw [Dij_one_zero r.law μ i j]
  simpa only [q,Int.toNat_of_nonneg (show 0 ≤ j-i by omega)] using hm

end LPP.RecoveryBox
