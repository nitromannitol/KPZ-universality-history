module

public import LPP.BoundaryData.Measurable
public import LPP.BoundaryData.Scale
import Mathlib.Tactic.Linarith

/-! # Reading the three-path deviation estimate as boundary data -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Deviation Frequency Directional ReportAges
open ReportMarks (Data)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p α γ L ε K ℓ : ℝ} {σ : State} {k n : ℕ} {O : Source}

def response (μ : Measure ℝ) (sel : Option Site) (z : Data) (t₀ : ℤ) (k : ℕ) :=
  match sel with
  | none => ReportMarks.ordinaryDiff t₀ k z
  | some a => ReportMarks.markedDiff μ t₀ k a z

/-- No extra exceptional levels arise from choosing a cell, a height bin
or an observation grid after seeing the sample. -/
def Pass (μ : Measure ℝ) [IsProbabilityMeasure μ] (p L ℓ : ℝ) (n k : ℕ)
    (O : Source) (sel : Option Site) (σ : State) (r : ℕ) : Prop :=
  ∀ (g : Grid) (c : Cell) (z : Data) (t₀ : ℤ) (d b A b₀ γ₀ C B Y z₀ : ℝ),
    g.v = fraction (LPP.Contact.ρ μ p) → (g.W:ℝ) = Frequency.W μ p r →
    point O ∈ g.cell c → Tests μ σ z t₀ k n r g c d b A b₀ γ₀ C L B Y →
    response μ sel z t₀ k ∈ Ico z₀ (z₀+ℓ) →
    Good μ sel z t₀ k g c d b A (radius g L) (bound C γ₀ (radius g L)) z₀ ℓ

theorem time_le {r : ℕ} {g : Grid} (hn : 2 ≤ n) (hγ : γ ≤ 1)
    (ht : g.T = (2:ℤ)^r) (hr : (r:ℝ) ≤ γ*(Nat.log 2 n:ℝ)/2) :
    (g.T:ℝ) ≤ (n:ℝ)^(1/2:ℝ) := by
  have h₁ : 2*r ≤ Nat.log 2 n := by
    have h : (2:ℝ)*r ≤ Nat.log 2 n := by
      linarith only [hr,mul_le_mul_of_nonneg_right hγ
        (show 0 ≤ (Nat.log 2 n:ℝ) by positivity)]
    exact_mod_cast h
  have h₂ : ((2:ℕ)^r)^2 ≤ n := by
    rw [← pow_mul,mul_comm r]
    exact (Nat.pow_le_pow_right (by decide) h₁).trans (Nat.pow_log_le_self 2 (by omega))
  rw [ht,← Real.sqrt_eq_rpow,Real.le_sqrt (by positivity) (by positivity)]
  exact_mod_cast h₂

theorem passage_tests (hn : 2 ≤ n) (hγ : γ ≤ 1)
    (hdev : Simultaneous μ p α γ L ε K n k σ)
    (hcut : StrictCut.AllCuts μ k n K (1/2) ℓ σ)
    (ho : (O.1:ℝ) ≤ (n:ℝ)^K) :
    (meeting k O σ → Except μ p α γ ε n (Pass μ p L ℓ n k O none σ)) ∧
    (success μ k O σ → Except μ p α γ ε n (Pass μ p L ℓ n k O (some (point O)) σ)) := by
  constructor
  · intro hm
    obtain ⟨E,hE,h⟩ := (hdev O ho).1 hm
    refine ⟨E,hE,?_⟩
    intro r hr ht he g c z t₀ d b A b₀ γ₀ C B Y z₀ hv hw hc hT hz
    obtain ⟨hf,hj,hu⟩ := h r hr ht he
    have hst := (hcut g hT.valid (time_le hn hγ hT.time ht) O ho c hc).1 hm
    refine hT.ordinary hc hm ?_ ?_ ?_ hst hz <;> rw [hv,hw] <;> assumption
  intro hm
  obtain ⟨E,hE,h⟩ := (hdev O ho).2 hm
  refine ⟨E,hE,?_⟩
  intro r hr ht he g c z t₀ d b A b₀ γ₀ C B Y z₀ hv hw hc hT hz
  obtain ⟨hf,hj,hu⟩ := h r hr ht he
  have hst := (hcut g hT.valid (time_le hn hγ hT.time ht) O ho c hc).2 hm
  refine hT.marked hc hm ?_ ?_ ?_ hst hz <;> rw [hv,hw] <;> assumption

end LPP.BoundaryData
