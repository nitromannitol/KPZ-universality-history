module

public import LPP.Passing.Result
public import LPP.BoxChecks.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Common choice of tests across terminal separations -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Passing
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers Priced RewardTubes ReportGrid
open ReportAges Reports ReportLaw BoundaryData
open BoundaryTest (grid)
open Profile (Realization)
open SeparationLaw (Source Sample point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b₀ γ₀ C B η ε L ℓ K : ℝ}
    {J l : ℕ → ℕ} {D : ℕ → ℝ} {i k n : ℕ} {g u : Grid} {c : Cell} {σ : State}

open InnerBox CommonPrefix RewardTrial BoxChecks

variable {G : ℕ → Grid} {S : Finset ℕ} {E : ℕ → Cell → Set ArrayEnv}
    {v ρ R C₀ C₁ α : ℝ} {o : Source} {w : Raw} {q : Plan} {ω : ArrayEnv}

open ReportRatio (Model)
open PrefixFrequency (readout Family)
open PrefixCells (goodReport typicalReport Geometry Coherent)

variable {x : Model μ} {P : ℕ → Plan} {V W : ℕ → Set Report}
    {F : ℕ → Cell → Set ArrayEnv} {M a m Δ γ ξ β B₀ C₂ : ℝ}

open PlanChoice (Anchor window gridFrame)
variable {z L₀ κ b₁ Cfull Bfull σ₀ : ℝ} {l₀ : ℕ}
    {y y' : Report} {x' : Model μ} {T : Model μ → ℕ → Set Report}

variable {p₀ p₁ V₀ b d d₀ d₁ θ ζ c₀ : ℝ} {I r : ℕ} {N : ℤ} {X Y : Finset ℕ}

structure Applies (x : Model μ) (p V₀ : ℝ) (n : ℕ) (K b : ℝ) : Prop where
  speed : x.r.p = p
  constant : x.r.C ≤ V₀
  size : x.n = n
  cutoff : x.K = K
  bin : x.ℓ = (n:ℝ)^(-b)
  left : n ≤ x.k
  right : x.k ≤ n^2

def Uniform (μ : Measure ℝ) [IsProbabilityMeasure μ] (p V₀ : ℝ) (n : ℕ) (K b : ℝ)
    (G : ℕ → Grid) (S : Finset ℕ) (ε M η d : ℝ) :=
  ∃ T : Model μ → ℕ → Set Report,
    (∀ x : Model μ, Applies x p V₀ n K b → Most x G S (T x) ε M d) ∧
    ((∀ i ∈ S, (G i).Principal) → Shared μ p G S T η d)

theorem family
    (hm : 0 < m) (hρ : ρ ∈ Ioc (0:ℝ) (1/200)) (ha : 0 < a)
    (ht : ∀ i ∈ S, (G i).T = 2^i)
    (h : ∀ i ∈ S, Anchor μ p G i (P i) κ z η b₀ γ C₀ R C₁ C B₀ σ₀ L (ρ^2) m a) :
    ∃ F, Family μ S G (fun i c => (P i).move c) L ρ m a η F ∧
      ((∀ i ∈ S, (G i).Principal) →
        Shared μ p G S (fun x => reports x P L F) η (coefficient a m)) := by
  by_cases hp : ∀ i ∈ S, (G i).Principal
  · obtain ⟨F,hF,hc⟩ := PlanChoice.coherent_offers hm hρ.1 hρ.2 ht hp h
    exact ⟨F,hF,fun _ => shared h hc ha⟩
  obtain ⟨F,hF⟩ := PlanChoice.offers hm hρ.1 hρ.2 ht h
  exact ⟨F,hF,fun hh => (hp hh).elim⟩

structure Scales (μ : Measure ℝ) [IsProbabilityMeasure μ] (p α B : ℝ)
    (n : ℕ) (b : ℝ) (J l : ℕ → ℕ) (D : ℕ → ℝ) (S : Finset ℕ)
    (I : ℕ) (N : ℤ) (l₀ : ℕ) (d₀ d₁ : ℝ) : Prop where
  index : ∀ i ∈ S, I ≤ i ∧ i ≤ Nat.log 2 n ∧ i ∈ records μ p α
  size : ∀ i ∈ S, N ≤ (2:ℤ)^i
  record : ∀ i ∈ S, IsRecord μ p (dyadic_pos i) α B
  valid : ∀ i ∈ S, (grid μ p J l D i).Valid
  mesh : ∀ i ∈ S, l i = l₀
  radius : ∀ i ∈ S, D i ∈ Icc d₀ d₁
  time : ∀ i ∈ S, 128*(grid μ p J l D i).T ≤ n
  cost : ∀ i ∈ S, (n:ℝ)^(-b) ≤ Frequency.F μ p i

def BoundaryRate (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ V₀ K α γ₀ ζ ε c₀ b M : ℝ)
    (n : ℕ) (b₁ γ Cfull Bfull L₀ : ℝ) :=
  ∀ {v : ℝ} (r : Realization μ v), r.p ∈ Icc p₀ p₁ → r.C ≤ V₀ →
    ∀ k : ℕ, n ≤ k → k ≤ n^2 → ∀ {m : ℕ} {X Y : Finset ℕ},
    Bands μ r.p α γ₀ ζ (Nat.log 2 n) m X Y → ∀ S ⊆ X ∪ Y, c₀*Nat.log 2 n ≤ (S.card:ℝ) →
    ∀ {u : Grid}, u.Valid → 16*u.T ≤ n → ∀ (J l : ℕ → ℕ) (D : ℕ → ℝ),
    (∀ i ∈ S, let g := grid μ r.p J l D i
              g.Valid ∧ radius g L₀ ≤ g.D+2 ∧ D i+2 ≤ Bfull) →
    cost μ r.ν u n k K ((n:ℝ)^(-b))
      (poor μ r.p b₁ γ Cfull Bfull (1/2) L₀ ((n:ℝ)^(-b)) J l D n k K S (ε/3))
      (M*(n:ℝ)^(-(10:ℝ)))

def Separates (μ : Measure ℝ) [IsProbabilityMeasure μ] (n : ℕ) (K η ρ ε c₀ : ℝ) :=
  ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) → c₀*Nat.log 2 n ≤ (S.card:ℝ) →
    ∀ {G P L m a F}, Family μ S G P L ρ m a η F →
    (∀ i ∈ S, 128*(G i).T ≤ (n:ℤ)) →
    ∀ {g : Grid}, g.Valid → 16*g.T ≤ (n:ℤ) →
    ∀ {v : ℝ} (r : Realization μ v) (k : ℕ) (ℓ : ℝ),
      cost μ r.ν g n k K ℓ (adverse G (-startAge n K) (readout F) S (ε/3))
        (4*(n:ℝ)^(-(10:ℝ)))

end LPP.Passing
