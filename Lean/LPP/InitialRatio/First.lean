module

public import LPP.InitialRatio.Selection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The bounded-test estimate on the first report, p. 134 -/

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

variable {r : Realization μ v} {C L : ℝ}

def first (n : ℕ) (K b : ℝ) (g : Grid) (σ : State) :=
  observe (-startAge n K) g (usual (-startAge n K) g n n K ((n:ℝ)^(-b)) σ)

def marked (μ : Measure ℝ) (n : ℕ) (K b : ℝ) (g : Grid) (s : SeparationLaw.Sample) :=
  observe (-startAge n K) g (Reports.shifted μ (-startAge n K) n ((n:ℝ)^(-b)) s)

/-- The same grid with the same amount of truncation used for all
bounded observables of the first report. -/
structure First (μ : Measure ℝ) [IsProbabilityMeasure μ] {v : ℝ} (r : Realization μ v)
    (n : ℕ) (K b ρ C : ℝ) (g : Grid) : Prop where
  valid : g.Valid
  time : 16*g.T ≤ n
  short : (g.T:ℝ) ≤ (n:ℝ)^((1:ℝ)/16)
  omitted : (SeparationLaw.displaced μ r.ν n).real (accepted g n K)ᶜ ≤ C*(n:ℝ)^(-ρ)
  test : ∀ {φ : Report → ℝ} {M : ℝ}, Measurable φ → 0 ≤ M → (∀ y, |φ y| ≤ M) →
    |(∫ z, φ (marked μ n K b g z) ∂truncated μ r.ν g n n K) -
      δ μ (deriv (simplex μ) v)*(∫ σ, φ (first n K b g σ) ∂(r.ν : Measure State))| ≤
        C*(n:ℝ)^(-ρ)*M

theorem first_bound (h : Compared μ r n s ρ ζ g) (hn : 2 ≤ n) (hρ : ρ < 1/4)
    (hD : 0 < D)
    (hd : |q r n-δ μ (deriv (simplex μ) v)| ≤ D*(n:ℝ)^(-ρ)) :
    First μ r n s.K s.b ρ (coefficient s+D+s.M+s.A) g := by
  obtain ⟨x,hν,hv,hg,hs,hk,hK,hb,hq,ho,hm,hclose⟩ := h.model
  have h₁ : (n:ℝ)^(-(10:ℝ)) ≤ (n:ℝ)^(-ρ) :=
    Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast (show 1 ≤ n by omega)) (by linarith)
  have hM := s.error
  have hA := s.age
  have hp := coefficient_pos s
  have h₂ : 0 ≤ (n:ℝ)^(-ρ) := by positivity
  refine ⟨h.valid,h.time,h.short,?_,?_⟩
  · rw [Model.omitted,hν,hg,hs,hK,hk] at ho
    exact (ho.trans (mul_le_mul_of_nonneg_left h₁ hA.le)).trans
      (mul_le_mul_of_nonneg_right (by linarith) h₂)
  intro φ M hφ hM' hbound
  have hd' : |q x.r x.k-δ μ (deriv (simplex μ) x.v)| ≤ D*(n:ℝ)^(-ρ) := by
    rwa [hq,hv]
  have hh := hm.test_δ hclose hd' hφ hM' hbound
  simp only [Model.alt,Model.obs,Model.t₀,Function.comp_apply,hν,hv,hg,hs,hk,hK,hb] at hh
  refine hh.trans (mul_le_mul_of_nonneg_right ?_ hM')
  linarith only [mul_le_mul_of_nonneg_left h₁ hM.le,mul_nonneg hA.le h₂]

end LPP.InitialRatio
