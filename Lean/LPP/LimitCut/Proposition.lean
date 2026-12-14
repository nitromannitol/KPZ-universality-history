module

public import LPP.LimitCut.Window
public import LPP.LimitCut.Transfer
public import LPP.TightGrid.Proposition
public import LPP.DualRatio.Proposition
import Mathlib.Tactic.Linarith

/-! # The maximum in the limiting metric composition law is attained, T1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LimitCut
open Landscape Layer Shape Contact TightGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure Landscape.Field}
  {v α β d b R θ ψ c B s t u x y z : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a i w : Site}

theorem composition_of_windows {M : Landscape.Field}
    (h : ∀ n : ℕ, 2 ≤ (n:ℝ) → OnWindow n M) : Composition M := by
  intro s u t hsu hut x y
  have hall (z : ℝ) :
      (M (atTimes hsu (x,z)) + M (atTimes hut (z,y)) ≤ M (atTimes (hsu.trans hut) (x,y))) ∧
      ∃ w : ℝ, M (atTimes hsu (x,w)) + M (atTimes hut (w,y)) =
        M (atTimes (hsu.trans hut) (x,y)) := by
    have ht : Tendsto (fun n : ℕ => (n:ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
    have hd : Tendsto (fun n : ℕ => 1/(n:ℝ)) atTop (𝓝 0) := tendsto_const_nhds.div_atTop ht
    suffices ∀ᶠ n : ℕ in atTop, 2 ≤ (n:ℝ) ∧ |s| < n ∧ |u| < n ∧ |t| < n ∧
        |x| < n ∧ |z| < n ∧ |y| < n ∧ 1/(n:ℝ) < u-s ∧ 1/(n:ℝ) < t-u by
      obtain ⟨n,hn,h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈⟩ := this.exists
      exact h n hn hsu hut x z y h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈
    filter_upwards [ht.eventually (eventually_ge_atTop 2),ht.eventually (eventually_gt_atTop |s|),
      ht.eventually (eventually_gt_atTop |u|),ht.eventually (eventually_gt_atTop |t|),
      ht.eventually (eventually_gt_atTop |x|),ht.eventually (eventually_gt_atTop |z|),
      ht.eventually (eventually_gt_atTop |y|),hd.eventually (gt_mem_nhds (sub_pos.mpr hsu)),
      hd.eventually (gt_mem_nhds (sub_pos.mpr hut))] with n hn h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈
    exact ⟨hn,h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈⟩
  refine ⟨(hall 0).2,?_⟩
  rintro _ ⟨z,rfl⟩
  exact (hall z).1

/-- Every weak subsequential limit, simultaneously at all real times and
stations. The exceptional null set is independent of the cut. -/
theorem composition (hμ : ConditionB μ) (hα : 0 < α) (hβ : 0 < β) (d : ℝ)
    {k : ℕ → ℕ} (hk : Tendsto k atTop atTop)
    (hν : Tendsto (fun n => fieldLaw μ (velocity μ d) α β d
      (intercept (simplex μ) d) (k n)) atTop (𝓝 ν)) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), Composition M := by
  have hall : ∀ᵐ M ∂(ν : Measure Landscape.Field),
      ∀ n : ℕ, 2 ≤ (n:ℝ) → OnWindow n M := by
    refine ae_all_iff.mpr fun n => ae_all_iff.mpr fun hn => transfer hk hν (OnWindow n) ?_
    intro ε hε
    obtain ⟨θ,ψ,c,_,hψ,hc,h⟩ := fixed_short hμ (DualRatio.local_ratio hμ) hα hβ d hn
    obtain ⟨B,hB,hg⟩ := h ε hε
    exact ⟨fun N ω => Fixed N (velocity μ d) α β d (intercept (simplex μ) d) n θ B ω ∧
      Short N (velocity μ d) α β d (intercept (simplex μ) d) n ψ c B ω,
      hg,fun _ _ _ hj hu hf => on_window hn hψ hc hB hα hβ hj hu hf⟩
  exact hall.mono fun _ => composition_of_windows

end LPP.LimitCut
