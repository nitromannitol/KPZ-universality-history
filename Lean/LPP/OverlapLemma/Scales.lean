module

public import LPP.OverlapLemma.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The two subcollections satisfy all the scale cutoffs -/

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

variable {S : Finset ℕ} {I' : ℕ} {N' : ℤ}

theorem scales (h : Levels μ p α B γ ζ ξ D R b n m l j J I N P Q)
    (hs : S ⊆ P ∪ Q) (hi : I' ≤ I) (ht : N' ≤ N)
    (hd : ∀ i ∈ S, radii (W μ p) P j D R i ∈ Icc d e) :
    Scales μ p α B n b (fun _ => J) (fun _ => l) (radii (W μ p) P j D R) S I' N' l d e := by
  refine ⟨?_,fun i hh => ht.trans (h.height i (hs hh)),fun i hh => h.record i (hs hh),
    fun i hh => h.valid i (hs hh),fun _ _ => rfl,hd,fun i hh => h.time i (hs hh),
    fun i hh => h.cost i (hs hh)⟩
  intro i hh
  have he := h.indexed i (hs hh)
  exact ⟨hi.trans he.1,he.2⟩

theorem power {ξ' : ℝ} (hξ : 0 < ξ) (hξ' : 0 < ξ') (K : ℝ) :
    ∃ b : ℝ, 0 < b ∧ 10+20*(K+5) < b*(ξ/(1+ξ)) ∧
      10+20*(K+5) < b*(ξ'/(1+ξ')) := by
  let C := 10+20*(K+5)
  obtain ⟨b,hb⟩ := exists_gt (max 0 (max (C/(ξ/(1+ξ))) (C/(ξ'/(1+ξ')))))
  obtain ⟨h₀,h₁,h₂⟩ := (max_lt_iff.mp hb).imp_right max_lt_iff.mp
  exact ⟨b,h₀,(div_lt_iff₀ (by positivity)).mp h₁,(div_lt_iff₀ (by positivity)).mp h₂⟩

end LPP.OverlapLemma
