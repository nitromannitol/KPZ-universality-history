module

public import LPP.PieceTest.Witness
public import LPP.PieceTest.Budget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Double exponential probability error for the one-ended connections -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ω : ArrayEnv}
    {p₀ p₁ p α C θ κ η d R K ξ τ c A W H B : ℝ} {l U : ℤ} {hU : 0 < U} {j : ℕ}

theorem witness_ends (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (h : Rates θ η κ ξ τ) (hθ : 0 < θ) (hd : 0 < d) (hη : 0 < η)
    (hR : 0 ≤ R) (hb : Budget θ d η R K ξ τ j)
    (hk : Comparable A W (costScale μ p hU) (width μ p hU) K)
    (hs : K*B ≤ R) (ht : H/U ≤ decay 1 j)
    (ha : 1/A ≤ (1/6)*decay ξ j) (hw : ∀ a, ω a ∈ Icc (0:ℝ) 1)
    (hi : Witness μ p hU l c R θ d η (decay (-ξ) j) ω) :
    Ends μ ω (x (velocity μ p) c W) (Shape.slope μ p) (Shape.price μ p)
      A B H (decay ξ j/3) l (l+U) := by
  obtain ⟨⟨σ,rfl,h₁⟩,⟨σ',he,h₂⟩⟩ := hi
  have he' : environment σ' = halfTurn 0 (environment σ) := congrArg (halfTurn 0) he
  exact both_ends hk (setup hμ hp h hθ hd hη hR hb h₁) (setup hμ hp h hθ hd hη hR hb h₂)
    he' hw hs ht hb.energy hb.span (by linarith only [hb.time,ha])

theorem grow (hξ : 0 < ξ) (j : ℕ) : 1 ≤ decay (-ξ) j := by
  rw [decay,neg_neg]
  exact Real.one_le_rpow (by norm_num) (by positivity)

theorem witness_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ d η D e χ : ℝ, 0 < θ ∧ 0 < d ∧ 0 < η ∧ 0 < D ∧ 0 < e ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ ν : ProbabilityMeasure State,
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      Profile.MaxBound μ p ν C → ∀ {U : ℤ} (hU : 0 < U), IsRecord μ p hU α B →
      ∀ (l : ℤ) (c R ξ : ℝ), 0 ≤ R → 0 < ξ → ∀ j : ℕ,
        (iid μ).real {ω | ¬Witness μ p hU l c R θ d η (decay (-ξ) j) ω} ≤
          D*Real.exp (-e*(2:ℝ)^(ξ*χ*j)) := by
  obtain ⟨θ,d,η,D,e,χ,hθ,hd,hη,hD,he,hχ,hh⟩ := input_tail hμ hp₀ hI hC hα hB
  refine ⟨θ,d,η,2*D,e,χ,hθ,hd,hη,by positivity,he,hχ,?_⟩
  intro p hp ν hn hl hm U hU hr l c R ξ hR hξ j
  have h := witness_bound hn (fun i f =>
    hh p hp ν hn hl hm hU hr i f R _ hR (grow hξ j)) l c
  rw [decay_pow,show decay (-ξ*χ) j = (2:ℝ)^(ξ*χ*j) by rw [decay,show -(-ξ*χ) = ξ*χ by ring],← mul_assoc 2 D] at h
  exact h

end LPP.PieceTest
