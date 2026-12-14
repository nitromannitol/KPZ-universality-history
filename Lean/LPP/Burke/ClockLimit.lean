module

public import LPP.Burke.Clock
public import LPP.TightWindow.Corners
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # The random clock converges uniformly on compact intervals -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid Filter Landscape
open scoped Topology
open Evolution (Curve)

structure GoodClock (x : Row) : Prop where
  positive : ∀ i, 0 ≤ x i
  conv : ∀ q : ℚ, Tendsto (fun n => rescaledWalk n x q) atTop (𝓝 (q:ℝ))

theorem goodClock_ae : ∀ᵐ x ∂noise, GoodClock x := by
  have hp : ∀ᵐ x ∂noise, ∀ q : ℚ,
      Tendsto (fun n => rescaledWalk n x q) atTop (𝓝 (q:ℝ)) :=
    ae_all_iff.mpr fun q => rescaledWalk_tendsto q
  exact (noise_nonneg.and hp).mono (fun _ h => ⟨h.1,h.2⟩)

variable {x : Row} {k : ℕ → ℕ} {i : ℕ → ℤ} {a : ℝ}

theorem GoodClock.moving (hx : GoodClock x) (hk : Tendsto k atTop atTop)
    (hi : Tendsto (fun n => (i n:ℝ)/space (k n) 1) atTop (𝓝 a)) :
    Tendsto (fun n => clock (k n) x (i n)) atTop (𝓝 a) := by
  let y (n : ℕ) := (i n:ℝ)/space (k n) 1
  have hj : ∀ᶠ n in atTop, rescaledWalk (k n) x (y n) = clock (k n) x (i n) := by
    filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hn
    unfold y
    rw [rescaledWalk,mul_div_cancel₀ _ (space_pos hn zero_lt_one).ne',blend_int]
    rfl
  refine tendsto_order.mpr ⟨fun b hb => ?_,fun b hb => ?_⟩
  · obtain ⟨q,hbq,hqa⟩ := exists_rat_btwn hb
    filter_upwards [hj,hi.eventually (lt_mem_nhds hqa),
      ((hx.conv q).comp hk).eventually (lt_mem_nhds hbq)] with n he hy hq
    rw [← he]
    exact (show b < rescaledWalk (k n) x q from hq).trans_le
      (rescaledWalk_mono _ hx.positive (show (q:ℝ) < y n from hy).le)
  · obtain ⟨q,haq,hqb⟩ := exists_rat_btwn hb
    filter_upwards [hj,hi.eventually (gt_mem_nhds haq),
      ((hx.conv q).comp hk).eventually (gt_mem_nhds hqb)] with n he hy hq
    rw [← he]
    exact (rescaledWalk_mono _ hx.positive (show y n < (q:ℝ) from hy).le).trans_lt hq

theorem GoodClock.near (hx : GoodClock x) (hk : Tendsto k atTop atTop)
    {y : ℕ → ℝ} (hy : Tendsto y atTop (𝓝 a))
    (hi : ∀ n, |(i n:ℝ)-space (k n) 1*y n| ≤ 1) :
    Tendsto (fun n => clock (k n) x (i n)) atTop (𝓝 a) := by
  have he := (tendsto_const_nhds (x:=(1:ℝ))).div_atTop (space_infty.comp hk)
  simp only [Function.comp_def] at he
  apply hx.moving hk
  have hl := hy.sub he
  have hu := hy.add he
  rw [sub_zero] at hl
  rw [add_zero] at hu
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hl hu ?_ ?_
  · filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hn
    have hs := space_pos hn zero_lt_one
    rw [le_div_iff₀ hs,sub_mul,div_mul_cancel₀ _ hs.ne']
    linarith [(abs_le.mp (hi n)).1]
  · filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hn
    have hs := space_pos hn zero_lt_one
    rw [div_le_iff₀ hs,add_mul,div_mul_cancel₀ _ hs.ne']
    linarith [(abs_le.mp (hi n)).2]

def observed (n : ℕ) (z : ClockSample) : Curve := profile n (walk (ticks n z))

@[fun_prop] theorem measurable_observed (n : ℕ) : Measurable (observed n) :=
  (measurable_profile n).comp (measurable_walk.comp (measurable_ticks n))

theorem observed_eq {w : Curve} (hw : w 0 = 0) {n : ℕ} (hn : 0<n) (x : Row) (y : ℝ) :
    observed n (x,w) y = blend (space n 1*y)
      (fun i => Real.sqrt 2 * w (clock n x i)) := by
  let f (i : ℤ) := scale n 2 * (Real.sqrt 2 * w (clock n x i))
  have he : walk (ticks n (x,w)) = f := by
    refine eq_of_inc (by simp [f,clock,hw]) ?_
    rw [inc_walk]
    ext i
    simp only [ticks,inc,f]
    ring
  change blend (space n 1*y) (walk (ticks n (x,w))) / scale n 2 = _
  rw [he]
  have hs := scale_pos hn (by norm_num : (0:ℝ)<2)
  unfold f blend
  field_simp

theorem observed_limit (hx : GoodClock x) {w : Curve} (hw : w 0 = 0) :
    Tendsto (fun n => observed n (x,w)) atTop (𝓝 (Evolution.input 0 w)) := by
  rw [ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn]
  intro K hK
  refine Metric.tendstoUniformlyOn_iff.mpr ?_
  intro ε hε
  have ha : ∀ᶠ n : ℕ in atTop, ∀ y ∈ K, ∀ i : ℤ, |(i:ℝ)-space n 1*y| ≤ 1 →
      |Real.sqrt 2 * w (clock n x i) - Real.sqrt 2 * w y| ≤ ε/2 := by
    rw [eventually_atTop]
    by_contra! hb
    choose j hj v hv i hi he using hb
    obtain ⟨y,_,l,hl',hy⟩ := hK.tendsto_subseq hv
    have ht : Tendsto (j ∘ l) atTop atTop :=
      (tendsto_atTop_mono hj tendsto_id).comp hl'.tendsto_atTop
    have hf := hx.near (i:=i ∘ l) ht hy (fun n => hi (l n))
    have h₁ := ((w.continuous.tendsto _).comp hf).const_mul (Real.sqrt 2)
    have h₂ := ((w.continuous.tendsto _).comp hy).const_mul (Real.sqrt 2)
    have h := (h₁.sub h₂).abs
    rw [sub_self,abs_zero] at h
    obtain ⟨r,hr⟩ := (h.eventually (gt_mem_nhds (half_pos hε))).exists
    exact (he (l r)).not_ge hr.le
  filter_upwards [ha,eventually_gt_atTop 0] with n hn hn'
  intro y hy
  rw [dist_comm,Real.dist_eq,observed_eq hw hn',Evolution.input_apply,zero_mul,add_zero]
  exact (TightWindow.blend_bound (hn y hy)).trans_lt (half_lt_self hε)

end LPP.Burke
