module

public import LPP.ExpTight.Quantile
public import LPP.Burke.Bound
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Tightness at a deterministic station of the exponential output, p. 157 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ExpTight
open Landscape Layer TightGrid FieldLimit Burke

variable {ν : ProbabilityMeasure Landscape.Field} {h m y ε : ℝ} {n : ℕ} {j : ℕ → ℤ}

private theorem absolute_bound {i : ℤ} (hn : 0 < n) (hh : 0 < h) (m : ℝ)
    (ha : site 0 0 ≤ target n h i) (ht : layer (site 0 0) < layer (target n h i))
    (hs : Integrable (score n h i) (iid DV.weights)) :
    (∫ z, |V n h (pn n m) z.1 z.2 (coord n h i)| ∂(sample : Measure Space)) ≤
      |m| * |coord n h i| + h*m^2 + 2*(∫ ω, max (-score n h i ω) 0 ∂iid DV.weights) := by
  let f (z : Space) := V n h (pn n m) z.1 z.2 (coord n h i)
  let g (ω : Site → ℝ) := max (-score n h i ω) 0
  have hf : Integrable f (sample : Measure Space) ∧
      |∫ z, f z ∂(sample : Measure Space)| ≤ |m| * |coord n h i| + h*m^2 :=
    V_mean_bound hn hh m i
  have hg : Mean (iid DV.weights) g (∫ ω, g ω ∂iid DV.weights) :=
    ⟨hs.neg.sup (integrable_const _),rfl⟩
  have hp : MeasurePreserving Prod.snd (sample : Measure Space) (iid DV.weights) :=
    measurePreserving_snd
  have hg' := hg.comp hp
  calc
    _ ≤ ∫ z, f z + 2 * g z.2 ∂(sample : Measure Space) := by
      refine integral_mono hf.1.abs (hf.1.add (hg'.integrable.const_mul _)) ?_
      intro z
      have hu : score n h i z.2 ≤ f z := score_le_V hn ha ht (pn n m) z
      change |f z| ≤ f z + 2 * g z.2
      unfold g
      rw [abs_le]
      constructor <;> linarith only [hu,le_max_right (-score n h i z.2) 0,
        le_max_left (-score n h i z.2) 0]
    _ ≤ _ := by
      rw [integral_add hf.1 (hg'.integrable.const_mul 2),integral_const_mul,hg'.eq]
      exact add_le_add ((le_abs_self _).trans hf.2) le_rfl

theorem V_bound (hi : DV.Input ν) (hh : 0 < h) (m : ℝ)
    (hj : Tendsto (fun n => coord n h (j n)) atTop (𝓝 y)) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n in atTop,
      (∫ z, |V n h (pn n m) z.1 z.2 (coord n h (j n))| ∂(sample : Measure Space)) ≤ C := by
  obtain ⟨B,hb,hs⟩ := neg_bound hi hh hj
  refine ⟨|m| * (|y|+1)+h*m^2+2*B,by positivity,?_⟩
  filter_upwards [eventually_gt_atTop 0,feasible hh hj,hs,
    hj.abs.eventually (gt_mem_nhds (show |y| < |y|+1 by linarith))] with n hn ha hs hy
  exact (absolute_bound hn hh m ha.1 ha.2 hs.1).trans (add_le_add
    (add_le_add (mul_le_mul_of_nonneg_left hy.le (abs_nonneg m)) le_rfl)
    (mul_le_mul_of_nonneg_left hs.2 (by norm_num)))

theorem V_tight (hi : DV.Input ν) (hh : 0 < h) (m : ℝ)
    (hj : Tendsto (fun n => coord n h (j n)) atTop (𝓝 y)) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n in atTop,
      (sample : Measure Space).real {z | C < |V n h (pn n m) z.1 z.2 (coord n h (j n))|} ≤ ε := by
  obtain ⟨B,hb,hs⟩ := V_bound hi hh m hj
  refine ⟨B/ε,div_pos hb hε,?_⟩
  filter_upwards [eventually_gt_atTop 0,hs] with n hn hs
  have hmark := mul_meas_ge_le_integral_of_nonneg
    (ae_of_all _ fun _ => abs_nonneg _) (V_mean_bound hn hh m (j n)).1.abs (B/ε)
  apply le_of_mul_le_mul_left _ (div_pos hb hε)
  rw [div_mul_cancel₀ _ hε.ne']
  exact le_trans (mul_le_mul_of_nonneg_left (measureReal_mono fun z hz =>
    (show B/ε < |V n h (pn n m) z.1 z.2 (coord n h (j n))| from hz).le)
    (div_pos hb hε).le) (hmark.trans hs)

end LPP.ExpTight
