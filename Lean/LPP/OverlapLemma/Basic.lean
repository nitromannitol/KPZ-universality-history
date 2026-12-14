module

public import LPP.Passing.Choice
public import LPP.PlanChoice.Levels
public import LPP.ReportMartingale.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The constants and conclusions of Lemma 10.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.OverlapLemma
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

/-- All fields are chosen before ζ. In the two comparisons, a and d
denote respectively the lower bound on the fraction of record heights
and the coefficient of the ordinary report density. -/
structure Principal where
  K : ℝ
  b : ℝ
  α : ℝ
  B : ℝ
  γ : ℝ
  η : ℝ
  a : ℝ
  d : ℝ
  D : ℝ
  M : ℝ
  U : ℝ
  H : ℝ
  A : ℝ
  τ : ℝ
  m : ℕ
  l : ℕ
  j : ℕ
  lag : ℕ
  cutoff : 4 < K
  bin : 0 < b
  index : α ∈ Ioo (0:ℝ) (1/3)
  record : 1 ≤ B
  band : γ ∈ Ioo (0:ℝ) (1/4)
  short : 9*γ/20 < 1/16
  margin : 0 < η
  length : 0 < a
  lower : 0 < d
  error : 0 < M
  upper : 0 < U
  loss : 0 < H
  age : 0 < A
  exponent : 0 < τ
  separation : 0 < lag
  mesh : 1 ≤ l

/-- The fine radius and its two lower bounds may depend on ζ. -/
structure Fine where
  R : ℝ
  a : ℝ
  d : ℝ
  length : 0 < a
  lower : 0 < d

/-- The two bands of a single finite experiment, before choosing either
terminal separation. -/
structure Design where
  P : Finset ℕ
  Q : Finset ℕ
  J : ℕ
  I : ℕ
  N : ℤ

variable {s : Principal} {f : Fine} {w : Design}

def gridsAt (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (s : Principal) (f : Fine) (w : Design) :=
  familyGrid μ p w.P w.J s.l s.j s.D f.R

def sequence (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (s : Principal) (f : Fine) (w : Design) :=
  ordered μ p w.P w.J s.l s.j s.D f.R (velocity μ p)

structure Selected (μ : Measure ℝ) [IsProbabilityMeasure μ] (p V : ℝ) (n : ℕ)
    (ε ζ : ℝ) (s : Principal) (f : Fine) (w : Design) : Prop where
  levels : Levels μ p s.α s.B s.γ ζ (ε/48) s.D f.R s.b n s.m s.l s.j w.J w.I w.N w.P w.Q
  principal : s.a*Nat.log 2 n ≤ (w.P.card:ℝ)
  fine : f.a*Nat.log 2 n ≤ (w.Q.card:ℝ)
  first : Uniform μ p V n s.K s.b (gridsAt μ p s f w) w.P ε s.M s.η s.d
  second : Uniform μ p V n s.K s.b (gridsAt μ p s f w) w.Q ε s.M s.η f.d
  upper : ∀ x : Model μ, Applies x p V n s.K s.b →
    (x.r.ν : Measure State).real
      (ReportMartingale.highDensity μ p w.P (sequence μ p s f w)
        n x.k s.K ((n:ℝ)^(-s.b)) s.U ε) ≤ s.H*(n:ℝ)^(-s.τ)
  ages : ∀ x : Model μ, Applies x p V n s.K s.b →
    (x.r.ν : Measure State).real (flag x.root n x.k s.K) ≤ s.A*(n:ℝ)^(-(10:ℝ)) ∧
    (SeparationLaw.displaced μ x.r.ν x.k).real (accepted x.root n s.K)ᶜ ≤
      s.A*(n:ℝ)^(-(10:ℝ))
  lag : ∀ i : ℕ, i+s.lag < w.P.card →
    let G := sequence μ p s f w
    2*(G (i+s.lag)).T ≤ ⌊s.η/2*(G i).T⌋ ∧
    (G (i+s.lag)).D*(G (i+s.lag)).W ≤ ((G i).W:ℝ)/2

end LPP.OverlapLemma
