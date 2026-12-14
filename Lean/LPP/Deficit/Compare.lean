module

public import LPP.Deficit.Gain
public import LPP.Deficit.Route
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Comparison with the mean score at fixed outer endpoints, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deficit
open Layer Priced Shape LowerTail Directional Contact Slab
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b z : Site}
    {p A c C : ℝ} {h : a ≤ b}

theorem mean_comparison (hμ : ConditionB μ) (hp : (∫ x,x ∂μ) < p) (hA : 0 < A)
    (h : a ≤ b)
    (h₀ : CanAttach μ (Shape.slope μ p) (price μ p) A C a b 0)
    (hz : CanAttach μ (Shape.slope μ p) (price μ p) A C a b z) (n : ℕ) :
    let d := Shape.slope μ p
    let q := price μ p
    2*n*(∫ ω, score d q A h ω ∂iid μ) +
      (∫ ω, |total d q A h 0 n ω - total d q A h z n ω| ∂iid μ) ≤ 8*C := by
  intro d q
  obtain ⟨k,D,iD,hD,eD⟩ := attached hμ h hA h₀ n
  obtain ⟨_,F,iF,hF,eF⟩ := attached hμ h hA hz n
  have iS := integrable_score d q A hμ k
  have iX := integrable_total d q A h 0 hμ n
  have iY := integrable_total d q A h z hμ n
  have bound : (∫ ω, total d q A h 0 n ω + total d q A h z n ω +
      |total d q A h 0 n ω - total d q A h z n ω| ∂iid μ) ≤
      ∫ ω, 2*(score d q A k ω + D ω + F ω) ∂iid μ := by
    refine integral_mono ((iX.add iY).add (iX.sub iY).abs) (((iS.add iD).add iF).const_mul 2) ?_
    intro ω
    dsimp only
    change _ ≤ 2*(score d q A k ω + D ω + F ω)
    obtain ⟨h₁,h₂⟩ := eD ω
    obtain ⟨h₃,h₄⟩ := eF ω
    change total d q A h 0 n ω ≤ score d q A k ω + D ω at h₂
    change total d q A h z n ω ≤ score d q A k ω + F ω at h₄
    rcases le_total (total d q A h 0 n ω) (total d q A h z n ω) with he|he
    · rw [abs_of_nonpos (sub_nonpos.mpr he)]
      linarith only [h₁,h₄]
    · rw [abs_of_nonneg (sub_nonneg.mpr he)]
      linarith only [h₃,h₂]
  have ig : Integrable (fun ω => |total d q A h 0 n ω - total d q A h z n ω|) (iid μ) :=
    (iX.sub iY).abs
  rw [integral_add (iX.fun_add iY) ig,integral_add iX iY,integral_const_mul,
    integral_add (iS.fun_add iD) iF,integral_add iS iD,
    mean_total d q A h 0 hμ,mean_total d q A h z hμ] at bound
  have hs : (∫ ω, score d q A k ω ∂iid μ) ≤ 0 := mean_score_nonpos A hμ hp k hA
  linarith only [bound,hD,hF,hs]

end LPP.Deficit
