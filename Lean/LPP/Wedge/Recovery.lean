module

public import LPP.Wedge.Disintegration
public import LPP.Evolution.Sublinear
public import LPP.BrownianSupport.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Recovering all deterministic sublinear transitions from the joint measure, p. 170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Wedge
open Landscape Evolution

variable {ν reference : ProbabilityMeasure Landscape.Field} {t : ℚ} {M : Landscape.Field}


open BrownianSupport ProfileMeasure
variable {W : ProbabilityMeasure Curve} {h : ℝ} {f : Curve}

/-- The weighted estimate gives local uniform convergence. -/
theorem tendsto_of_ball {F : ℕ → Curve} {δ : ℕ → ℝ} (hd : Tendsto δ atTop (𝓝 0))
    (hb : ∀ n, F n ∈ ball f (δ n)) : Tendsto F atTop (𝓝 f) := by
  rw [ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn]
  intro K hK
  obtain ⟨R,hR⟩ := hK.bddAbove_image continuous_abs.continuousOn
  refine Metric.tendstoUniformlyOn_iff.mpr ?_
  intro ε hε
  have he : Tendsto (fun n => δ n*(1+R)) atTop (𝓝 0) := by
    simpa only [zero_mul] using hd.mul_const (1+R)
  filter_upwards [he.eventually (gt_mem_nhds hε)] with n hn
  intro x hx
  have hp : 0 ≤ δ n := by
    have h₀ := (abs_nonneg _).trans (hb n 0)
    simpa using h₀
  rw [dist_comm,Real.dist_eq]
  exact (hb n x).trans_lt ((mul_le_mul_of_nonneg_left
    (add_le_add_right (hR (mem_image_of_mem _ hx)) _) hp).trans_lt hn)

theorem law_ball_limit (hT : ParabolicBox.T2 ν) (hh : 0 < h) (hf : Sublinear f)
    {F : ℕ → Curve} {δ : ℕ → ℝ} (hd : Tendsto δ atTop (𝓝 0))
    (hb : ∀ n, F n ∈ ball f (δ n)) :
    Tendsto (fun n => law ν hh (F n)) atTop (𝓝 (law ν hh f)) := by
  obtain ⟨C,_,hc⟩ := hf.linearBound.upper
  refine law_continuous hT hh (C:=C+1) (tendsto_of_ball hd hb) ?_
  filter_upwards [hd.eventually (gt_mem_nhds zero_lt_one)] with n hn
  intro x
  linarith only [(abs_le.mp (hb n x)).2,hc x,
    mul_le_mul_of_nonneg_right hn.le (show 0 ≤ 1+|x| by positivity)]

theorem of_joint (hW : TwoSided.IsBrownian W)
    (hT : ParabolicBox.T2 ν) (hR : ParabolicBox.T2 reference)
    (hh : 0 < h) (hj : joint W ν h = joint W reference h)
    (hf : Sublinear f) (hs : ∀ ε : ℝ, 0 < ε → 0 < μ W (ball f ε)) :
    law ν hh f = law reference hh f := by
  let δ (n : ℕ) : ℝ := 1/((n:ℝ)+1)
  have hd : Tendsto δ atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have he (n : ℕ) : ∃ g ∈ ball f (δ n), law ν hh g = law reference hh g :=
    Measure.exists_mem_of_measure_ne_zero_of_ae
      (hs (δ n) (by unfold δ; positivity)).ne'
      (ae_restrict_of_ae (law_ae_eq hW hh hj))
  choose F hb he using he
  exact tendsto_nhds_unique_of_eventuallyEq (law_ball_limit hT hh hf hd hb)
    (law_ball_limit hR hh hf hd hb) (.of_forall he)

theorem narrow_of_joint (hW : TwoSided.IsBrownian W)
    (hT : ParabolicBox.T2 ν) (hR : ParabolicBox.T2 reference)
    (hj : ∀ h : ℝ, 0 < h → joint W ν h = joint W reference h)
    (hs : ∀ f, Sublinear f → ∀ ε : ℝ, 0 < ε → 0 < μ W (ball f ε)) :
    NarrowLaws ν reference :=
  narrow_of_sublinear hT hR fun h hh f hf => of_joint hW hT hR hh (hj h hh) hf (hs f hf)

end LPP.Wedge
