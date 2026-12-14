module

public import LPP.ExpJoint.Maximum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Interpolating the stationary exponential output in the compact-open topology, p. 157 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ExpJoint
open Landscape Layer TightGrid Burke ExpTight
open Evolution (Curve)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h x y a b ε : ℝ} {n : ℕ} {i j : ℤ} {k : ℕ → ℕ}

open ExpStart LimitCut

variable {z : ℕ → Space} {J I : ℕ → ℤ} {M : Landscape.Field} {f : Curve}


variable {R : ℤ → ℝ} {N : ℤ → ℕ}

/-- Undo the shift by half the number of layers before interpolating. -/
theorem blend_response (hn : 0 < n) (h : ℝ) (z : Space) (x : ℝ) :
    V n h (1/2) z.1 z.2 x = blend (space n 1 * x)
      (fun i => response n h (1/2) z (i + level n h)) := by
  let f := centered (level n h) (Burke.input (1/2) z.1) (layers z.2)
  have he (i : ℤ) : response n h (1/2) z (i + level n h) = f i / scale n 2 := by
    change profile n f (coord n h (i + level n h)) = _
    simp only [coord,Int.cast_add,Int.cast_natCast,add_sub_cancel_right,profile_grid hn]
  change blend (space n 1 * x) f / scale n 2 = _
  simp only [blend,he]
  ring

theorem near_limit {p : ℕ → ℝ} (hk : Tendsto k atTop atTop) (hp : Tendsto p atTop (𝓝 y))
    (hi : ∀ n, |(I n:ℝ)-space (k n) 1 * p n| ≤ 1) (h : ℝ) :
    Tendsto (fun n => coord (k n) h (I n + level (k n) h)) atTop (𝓝 y) := by
  have hp' : Tendsto (fun n => ((0:ℝ),p n)) atTop (𝓝 (0,y)) :=
    tendsto_const_nhds.prodMk_nhds hp
  have ha := DV.approaches_near (a:=fun n => site (I n) 0) hk hp'
    (.of_forall fun n => TightWindow.near_site (by simp) (by simpa using hi n))
  simp only [coord,Int.cast_add,Int.cast_natCast,add_sub_cancel_right]
  have he := ha.2
  simp only [pos,Layer.x,layer_site,Int.cast_zero,mul_zero,sub_zero] at he
  exact he

theorem output_limit (hk : Tendsto k atTop atTop) (hh : 0 < h)
    (hl : Evolution.Localized hh f M) (hg : ∀ n, Good h R N (k n) (z n))
    (hp : Tendsto (fun n => data (k n) (z n)) atTop (𝓝 (f,M))) :
    Tendsto (fun n => V (k n) h (1/2) (z n).1 (z n).2) atTop
      (𝓝 (Evolution.out hh f M)) := by
  let g := Evolution.out hh f M
  rw [ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn]
  intro K hK
  refine Metric.tendstoUniformlyOn_iff.mpr ?_
  intro ε hε
  have ha : ∀ᶠ n : ℕ in atTop, ∀ x ∈ K, ∀ i : ℤ, |(i:ℝ)-space (k n) 1*x| ≤ 1 →
      |response (k n) h (1/2) (z n) (i+level (k n) h) - g x| ≤ ε/2 := by
    rw [eventually_atTop]
    by_contra! hb
    choose j hj u hu i hi he using hb
    obtain ⟨y,_,l,hl',hy⟩ := hK.tendsto_subseq hu
    have ht : Tendsto (j ∘ l) atTop atTop :=
      (tendsto_atTop_mono hj tendsto_id).comp hl'.tendsto_atTop
    have hJ := near_limit (I:=i ∘ l) (hk.comp ht) hy (fun n => hi (l n)) h
    have hx := maximum (hk.comp ht) hh hl (fun n => hg (j (l n))) (hp.comp ht) hJ
    have hc := (hx.sub ((g.continuous.tendsto _).comp hy)).abs
    change Tendsto _ _ (𝓝 |g y - g y|) at hc
    rw [sub_self,abs_zero] at hc
    obtain ⟨r,hr⟩ := (hc.eventually (gt_mem_nhds (half_pos hε))).exists
    exact (he (l r)).not_ge hr.le
  filter_upwards [ha,hk.eventually (eventually_gt_atTop 0)] with n hn hn'
  intro x hx
  rw [dist_comm,Real.dist_eq,blend_response hn']
  exact (TightWindow.blend_bound (hn x hx)).trans_lt (half_lt_self hε)

end LPP.ExpJoint
