module

public import LPP.TightGrid.Fixed
public import LPP.TightGrid.Short
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Joint tightness of the fixed-cut and short-path multipliers, p. 145 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b c v R θ ψ B U X : ℝ}
  {ω : Site → ℝ} {s T : ℤ} {N : ℕ} {a z : Site}

open scoped Topology

/-- The Hölder exponents can be fixed before the size of the compact set. -/
theorem fixed_short_all (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hα : 0 < α) (hβ : 0 < β) (d : ℝ) :
    ∃ θ ψ : ℝ, θ ∈ Ioc (0:ℝ) 1 ∧ 0 < ψ ∧ ∀ R : ℝ, 2 ≤ R →
    ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∃ B : ℝ, 1 ≤ B ∧ ∀ᶠ N : ℕ in atTop,
    (iid μ).real {ω | ¬ (Fixed N (velocity μ d) α β d (intercept (simplex μ) d) R θ B ω ∧
      Short N (velocity μ d) α β d (intercept (simplex μ) d) R ψ c B ω)} ≤ ε := by
  have hp := mean_lt_label hμ d
  have hi : (1/4:ℝ) ∈ Ioo (0:ℝ) 1 := by constructor <;> norm_num
  have hx : label μ d ∈ Icc (label μ d) (label μ d) := ⟨le_rfl,le_rfl⟩
  obtain ⟨D,hD,hd⟩ := all_records hμ hp le_rfl
  obtain ⟨θ,F,a,b,hθ,_,ha,hb,hf⟩ := fixed_tail hμ hp le_rfl hi hD
  obtain ⟨ψ,z,K,M,hψ,hz,hK,_,hm⟩ := upper_tail hμ hp le_rfl hi hD
  obtain ⟨P,Q,_,_,hq⟩ := window_communicates hμ hp le_rfl
  refine ⟨θ,ψ,hθ,hψ,?_⟩
  intro R hR
  obtain ⟨S,l,u,hS,hl,hu,ht⟩ := fits hμ hr hα hβ d hR
  obtain ⟨U,hU,hfixed⟩ := hf S hS
  refine ⟨l*z*l,by positivity,?_⟩
  intro ε hε
  have h₁ : Tendsto (fun y : ℝ => M*Real.exp (-Real.log 2*y)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero,id_eq] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        (tendsto_id.const_mul_atTop (Real.log_pos (by norm_num : (1:ℝ) < 2)))).const_mul M
  have h₂ : Tendsto (fun y : ℝ => F*Real.exp (-a*y^b)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero,id_eq] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        ((tendsto_rpow_atTop hb).const_mul_atTop ha)).const_mul F
  obtain ⟨y,hy,he⟩ := ((eventually_ge_atTop 1).and
    ((h₁.add h₂).eventually (Iio_mem_nhds (by simpa only [add_zero] using hε :
      (0:ℝ)+0 < ε)))).exists
  have hy' := zero_lt_one.trans_le hy
  let B := max 1 (max (u*(K*y)*Real.log (2+S)) (max (U*y*u) (U*y*u*u^θ)))
  refine ⟨B,le_max_left ..,?_⟩
  filter_upwards [eventually_gt_atTop (0:ℕ),tendsto_natCast_atTop_atTop.eventually
    (eventually_ge_atTop (P*S^Q))] with N hN hL
  obtain ⟨s,T,hT,h⟩ := ht N hN
  have hrec := hd _ hx hT
  have hc := hq _ hx hT S (one_le_two.trans hS) (hL.trans h.length) s 0
  refine le_trans ?_ (((measureReal_union_le _ _).trans (add_le_add
    (hm _ hx hT hrec s 0 y hy) (hfixed _ hx hT hrec s 0 y hy))).trans he.le)
  apply measureReal_mono _ (measure_ne_top _ _)
  intro ω hω
  by_contra hk
  simp only [mem_union,mem_ofPred,not_or,not_not] at hk
  apply hω
  exact ⟨h.fixed hμ hN hα hβ (by linarith) hl (by positivity) hθ.1 hc hk.2
    ((le_max_left ..).trans ((le_max_right ..).trans (le_max_right ..)))
    ((le_max_right ..).trans ((le_max_right ..).trans (le_max_right ..))),
    h.short hμ hN hα hβ hl (by positivity) hψ hz hk.1
      ((le_max_left ..).trans (le_max_right ..))⟩

theorem fixed_short (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hα : 0 < α) (hβ : 0 < β) (d : ℝ) (hR : 2 ≤ R) :
    ∃ θ ψ c : ℝ, θ ∈ Ioc (0:ℝ) 1 ∧ 0 < ψ ∧ 0 < c ∧
    ∀ ε : ℝ, 0 < ε → ∃ B : ℝ, 1 ≤ B ∧ ∀ᶠ N : ℕ in atTop,
    (iid μ).real {ω | ¬ (Fixed N (velocity μ d) α β d (intercept (simplex μ) d) R θ B ω ∧
      Short N (velocity μ d) α β d (intercept (simplex μ) d) R ψ c B ω)} ≤ ε := by
  obtain ⟨θ,ψ,hθ,hψ,h⟩ := fixed_short_all hμ hr hα hβ d
  obtain ⟨c,hc,hc'⟩ := h R hR
  exact ⟨θ,ψ,c,hθ,hψ,hc,hc'⟩

end LPP.TightGrid
