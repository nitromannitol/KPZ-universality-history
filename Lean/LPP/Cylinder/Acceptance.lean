module

public import LPP.Cylinder.Barrier
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Eventually accepting every profile strictly above the specified levels, p. 169 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Cylinder
open Landscape Evolution ProfileMeasure
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}


open BrownianSupport

variable {A : Data} {f : Curve}

private theorem below {F : ℝ → ℝ} {a x C : ℝ}
    (hc : Continuous F) (hb : ∀ y, -C ≤ F y) (ha : a < F x) :
    ∀ᶠ n : ℕ in atTop, ∀ y, a - n*|y-x| ≤ F y := by
  obtain ⟨d,hd,he⟩ := Metric.eventually_nhds_iff.mp
    ((hc.tendsto x).eventually (lt_mem_nhds ha))
  filter_upwards [((tendsto_natCast_atTop_atTop (R:=ℝ)).atTop_mul_const hd).eventually
    (eventually_ge_atTop (a+C))] with n hn
  intro y
  rcases lt_or_ge |y-x| d with h|h
  · have hy : a < F y := he (by rw [Real.dist_eq]; exact h)
    exact (sub_le_self _ (by positivity)).trans hy.le
  linarith only [hn,mul_le_mul_of_nonneg_left h (Nat.cast_nonneg n),hb y]

theorem top_eventually (hf : Sublinear f) (p : ℝ × ℝ) (hp : p.2 < f p.1) :
    ∀ᶠ n : ℕ in atTop, ∀ x, top n p - n*|x-p.1| ≤ f x + |x| - rad n * (1+|x|) := by
  have he : ∀ᶠ n : ℕ in atTop, top n p < f p.1 + |p.1| - rad n*(1+|p.1|) := by
    have ht := (rad_zero.const_mul 3).mul_const (1+|p.1|)
    rw [mul_zero,zero_mul] at ht
    filter_upwards [ht.eventually (gt_mem_nhds (sub_pos.mpr hp))] with n hn
    unfold top
    linarith only [hn]
  obtain ⟨m,hm⟩ := he.exists
  let F (x : ℝ) := f x + |x| - rad m * (1+|x|)
  have hc : Continuous F := by unfold F; fun_prop
  obtain ⟨C,_,hb⟩ := hf (1/2) (by norm_num)
  have h₁ (y : ℝ) : -(C+1) ≤ F y := by
    unfold F
    linarith only [(abs_le.mp (hb y)).1,
      mul_le_mul_of_nonneg_right (rad_le m) (show 0 ≤ 1+|y| by positivity)]
  filter_upwards [below hc h₁ hm,rad_zero.eventually (gt_mem_nhds (rad_pos m))] with n hn hnm
  intro x
  specialize hn x
  unfold F top at hn
  unfold top
  linarith only [hn,mul_le_mul_of_nonneg_right hnm.le (show 0 ≤ 1+|p.1| by positivity),
    mul_le_mul_of_nonneg_right hnm.le (show 0 ≤ 1+|x| by positivity)]

theorem accepts (hf : Sublinear f) (h : passes A f) :
    ∀ᶠ n : ℕ in atTop, ∀ l ∈ ball (barrier A n) (rad n), l ≤ f := by
  obtain ⟨C,_,hb⟩ := hf (1/2) (by norm_num)
  have ht : ∀ᶠ n : ℕ in atTop, ∀ p : ↥A.val, ∀ x,
      top n p.val - n*|x-p.val.1| ≤ f x + |x| - rad n*(1+|x|) :=
    eventually_all.mpr fun p => top_eventually hf p.val (h p.val p.property)
  filter_upwards [ht,tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop (C+1))]
    with n hn hn'
  intro l hl x
  have hl' := (abs_le.mp (hl x)).2
  change l x - (tent A n x - |x|) ≤ _ at hl'
  have hu : tent A n x ≤ f x + |x| - rad n*(1+|x|) := by
    refine max_le ?_ (Finset.sup'_le A.property _ fun p hp => hn ⟨p,hp⟩ x)
    linarith only [hn',(abs_le.mp (hb x)).1,
      mul_le_mul_of_nonneg_right (rad_le n) (show 0 ≤ 1+|x| by positivity)]
  change l x ≤ f x
  linarith! only [hl',hu]

end LPP.Cylinder
