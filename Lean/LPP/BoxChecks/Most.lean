module

public import LPP.BoxChecks.Visible
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Combining (10.1) with the old realization test on any subband -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.BoxChecks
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

variable {o : Source} {S U : Finset ℕ} {w : Raw} {δ : ℝ}

def adverse (G : ℕ → Grid) (t₀ : ℤ) (E : ℕ → Set Report)
    (S : Finset ℕ) (ε : ℝ) : Set Raw :=
  {w | ε*S.card < ((S.filter fun i => observe t₀ (G i) w ∉ E i).card:ℝ)}

def poor (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ₀ C B η L ℓ : ℝ)
    (J l : ℕ → ℕ) (D : ℕ → ℝ) (n k : ℕ) (K : ℝ) (S : Finset ℕ) (ε : ℝ) :=
  adverse (grid μ p J l D) (-startAge n K)
    (check μ p b₀ γ₀ C B η L ℓ J l D (-startAge n K) k) S ε

def failures (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ₀ C B η : ℝ)
    (J l : ℕ → ℕ) (D : ℕ → ℝ) (S : Finset ℕ) (ε : ℝ) :=
  levelFailure μ (grid μ p J l D) S η (ε/2) (defect μ p b₀ γ₀ C B J l D)

def Valid (μ : Measure ℝ) [IsProbabilityMeasure μ] (p B L : ℝ)
    (J l : ℕ → ℕ) (D : ℕ → ℝ) (n : ℕ) (S : Finset ℕ) : Prop :=
  ∀ i ∈ S, let g := grid μ p J l D i
           g.Valid ∧ radius g L ≤ g.D+2 ∧ D i+2 ≤ B ∧ 128*g.T ≤ n

theorem most (hn : 2 ≤ n) (hK : 1 ≤ K) (hu : u.Valid) (ht : 16*u.T ≤ n)
    (ho : kept u n K o) (hg : Valid μ p B L J l D n S)
    (hS : S ⊆ U) (hl : δ*Nat.log 2 n ≤ ε/2*S.card)
    (he : ∀ i ∈ S, let g := grid μ p J l D i
          (observe (-startAge n K) g w).2 = report (-startAge n K) g (g.locate (point o)) σ ∧
          (observe (-startAge n K) g w).1.2.1 = g.locate (point o))
    (hb : BoundaryTest.Most μ p n k K δ L ℓ (Shape.slope μ p) (Shape.price μ p) b₀ γ₀ C
      J l D U o σ w)
    (hf : halfTurn 0 (weights σ) ∉ failures μ p b₀ γ₀ C B η J l D S ε (point o)) :
    w ∉ poor μ p b₀ γ₀ C B η L ℓ J l D n k K S ε := by
  obtain ⟨E,hE,h⟩ := hb
  let G := grid μ p J l D
  let ω := halfTurn 0 (weights σ)
  let A := fun i => TestLayers.fail μ (boxAt G (point o) i) η
    (defect μ p b₀ γ₀ C B J l D i ((G i).locate (point o)))
  let Q := TestLayers.bad S A ω
  have hQ : (Q.card:ℝ) ≤ ε/2*S.card := le_of_not_gt hf
  let W := check μ p b₀ γ₀ C B η L ℓ J l D (-startAge n K) k
  let V := S.filter fun i => observe (-startAge n K) (G i) w ∉ W i
  have hsub : V ⊆ E ∪ Q := by
    intro i hi
    obtain ⟨hi,hv⟩ := Finset.mem_filter.mp hi
    rw [Finset.mem_union,or_iff_not_imp_left]
    intro hnE
    by_contra hq
    have ha : ω ∉ A i := fun a => hq (Finset.mem_filter.mpr ⟨hi,a⟩)
    obtain ⟨h₁,h₂,h₃,h₄⟩ := hg i hi
    obtain ⟨he₁,he₂⟩ := he i hi
    apply hv
    constructor
    · exact h i (hS hi) hnE h₁ h₂ (tested h₁ h₃ (fun hh => ha (Or.inl hh)) _ rfl)
    change (observe _ (G i) w).2.2 ∈ fresh μ p b₀ γ₀ C B η J l D i
      (observe _ (G i) w).1.2.1
    rw [he₁,he₂]
    exact (fresh_report hn hK hu ht ho h₁ h₄).mpr (by
      by_contra ht'
      exact ha (Or.inr ht'))
  have hv : (V.card:ℝ) ≤ E.card+Q.card := by
    exact_mod_cast (Finset.card_le_card hsub).trans (Finset.card_union_le ..)
  change ¬ε*S.card < (V.card:ℝ)
  apply not_lt.mpr
  linarith only [hQ,hl,hE,hv]

end LPP.BoxChecks
