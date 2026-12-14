module

public import LPP.Passing.Uniform
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Frequency on a prescribed band of record heights -/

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

theorem uniform
    (hp : p ∈ Icc p₀ p₁)
    (hb : Bands μ p α γ₀ ζ (Nat.log 2 n) r X Y)
    (hs : S ⊆ X ∪ Y) (hc : c₀*Nat.log 2 n ≤ (S.card:ℝ))
    (hd : Scales μ p α B n b J l D S I N l₀ d₀ d₁)
    (hv : BoundaryRate μ p₀ p₁ V₀ K α γ₀ ζ ε c₀ b M n b₁ γ Cfull (d₁+2) L₀)
    (hw : CentralChecks.RegularBand μ p₀ p₁ V₀ K α c₀ (ε/3) b₀ γ C₀ R C₁ (η/2) I)
    (hf : Separates μ n K η ρ ε c₀)
    (hm : 0 < m) (hρ : ρ ∈ Ioc (0:ℝ) (1/200)) (ha : 0 < a)
    (h : ∀ i ∈ S, Anchor μ p (grid μ p J l D) i (P i) κ z η b₀ γ C₀ R C₁ C
      (bound Cfull γ (window l₀ L₀)) σ₀ (window l₀ L₀) (ρ^2) m a) :
    Uniform μ p V₀ n K b (grid μ p J l D) S ε (M+24) η (coefficient a m) := by
  obtain ⟨F,hF,hu⟩ := family hm hρ ha (fun _ _ => rfl) h
  refine ⟨fun x => reports x P (window l₀ L₀) F,?_,hu⟩
  intro x hx
  obtain ⟨rfl,hV,rfl,rfl,hbin,hl,hr⟩ := hx
  have hv' := hv x.r hp hV x.k hl hr hb S hs hc x.hp x.ht J l D (by
    intro i hi g
    refine ⟨hd.valid i hi,?_,add_le_add_left (hd.radius i hi).2 _⟩
    have hh := h i hi
    rw [PlanChoice.grid_window (hd.mesh i hi)]
    exact hh.radius.trans_eq (by rw [hh.grid_eq]))
  have hw' := hw x.hn x.r hp hV hd.index hc (grid μ x.r.p J l D)
    (fun i hi => ⟨hd.valid i hi,rfl,hd.time i hi⟩) x.hp x.ht x.k x.ℓ
  have hf' := hf (fun i hi => (hd.index i hi).2.1) hc hF hd.time x.hp x.ht x.r x.k x.ℓ
  refine most (b₁:=b₁) (Bfull:=d₁+2) h hF hd.mesh ha (fun i hi => ?_) ?_ hw' hf'
  · rw [hbin]
    exact hd.cost i hi
  unfold rare former
  rw [hbin]
  exact hv'

end LPP.Passing
