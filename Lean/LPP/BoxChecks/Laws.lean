module

public import LPP.BoxChecks.Most
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Both laws of the joint report test -/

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

variable {v M δ : ℝ} {S U : Finset ℕ}

def cost (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (u : Grid) (n k : ℕ) (K ℓ : ℝ) (E : Set Raw) (M : ℝ) : Prop :=
  (ν : Measure State).real {σ | σ ∉ flag u n k K ∧
    usual (-startAge n K) u n k K ℓ σ ∈ E} ≤ M ∧
  (truncated μ ν u n k K).real {a | shifted μ (-startAge n K) k ℓ a ∈ E} ≤ M

theorem combine (hμ : ConditionB μ) (r : Realization μ v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hu : u.Valid) (ht : 16*u.T ≤ n)
    (hg : Valid μ p B L J l D n S) (hS : S ⊆ U) (hl : δ*Nat.log 2 n ≤ ε/2*S.card)
    (hb : (r.ν : Measure State).real {σ | ¬ BoundaryTest.Ordinary μ p n k K δ L ℓ
      (Shape.slope μ p) (Shape.price μ p) b₀ γ₀ C J l D U u σ} ≤ M ∧
      (truncated μ r.ν u n k K).real {a | ¬ BoundaryTest.Shifted μ p n k K δ L ℓ
      (Shape.slope μ p) (Shape.price μ p) b₀ γ₀ C J l D U a} ≤ M)
    (hf : Rare μ r.ν u n k K 10 (failures μ p b₀ γ₀ C B η J l D S ε)) :
    cost μ r.ν u n k K ℓ (poor μ p b₀ γ₀ C B η L ℓ J l D n k K S ε)
      (M+4*(n:ℝ)^(-(10:ℝ))) := by
  let := truncated_finite hμ r u n k K
  constructor
  · refine le_trans ?_ ((measureReal_union_le ..).trans (add_le_add hb.1 hf.1))
    refine measureReal_mono ?_
    rintro s ⟨hflag,hbad⟩
    obtain ⟨o,hm,ho⟩ := not_not.mp hflag
    by_contra h
    obtain ⟨h₁,h₂⟩ := not_or.mp h
    exact most hn hK hu ht ho hg hS hl
      (by intro i _ g; rw [observe_kept hm ho]; exact ⟨rfl,rfl⟩)
      (not_not.mp h₁ o hm ho) (fun hh => h₂ ⟨o,hm,ho,hh⟩) hbad
  refine le_trans ?_ ((measureReal_union_le ..).trans (add_le_add hb.2 hf.2))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [ae_truncated μ r.ν u n k K] with a ha hbad
  by_contra h
  obtain ⟨h₁,h₂⟩ := not_or.mp h
  exact most hn hK hu ht ha.1 hg hS hl (fun _ _ => ⟨rfl,rfl⟩)
    (not_not.mp h₁) h₂ hbad

end LPP.BoxChecks
