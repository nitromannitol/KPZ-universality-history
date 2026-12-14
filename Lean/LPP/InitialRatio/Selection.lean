module

public import LPP.InitialRatio.Compare
public import LPP.ProfileRate.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Choosing the fine scale and comparing the initial ratios -/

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

theorem select (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hV : 0 < V) (hc : Comparison μ) (hs : Rates) :
    ∃ (s : Principal) (ρ ζ : ℝ) (n₀ : ℕ), ρ ∈ Ioo (0:ℝ) (1/4) ∧
      2 ≤ n₀ ∧ ∀ {v} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V →
      ∀ n ≥ n₀, ∃ g, Compared μ r n s ρ ζ g := by
  obtain ⟨s,h⟩ := lemma10_1 hμ hp₀ hI hV (by norm_num : (0:ℝ) < 1/8)
  obtain ⟨rate,hr,htrial⟩ := hs _ (mass_pos s) s.lag
  obtain ⟨ρ,ζ,hsave⟩ := choose s hr
  obtain ⟨f,hf⟩ := h ζ hsave.scale
  obtain ⟨k,hk⟩ := OrderedTests.control_eighth hμ hp₀ s f hsave.scale.1
  obtain ⟨n₀,h₀⟩ := eventually_atTop.1 (hf.and (length s))
  refine ⟨s,ρ,ζ,max 2 (max k n₀),hsave.exponent,le_max_left ..,?_⟩
  intro v r hp hC n hn
  obtain ⟨hn₂,hn'⟩ := max_le_iff.mp hn
  obtain ⟨hf,hL⟩ := h₀ n (max_le_iff.mp hn').2
  obtain ⟨w,hw⟩ := hf r.p hp
  obtain ⟨T,ht⟩ := hk (max_le_iff.mp hn').1 hp.1 hw
  exact ⟨_,scale hc hμ hn₂ hw hC ht (hL _ hw.principal) hsave htrial⟩

open Shape

theorem local_of_comparison (hμ : ConditionB μ) (hc : Comparison μ) (hs : Rates)
    (R : ℝ) (hR : 0 ≤ R) : ReportRatio.LocalComparison μ R := by
  intro V hV
  obtain ⟨s,ρ,ζ,n₀,hρ,_,h⟩ := select hμ (mean_lt_label hμ (-R))
    ((strictMono_label hμ).monotone (neg_le_self hR)) hV hc hs
  refine ⟨ρ,coefficient s,n₀,hρ,coefficient_pos s,?_⟩
  intro v r hp hv n hn
  obtain ⟨_,he⟩ := h r hp hv n hn
  exact he.trials

end LPP.InitialRatio
