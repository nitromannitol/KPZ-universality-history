module

public import LPP.Burke.DriftBasic
public import Mathlib.Probability.StrongLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Strong law at moving mesh points for the two-sided input walks -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid Landscape Filter
open scoped Topology

private theorem law (i : ℕ → ℤ) (hi : Function.Injective i) :
    ∀ᵐ x ∂noise, Tendsto (fun n : ℕ => (∑ k ∈ Finset.range n, x (i k)) / (n:ℝ))
      atTop (𝓝 (1:ℝ)) := by
  let f (k : ℕ) := fun x : Row => x (i k)
  have hm (k : ℕ) : MeasurePreserving (f k) noise DV.weights :=
    measurePreserving_eval_infinitePi (fun _ : ℤ => DV.weights) (i k)
  have he (k : ℕ) : IdentDistrib (f k) (f 0) noise noise :=
    ⟨(hm k).measurable.aemeasurable,(hm 0).measurable.aemeasurable,
      (hm k).map_eq.trans (hm 0).map_eq.symm⟩
  have h₀ : Mean noise (f 0) 1 := unit_mean.comp (hm 0)
  have hd : iIndepFun (fun j (x : Row) => x j) noise :=
    iIndepFun_infinitePi (P:=fun _ : ℤ => DV.weights) (X:=fun _ x => x) (fun _ => measurable_id)
  have hs := strong_law_ae_real f h₀.integrable
    (fun a b hab => hd.indepFun (hi.ne hab)) he
  rw [h₀.eq] at hs
  exact hs

theorem walk_forward (x : Row) (n : ℕ) :
    walk x n = ∑ k ∈ Finset.range n, x ((k:ℤ)+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have he := congrFun (inc_walk x) ((n:ℤ)+1)
    simp only [inc,add_sub_cancel_right] at he
    rw [Nat.cast_succ,Finset.sum_range_succ,← ih]
    linarith

theorem walk_backward (x : Row) (n : ℕ) :
    -walk x (-(n:ℤ)) = ∑ k ∈ Finset.range n, x (-(k:ℤ)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have he := congrFun (inc_walk x) (-(n:ℤ))
    simp only [inc] at he
    rw [Nat.cast_succ,Finset.sum_range_succ,← ih,show -((n:ℤ)+1) = -(n:ℤ)-1 by omega]
    linarith

theorem space_infty : Tendsto (fun n : ℕ => space n 1) atTop atTop := by
  simpa only [space,one_mul,Function.comp_def] using
    (tendsto_rpow_atTop (by norm_num : (0:ℝ)<2/3)).comp
      (tendsto_natCast_atTop_atTop (R:=ℝ))

private theorem scale_limit {g : ℝ → ℝ} (hg : Monotone g)
    (ht : Tendsto (fun n : ℕ => g n / (n:ℝ)) atTop (𝓝 1))
    {x : ℝ} (hx : 0 < x) :
    Tendsto (fun n : ℕ => g (space n 1*x) / space n 1) atTop (𝓝 x) := by
  let j (n : ℕ) := ⌊x*space n 1⌋₊
  have hj : Tendsto j atTop atTop :=
    tendsto_nat_floor_atTop.comp (space_infty.const_mul_atTop hx)
  have hj' : Tendsto (fun n => (j n:ℝ)/space n 1) atTop (𝓝 x) :=
    (tendsto_nat_floor_mul_div_atTop hx.le).comp space_infty
  have haux (k : ℕ → ℕ) (hk : Tendsto k atTop atTop)
      (hr : Tendsto (fun n => (k n:ℝ)/space n 1) atTop (𝓝 x)) :
      Tendsto (fun n => g (k n) / space n 1) atTop (𝓝 x) := by
    have hh := (ht.comp hk).mul hr
    rw [one_mul] at hh
    refine hh.congr' ?_
    filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hn
    dsimp only [Function.comp_apply]
    rw [← mul_div_assoc,div_mul_cancel₀ _ (by positivity)]
  have hl := haux j hj hj'
  have hu := haux (fun n => j n+1) ((tendsto_add_atTop_nat 1).comp hj) (by
    simpa only [zero_add,add_zero,Nat.cast_add,Nat.cast_one,add_div] using
      hj'.add (tendsto_const_nhds (x:=(1:ℝ)) |>.div_atTop space_infty))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hl hu ?_ ?_
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have hs := space_pos hn zero_lt_one
    apply div_le_div_of_nonneg_right _ hs.le
    rw [mul_comm (space n 1)]
    exact hg (Nat.floor_le (by positivity))
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have hs := space_pos hn zero_lt_one
    apply div_le_div_of_nonneg_right _ hs.le
    rw [mul_comm (space n 1),Nat.cast_succ]
    exact hg (Nat.lt_floor_add_one _).le

theorem rescaledWalk_tendsto (x : ℝ) :
    ∀ᵐ w ∂noise, Tendsto (fun n => rescaledWalk n w x) atTop (𝓝 x) := by
  filter_upwards [noise_nonneg,law (fun i => (i:ℤ)+1) (by intro i j hh; simpa using hh),
    law (fun i => -(i:ℤ)) (by intro i j hh; simpa using hh)] with w hw h₁ h₂
  have hm := blend_mono (walk_mono hw)
  rcases lt_trichotomy 0 x with hx|hx|hx
  · refine scale_limit hm ?_ hx
    have hf (n : ℕ) : blend n (walk w) = walk w n := by simpa using blend_int (n:ℤ) (walk w)
    simpa only [hf,walk_forward] using h₁
  · subst x
    simp [rescaledWalk,blend]
  · have ha : Monotone (fun t => -blend (-t) (walk w)) :=
      fun _ _ h => neg_le_neg (hm (neg_le_neg h))
    have hh := scale_limit ha (by
      have hf (n : ℕ) : blend (-(n:ℝ)) (walk w) = walk w (-(n:ℤ)) := by
        simpa using blend_int (-(n:ℤ)) (walk w)
      simpa only [hf,walk_backward] using h₂) (neg_pos.mpr hx)
    simpa only [rescaledWalk,mul_neg,neg_div,neg_neg] using hh.neg

end LPP.Burke
