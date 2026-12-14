module

public import LPP.InitialRatio.Trial
public import LPP.ReportRatio.Compact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Reducing the comparison at one height to the coupled trial estimate -/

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

/-- The estimate on a band with lag ℓ. Keeping this assertion separate
allows the probabilistic argument to work on arbitrary report kernels. -/
def Comparison (μ : Measure ℝ) [IsProbabilityMeasure μ] :=
  ∀ {x x' : Model μ} {G : ℕ → Grid} {V V' : ℕ → Set Report}
    {m l : ℕ} {U ε δ c τ : ℝ},
    Band x G V m U ε δ → Band x' G V' m U ε δ →
    Common x x' G V V' m l c → 0 < l → 4*l ≤ m → 0 ≤ U →
    0 < τ → Real.exp (τ*l)*(1-c) ≤ 1 →
    (∫ z, |x.Y (G 0) z.1-x'.Y (G 0) z.2| ∂(x.P (G 0)).prod (x'.P (G 0))) ≤
      4*ε + 2*U*(δ+Real.exp (-τ*m/4))

def Rates := ∀ c : ℝ, 0 < c → ∀ l : ℕ, ∃ τ : ℝ, 0 < τ ∧ Real.exp (τ*l)*(1-c) ≤ 1

variable {r : Realization μ v}

theorem compare (hc : Comparison μ) (hn : 2 ≤ n) (h : Selected μ p V n ε ζ s f w)
    (ht : Controlled μ p V n (1/4) ζ s f w T)
    (hx : Uses x p V n s f w) (hx' : Uses x' p V n s f w)
    (hcard : 4*s.lag ≤ w.P.card)
    (hr : Saving s rate ρ ζ) (htrial : Real.exp (rate*s.lag)*(1-mass s) ≤ 1) :
    let g := sequence μ p s f w 0
    |ReportRatio.q x.r x.k-ReportRatio.q x'.r x'.k| +
      (∫ y, |x.Y g y-ReportRatio.q x.r x.k| ∂x.P g) ≤ coefficient s*(n:ℝ)^(-ρ) := by
  have hm := Finset.card_pos.mpr h.levels.bands.principal
  exact estimate h hr hn hx.toApplies hx'.toApplies (ht.bounds hx 0 hm) (ht.bounds hx' 0 hm)
    (hc (band h ht hx) (band h ht hx') (common ht hx hx') s.separation hcard
      (by positivity) hr.speed htrial)

structure Compared (μ : Measure ℝ) [IsProbabilityMeasure μ] {v : ℝ} (r : Realization μ v)
    (n : ℕ) (s : Principal) (ρ ζ : ℝ) (g : Grid) : Prop where
  valid : g.Valid
  time : 16*g.T ≤ n
  short : (g.T:ℝ) ≤ (n:ℝ)^((1:ℝ)/16)
  trials : ∀ k ∈ Icc n (n^2), |ReportRatio.q r n-ReportRatio.q r k| ≤ coefficient s*(n:ℝ)^(-ρ)
  model : ∃ x : Model μ, x.r.ν = r.ν ∧ x.v = v ∧ x.root = g ∧ x.n = n ∧ x.k = n ∧
    x.K = s.K ∧ x.ℓ = (n:ℝ)^(-s.b) ∧ ReportRatio.q x.r x.k = ReportRatio.q r n ∧
    x.omitted ≤ s.A*(n:ℝ)^(-(10:ℝ)) ∧
    Bounds x g ((n:ℝ)^(6*ζ)) (s.M*(n:ℝ)^(-(10:ℝ))) ∧
    (∫ y, |x.Y g y-ReportRatio.q x.r x.k| ∂x.P g) ≤ coefficient s*(n:ℝ)^(-ρ)

theorem scale (hc : Comparison μ) (hμ : ConditionB μ) (hn : 2 ≤ n)
    (h : Selected μ r.p V n ε ζ s f w) (hV : r.C ≤ V)
    (ht : Controlled μ r.p V n (1/4) ζ s f w T)
    (hcard : 4*s.lag ≤ w.P.card)
    (hr : Saving s rate ρ ζ) (htrial : Real.exp (rate*s.lag)*(1-mass s) ≤ 1) :
    Compared μ r n s ρ ζ (sequence μ r.p s f w 0) := by
  let x := model hμ r hn h n
  have hn' : n ∈ Icc n (n^2) := ⟨le_rfl,by nlinarith⟩
  have hx : Uses x r.p V n s f w := uses hμ r hn h hV hn'
  have hm := Finset.card_pos.mpr h.levels.bands.principal
  have ho := compare hc hn h ht hx hx hcard hr htrial
  have h₀ := le_trans (le_add_of_nonneg_left (abs_nonneg _)) ho
  refine ⟨h.levels.root_valid,h.levels.root_time,first_height h hn,?_,
    x,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,omitted h hx.toApplies,ht.bounds hx 0 hm,h₀⟩
  intro k hk
  have hk' := compare hc hn h ht hx (uses hμ r hn h hV hk) hcard hr htrial
  exact le_trans (le_add_of_nonneg_right (integral_nonneg fun _ => abs_nonneg _)) hk'

end LPP.InitialRatio
