module

public import LPP.PieceTest.Regularity
public import LPP.BoundaryTest.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The interior and exterior checks on the same observation, pp. 118–119 -/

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

def defect (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ₀ C B : ℝ)
    (J l : ℕ → ℕ) (D : ℕ → ℝ) :=
  PieceTest.miss μ p b₀ γ₀ C B (1/2) (grid μ p J l D) (fun i => (grid μ p J l D i).intercept)

theorem tested {ω : ArrayEnv} (hg : (grid μ p J l D i).Valid) (hD : D i+2 ≤ B)
    (hω : ω ∉ defect μ p b₀ γ₀ C B J l D i c) (z : ReportMarks.Data) (hz : z.2 = ω) :
    Tested μ z (grid μ p J l D i) c (Shape.slope μ p) (Shape.price μ p)
      (F μ p i) b₀ γ₀ C := by
  intro o _
  let G := grid μ p J l D i
  have hr := not_not.mp hω o
  have hx : G.X c = x (velocity μ p) (G.intercept c) (W μ p i) := funext (G.X_eq c)
  have ht : ((G.T:ℝ)/2) = (1/2:ℝ)*2^i := by
    change (((2:ℤ)^i:ℤ):ℝ)/2 = _
    push_cast
    ring
  have hp := hg.time
  rw [hz,hx,ht]
  constructor
  · intro s t hs hst ht
    unfold lower at hs
    unfold upper at ht
    exact hr.upper s t (by omega) hst (by omega)
  intro a b ha hb hm h₁ h₂
  unfold lower at ha
  unfold upper at hb
  exact hr.lower a b (by omega) (by omega) hm (h₁.trans hD) (h₂.trans hD)

def fresh (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ₀ C B η : ℝ)
    (J l : ℕ → ℕ) (D : ℕ → ℝ) (i : ℕ) (c : Cell) : Set ArrayEnv :=
  RewardTrial.tolerable μ ((grid μ p J l D i).box c) η (defect μ p b₀ γ₀ C B J l D i c)ᶜ

theorem reads_fresh :
    let G := grid μ p J l D i
    Reads (layers (G.tc c-8*G.T) (G.tc c+8*G.T) \ G.box c)
      (fresh μ p b₀ γ₀ C B η J l D i c) := by
  have h := PieceTest.reads_miss μ p b₀ γ₀ C B (1/2) (grid μ p J l D)
    (fun i => (grid μ p J l D i).intercept) i c
  exact RewardTrial.reads_tolerable μ _ _ ⟨h.1.compl,fun x y he => not_congr (h.2 x y he)⟩

def check (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ₀ C B η L ℓ : ℝ)
    (J l : ℕ → ℕ) (D : ℕ → ℝ) (t₀ : ℤ) (k i : ℕ) : Set Report :=
  let g := grid μ p J l D i
  BoundaryTest.test μ t₀ k g (Shape.slope μ p) (Shape.price μ p)
    (F μ p i) (radius g L) (bound C γ₀ (radius g L)) ℓ ∩
    {y | y.2.2 ∈ fresh μ p b₀ γ₀ C B η J l D i y.1.2.1}

theorem measurableSet_check (hμ : ConditionB μ) {t₀ : ℤ} :
    MeasurableSet (check μ p b₀ γ₀ C B η L ℓ J l D t₀ k i) := by
  refine (BoundaryTest.measurableSet_test hμ ..).inter ?_
  rw [measurableSet_setOfPred]
  apply measurable_from_prod_countable_right
  rintro ⟨f,c,j⟩
  apply measurableSet_setOfPred.mp
  exact (reads_fresh (μ:=μ) (p:=p) (b₀:=b₀) (γ₀:=γ₀) (C:=C) (B:=B)
    (η:=η) (J:=J) (l:=l) (D:=D) (i:=i) (c:=c)).1.preimage measurable_snd

end LPP.BoxChecks
