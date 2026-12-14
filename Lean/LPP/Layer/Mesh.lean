module

public import LPP.Layer.MeshCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # All backward paths cross to the opposite side, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Stationary Directional Shape Contact LowerTail Slab
open scoped Classical

open Real

theorem absorb_linear {c χ : ℝ} (hc : 0 < c) (hχ : 0 < χ) :
    ∃ F : ℝ, 0 < F ∧ ∀ R : ℝ, 1 ≤ R →
      R*exp (-c*R^χ) ≤ F*exp (-(c/2)*R^χ) := by
  have ht := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (1/χ) (c/2) (half_pos hc)).comp
    (tendsto_rpow_atTop hχ)
  obtain ⟨L,hL⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds zero_lt_one))
  refine ⟨max 1 L,lt_of_lt_of_le zero_lt_one (le_max_left ..),?_⟩
  intro R hr
  have hr' := zero_lt_one.trans_le hr
  have hh : R * exp (-(c/2)*R^χ) ≤ max 1 L := by
    rcases le_total L R with h|h
    · have h' := (hL R h).le
      simp only [Function.comp_apply,← rpow_mul hr'.le,mul_div_cancel₀ _ hχ.ne',rpow_one] at h'
      exact h'.trans (le_max_left ..)
    · have ha : exp (-(c/2)*R^χ) ≤ 1 := exp_le_one_iff.mpr
        (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity))
      exact (mul_le_of_le_one_right hr'.le ha).trans (h.trans (le_max_right ..))
  rw [show -c*R^χ = -(c/2)*R^χ + -(c/2)*R^χ by ring,exp_add,← mul_assoc]
  exact mul_le_mul_of_nonneg_right hh (exp_pos _).le

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

theorem mesh (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) :
  ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p' ∈ Icc p₀ p₁,
    ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν:Measure State), DirectedState μ p' s) → Profile.MaxBound μ p' ν C →
    ∀ {T : ℤ} (hT : 0 < T) {R W v σ : ℝ}, 2 ≤ R → 1 ≤ W → |σ| = 1 →
      100*R*max W (width μ p' (mul_pos (by decide : (0:ℤ)<4) hT):ℝ) ≤
        σ*(fraction (ρ μ p')-v)*T/R →
    ∀ (s₀ : ℤ) (c₀ : ℝ), (ν:Measure State).real {s | ¬ Beyond s v c₀ W R s₀ T σ} ≤
      D * Real.exp (-c*R^χ) := by
  obtain ⟨D,c,χ,hD,hc,hχ,ht⟩ := track_tail hμ hp₀ hI hC
  obtain ⟨F,hF,hf⟩ := absorb_linear hc hχ
  refine ⟨18*D*F,c/2,χ,by positivity,by positivity,hχ,?_⟩
  intro p hp ν hν hd hm T hT R W v σ hR hW hσ hgap s₀ c₀
  obtain ⟨a,ha⟩ := mesh_cover hT hR hW hσ hgap s₀ c₀
  have h4 : 0 < 4*T := by omega
  have hr : 1 ≤ R := by linarith
  let E := fun n => {s | ¬ Tracks s (a n) (4*T) (fraction (ρ μ p)) (R*width μ p h4)}
  have he (n) := ht p hp hν hd hm h4 (a n) R hr
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((measureReal_biUnion_finset_le (meshGrid R) E).trans ?_)
  · intro s hs
    by_contra h
    exact hs (ha s fun n hn => by
      by_contra hh
      exact h (mem_iUnion₂.mpr ⟨n,hn,hh⟩))
  refine (Finset.sum_le_sum (fun i _ => he i)).trans ?_
  rw [Finset.sum_const,nsmul_eq_mul]
  refine (mul_le_mul_of_nonneg_right (mesh_card hR)
    (by positivity : 0 ≤ D * exp (-c*R^χ))).trans ?_
  linarith only [mul_le_mul_of_nonneg_left (hf R hr) hD.le]

end LPP.Layer
