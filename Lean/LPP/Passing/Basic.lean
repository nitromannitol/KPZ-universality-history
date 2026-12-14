module

public import LPP.CentralChecks.Laws
public import LPP.PrefixCells.Model
public import LPP.PrefixFrequency.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # From the three frequency estimates to one test on actual reports -/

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

def rare (x : Model μ) (G : ℕ → Grid) (S : Finset ℕ) (V : ℕ → Set Report) (ε M : ℝ) :=
  cost μ x.r.ν x.root x.n x.k x.K x.ℓ (adverse G x.t₀ V S ε) M

theorem rare.inter (h : rare x G S V ε M) (h' : rare x G S W ξ B) :
    rare x G S (fun i => V i ∩ W i) (ε+ξ) (M+B) :=
  CentralChecks.combine x.hμ x.r h h'

theorem adverse_mono {t : ℤ} (hV : ∀ i ∈ S, observe t (G i) w ∈ V i → observe t (G i) w ∈ W i)
    (hw : w ∈ adverse G t W S ε) : w ∈ adverse G t V S ε := by
  simp only [adverse,mem_ofPred_eq] at hw ⊢
  refine lt_of_lt_of_le hw (Nat.cast_le.mpr (Finset.card_le_card ?_))
  intro i hi
  obtain ⟨hi,h⟩ := Finset.mem_filter.mp hi
  exact Finset.mem_filter.mpr ⟨hi,fun hh => h (hV i hi hh)⟩

theorem rare.mono_typical (h : rare x G S V ε M)
    (hW : ∀ i ∈ S, ∀ y ∈ V i, y ∈ typicalReport μ x.t₀ (G i) → y ∈ W i) :
    rare x G S W ε M := by
  obtain ⟨hl,hr⟩ := PrefixCells.typical_both x.hμ x.r.law x.r.interior x.r.limit x.t₀ G
    x.root x.n x.k x.K x.ℓ
  let := truncated_finite x.hμ x.r x.root x.n x.k x.K
  constructor
  · refine le_trans ?_ h.1
    apply ENNReal.toReal_mono (measure_ne_top _ _)
    apply measure_mono_ae
    filter_upwards [hl] with s hs hh
    exact ⟨hh.1,adverse_mono (fun i hi hy => hW i hi _ hy (hs i)) hh.2⟩
  refine le_trans ?_ h.2
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [hr] with b hb hh
  exact adverse_mono (fun i hi hy => hW i hi _ hy (hb i)) hh

def reports (x : Model μ) (P : ℕ → Plan) (L : ℝ)
    (F : ℕ → Cell → Set ArrayEnv) (i : ℕ) := goodReport x (P i) L (F i)

theorem unflagged {y : Report} (h : y ∈ reports x P L F i) : y.1.1 = false := h.1.1.1.1

theorem assemble (hv : rare x G S V (ε/3) (M*(x.n:ℝ)^(-(10:ℝ))))
    (hw : rare x G S W (ε/3) (20*(x.n:ℝ)^(-(10:ℝ))))
    (hf : rare x G S (readout F) (ε/3) (4*(x.n:ℝ)^(-(10:ℝ))))
    (hr : ∀ i ∈ S, ∀ y ∈ V i, y ∈ W i → y ∈ readout F i →
      y ∈ typicalReport μ x.t₀ (G i) → y ∈ reports x P L F i) :
    rare x G S (reports x P L F) ε ((M+24)*(x.n:ℝ)^(-(10:ℝ))) := by
  have h := (hv.inter hw).inter hf
  rw [show ε/3+ε/3+ε/3 = ε by ring,
    show ∀ z : ℝ, M*z+20*z+4*z = (M+24)*z by intro z; ring] at h
  exact h.mono_typical fun i hi y hy => hr i hi y hy.1.1 hy.1.2 hy.2

end LPP.Passing
