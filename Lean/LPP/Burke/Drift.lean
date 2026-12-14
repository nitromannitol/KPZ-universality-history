module

public import LPP.Burke.LawLarge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Monotone coupling and the spatial drift comparison -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid Filter
open scoped Topology

variable {m : ℝ} {n : ℕ}

theorem seeds_nonneg :
    ∀ᵐ z ∂noise.prod noise, (∀ i : ℤ, 0 ≤ z.1 i) ∧ (∀ i : ℤ, 0 ≤ z.2 i) :=
  (measurePreserving_fst.quasiMeasurePreserving.ae noise_nonneg).and
    (measurePreserving_snd.quasiMeasurePreserving.ae noise_nonneg)

private theorem shift_mono (n : ℕ) (m : ℝ) {z : Seeds}
    (hz : (∀ i : ℤ, 0 ≤ z.1 i) ∧ (∀ i : ℤ, 0 ≤ z.2 i)) :
    Monotone (fun x => (1-pn n m) * rescaledWalk n z.1 x +
                         pn n m * rescaledWalk n z.2 x) :=
  fun _ _ h => add_le_add
    (mul_le_mul_of_nonneg_left (rescaledWalk_mono n hz.1 h) (sub_nonneg.mpr (pn_mem n m).2.le))
    (mul_le_mul_of_nonneg_left (rescaledWalk_mono n hz.2 h) (pn_mem n m).1.le)

theorem drift_monotone (hn : 0 < n) (hm : 0 ≤ m) :
    ∀ᵐ z ∂noise.prod noise, Monotone (fun x => H n (pn n m) z x - H n (1/2) z x) := by
  filter_upwards [seeds_nonneg] with z hz
  simp_rw [H_shift hn]
  exact fun _ _ h => mul_le_mul_of_nonneg_left (shift_mono n m hz h) hm

theorem drift_antitone (hn : 0 < n) (hm : m ≤ 0) :
    ∀ᵐ z ∂noise.prod noise, Antitone (fun x => H n (pn n m) z x - H n (1/2) z x) := by
  filter_upwards [seeds_nonneg] with z hz
  simp_rw [H_shift hn]
  exact fun _ _ h => mul_le_mul_of_nonpos_left (shift_mono n m hz h) hm

theorem drift_ae (m x : ℝ) :
    ∀ᵐ z ∂noise.prod noise,
      Tendsto (fun n => H n (pn n m) z x - H n (1/2) z x) atTop (𝓝 (m*x)) := by
  filter_upwards [measurePreserving_fst.quasiMeasurePreserving.ae (rescaledWalk_tendsto x),
    measurePreserving_snd.quasiMeasurePreserving.ae (rescaledWalk_tendsto x)] with z h₁ h₂
  have hp := pn_tendsto m
  have he := ((((tendsto_const_nhds (x:=(1:ℝ))).sub hp).mul h₁).add (hp.mul h₂)).const_mul m
  rw [show m*((1-1/2)*x + 1/2*x) = m*x by ring] at he
  refine he.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  exact (H_shift hn m z x).symm

theorem drift_converges (m x : ℝ) :
    TendstoInMeasure (noise.prod noise) (fun n z => H n (pn n m) z x - H n (1/2) z x)
      atTop (fun _ => m*x) := by
  refine tendstoInMeasure_of_tendsto_ae (fun n => ?_) (drift_ae m x)
  exact (((continuous_eval_const x).measurable.comp (measurable_H n _)).sub
    ((continuous_eval_const x).measurable.comp (measurable_H n _))).aestronglyMeasurable

end LPP.Burke
