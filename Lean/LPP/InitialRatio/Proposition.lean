module

public import LPP.InitialRatio.Uniform
public import LPP.ReportCoupling.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform initial-report comparison and the local mass estimate, p. 134 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.InitialRatio
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency ReportGrid ReportRadius PlanChoice
open ReportAges Reports ReportLaw
open ReportRatio (Model)
open Passing (Applies Available Uniform Scales)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p V α B γ ε ζ η d e K b ξ : ℝ}
    {P Q : Finset ℕ} {m l j J i n I : ℕ} {N : ℤ} {D R : ℝ}

open OverlapLemma
variable {s : Principal} {f : Fine} {w : Design} {rate ρ : ℝ}

open Profile (Realization)
open ReportRatio (Bounds)
open OrderedTests (Controlled Uses)
open ReportCoupling (Band Common)
variable {v : ℝ} {x x' : Model μ} {g : Grid} {T : Model μ → ℕ → Set Report}

open ReportRatio (q δ)
open Shape (simplex)

theorem comparison (μ : Measure ℝ) [IsProbabilityMeasure μ] : Comparison μ :=
  @ReportCoupling.comparison μ _

theorem rates : Rates := @ReportCoupling.exists_rate

theorem local_rate (hμ : ConditionB μ) (R : ℝ) (hR : 0 ≤ R) :
    ReportRatio.LocalComparison μ R :=
  local_of_comparison hμ (comparison μ) rates R hR

theorem initial (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hV : 0 < V) :
    ∃ (K b ρ B C : ℝ) (n₀ : ℕ), 4 < K ∧ 0 < b ∧ ρ ∈ Ioo (0:ℝ) (1/4) ∧
      0 < B ∧ 0 < C ∧ 2 ≤ n₀ ∧
      ∀ {v} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V →
        δ μ (deriv (simplex μ) v) ≤ B ∧ (∀ k : ℕ, 1 ≤ k → q r k ≤ B) ∧
        ∀ n ≥ n₀, ∃ g, First μ r n K b ρ C g :=
  initial_of_comparison hμ hp₀ hI hV (comparison μ) rates

end LPP.InitialRatio
