module

public import LPP.BrownianSupport.Basic
public import LPP.Evolution.Brownian
public import Mathlib.MeasureTheory.Measure.Support
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A local support point in the weighted topology -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianSupport

open Evolution TwoSided

variable {W : ProbabilityMeasure Curve} {f g : Curve} {a b ε δ : ℝ}

private theorem local_nhds (g : Curve) (R : ℝ) (hε : 0 < ε) :
    {w : Curve | ∀ x ∈ Icc (-R) R, |w x - g x| ≤ ε} ∈ 𝓝 g := by
  let F : Curve → C(Icc (-R) R,ℝ) := fun w =>
    ⟨fun x => w x, w.continuous.comp continuous_subtype_val⟩
  have hc : Continuous F := by
    apply ContinuousMap.continuous_of_continuous_uncurry
    change Continuous (fun z : Curve × Icc (-R) R => z.1 z.2)
    fun_prop
  have hp : F ⁻¹' Metric.ball (F g) ε ∈ 𝓝 g := hc.continuousAt (Metric.ball_mem_nhds (F g) hε)
  apply mem_of_superset hp
  intro w hw x hx
  rw [← Real.dist_eq]
  have hh : dist (F w) (F g) < ε := hw
  exact (ContinuousMap.dist_le hε.le).mp hh.le ⟨x,hx⟩

/-- Sublinear sample paths almost surely have positive mass in every fixed weighted
neighborhood, even though the ambient topology only controls compact intervals. -/
theorem ae_local_support {P : Measure Curve} (hP : ∀ᵐ g ∂P, Sublinear g) (hε : 0 < ε) :
    ∀ᵐ g ∂P, 0 < P (ball g ε) := by
  let E (n : ℕ) := {g : Curve | ∀ x : ℝ, |g x| ≤ (n:ℝ) + ε/4 * |x|}
  have hm (n : ℕ) : MeasurableSet (E n) := by
    apply IsClosed.measurableSet
    unfold E
    rw [ofPred_forall]
    exact isClosed_iInter fun x => isClosed_le (continuous_eval_const x).abs continuous_const
  have hu : ∀ᵐ g ∂P, ∀ n : ℕ, g ∈ E n → g ∈ (P.restrict (E n)).support := by
    refine ae_all_iff.mpr fun n => (ae_restrict_iff' (hm n)).mp ?_
    exact Measure.support_mem_ae
  filter_upwards [hP,hu] with g hg hu
  obtain ⟨C,_,hc⟩ := hg (ε/4) (by positivity)
  obtain ⟨n,hn⟩ := exists_nat_gt C
  have hg' : g ∈ E n := fun x => (hc x).trans (add_le_add hn.le le_rfl)
  let R := 4*n/ε
  have hp := (Measure.mem_support_iff_forall _).mp (hu n hg') _ (local_nhds g R hε)
  rw [Measure.restrict_apply' (hm n)] at hp
  apply lt_of_lt_of_le hp
  refine measure_mono fun w hw x => ?_
  rcases le_total |x| R with hx|hx
  · exact (hw.1 x (abs_le.mp hx)).trans (by nlinarith [abs_nonneg x])
  have hb := (div_le_iff₀ hε).mp hx
  exact (abs_sub _ _).trans ((add_le_add (hw.2 x) (hg' x)).trans (by linarith))

end LPP.BrownianSupport
