module

public import LPP.Passing.Spec
public import LPP.Passing.Criteria
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Density and overlap from the same observable tests on a band -/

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

def coefficient (a m : ℝ) := a * PrefixTests.bound m

theorem coefficient_pos (ha : 0 < a) (hm : 0 < m) : 0 < coefficient a m :=
  mul_pos ha (PrefixTests.bound_pos hm)

theorem density
    (h : Anchor μ x.r.p G i q κ z η b₀ γ C₀ R C₁ C B₀ σ₀ L (ρ^2) m a)
    (hF : ∀ c, PrefixFrequency.Offer μ (q.move c) L ρ m a (F i c))
    (ha : 0 < a) (hℓ : x.ℓ ≤ Frequency.F μ x.r.p i)
    (hy : y ∈ goodReport x q L (F i)) :
    ENNReal.ofReal (coefficient a m) * ENNReal.ofReal (x.ℓ/Frequency.F μ x.r.p i) ≤
      (x.pair (G i) y).1 := by
  rw [← h.cost,← h.grid_eq,coefficient,ENNReal.ofReal_mul ha.le]
  exact (hF y.1.2.1).report_lower (h.geometry _) hy ha (h.cost.symm ▸ hℓ)

theorem shared
    (h : ∀ i ∈ S, Anchor μ p G i (P i) κ z η b₀ γ C₀ R C₁ C B₀ σ₀ L (ρ^2) m a)
    (hF : ∀ i ∈ S, Coherent μ (P i) L ρ m a (F i)) (ha : 0 < a) :
    Shared μ p G S (fun x => reports x P L F) η (coefficient a m) := by
  intro i hi g hg hn ht hw x x' he hℓ y hy y' hy' M hM hV hW
  have hf := h i hi
  have hs := hf.small hg hn ht hw y.1.2.1
  rw [← hf.grid_eq] at hn hV hW ⊢
  rw [← hf.cost] at hℓ hV hW
  rw [coefficient,ENNReal.ofReal_mul ha.le]
  exact (hF i hi).report_common hg hn hs (hf.geometry _) (hf.geometry _) hy hy'
    he hℓ ha hM hV hW

theorem most
    (h : ∀ i ∈ S, Anchor μ x.r.p (grid μ x.r.p J l D) i (P i) κ z η b₀ γ C₀ R C₁ C
      (bound Cfull γ (window l₀ L₀)) σ₀ (window l₀ L₀) (ρ^2) m a)
    (hF : Family μ S (grid μ x.r.p J l D) (fun i c => (P i).move c)
      (window l₀ L₀) ρ m a η F)
    (hl : ∀ i ∈ S, l i = l₀) (ha : 0 < a)
    (hℓ : ∀ i ∈ S, x.ℓ ≤ Frequency.F μ x.r.p i)
    (hv : rare x (grid μ x.r.p J l D) S (former x J l D b₁ γ Cfull Bfull L₀)
      (ε/3) (M*(x.n:ℝ)^(-(10:ℝ))))
    (hw : rare x (grid μ x.r.p J l D) S (CentralChecks.lines μ x.r.p b₀ γ C₀ R C₁
      (η/2) (grid μ x.r.p J l D)) (ε/3) (20*(x.n:ℝ)^(-(10:ℝ))))
    (hf : rare x (grid μ x.r.p J l D) S (readout F) (ε/3) (4*(x.n:ℝ)^(-(10:ℝ)))) :
    Most x (grid μ x.r.p J l D) S (reports x P (window l₀ L₀) F)
      ε (M+24) (coefficient a m) := by
  refine ⟨fun i hi => PrefixCells.measurableSet_goodReport (hF.ok i hi) x,
    fun _ _ _ hy => unflagged hy,assemble hv hw hf ?_,?_⟩
  · intro i hi y hy hs he ht
    exact criteria (h i hi) (hl i hi) hy hs he ht
  intro i hi y hy
  exact density (h i hi) (hF.ok i hi) ha (hℓ i hi) hy

end LPP.Passing
