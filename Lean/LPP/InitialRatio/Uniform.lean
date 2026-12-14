module

public import LPP.InitialRatio.First
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform comparison with the limiting mass on the first report -/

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

theorem initial_of_comparison (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hV : 0 < V) (hc : Comparison μ) (hs : Rates) :
    ∃ (K b ρ B C : ℝ) (n₀ : ℕ), 4 < K ∧ 0 < b ∧ ρ ∈ Ioo (0:ℝ) (1/4) ∧
      0 < B ∧ 0 < C ∧ 2 ≤ n₀ ∧
      ∀ {v} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V →
        δ μ (deriv (simplex μ) v) ≤ B ∧ (∀ k : ℕ, 1 ≤ k → q r k ≤ B) ∧
        ∀ n ≥ n₀, ∃ g, First μ r n K b ρ C g := by
  obtain ⟨s,ρ,ζ,n₀,hρ,hn,h⟩ := select hμ hp₀ hI hV hc hs
  obtain ⟨B,D,hB,hD,hu⟩ := ReportRatio.uniform_rate hμ hρ.1 (coefficient_pos s) V n₀
  have hC : 0 < coefficient s + D + s.M + s.A := by
    linarith only [coefficient_pos s,hD,s.error,s.age]
  refine ⟨s.K,s.b,ρ,B,_,n₀,s.cutoff,s.bin,hρ,hB,hC,hn,?_⟩
  intro v r hp hr
  obtain ⟨_,hδ,hq⟩ := hu r hr fun k hk => by
    obtain ⟨_,hg⟩ := h r hp hr k hk
    exact hg.trials
  refine ⟨hδ,fun k hk => (hq k hk).1,?_⟩
  intro n h₀
  obtain ⟨g,hg⟩ := h r hp hr n h₀
  exact ⟨g,first_bound hg (hn.trans h₀) hρ.2 hD (hq n (by omega)).2⟩

end LPP.InitialRatio
