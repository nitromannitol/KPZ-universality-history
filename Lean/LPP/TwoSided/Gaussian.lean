module

public import LPP.TwoSided.Real
public import LPP.TwoSided.Sorted
public import LPP.ProfileMeasure.Basic
public import Mathlib.Probability.Distributions.Gaussian.IsGaussianProcess.Independence
public import Mathlib.Probability.Distributions.Gaussian.HasGaussianLaw.Basic
public import Mathlib.Probability.Distributions.Gaussian.HasGaussianLaw.Independence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Joint Gaussian laws and the two-sided Brownian process -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

theorem IsBrownian.eval_law (h : IsBrownian ν) (t : ℝ) :
    HasLaw (fun w : C(ℝ,ℝ) => w t) (gaussianReal 0 ‖t‖₊) (ν : Measure C(ℝ,ℝ)) := by
  have hl := h.increments 0 t
  rw [sub_zero] at hl
  exact ⟨(continuous_eval_const t).measurable.aemeasurable,(Measure.map_congr
    ((ProfileMeasure.brownian_zero h).mono (fun w hw =>
      (show w t = w t - w 0 by rw [hw,sub_zero])))).trans hl.map_eq⟩

theorem IsBrownian.joint {ι : Type*} [Fintype ι] (h : IsBrownian ν) (p : ι → ℝ) :
    HasGaussianLaw (fun w : C(ℝ,ℝ) => fun i => w (p i)) (ν : Measure C(ℝ,ℝ)) := by
  obtain ⟨m,t,j,u,ht,hj,hu⟩ := sorted p
  let a (i : Fin m) := t i.castSucc
  let b (i : Fin m) := t i.succ
  have ha (i : Fin m) : a i ≤ b i := (ht Fin.castSucc_lt_succ).le
  have hd : Pairwise (fun i j => b i ≤ a j ∨ b j ≤ a i) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with hi|hi
    · exact Or.inl (ht.monotone (show i.succ ≤ j.castSucc from (show i.val + 1 ≤ j.val from hi)))
    · exact Or.inr (ht.monotone (show j.succ ≤ i.castSucc from (show j.val + 1 ≤ i.val from hi)))
  have hG := (h.disjoint a b ha hd).hasGaussianLaw
    (fun i => (h.increments (a i) (b i)).hasGaussianLaw)
  refine (hG.map (integrateSteps j u)).congr ?_
  filter_upwards [ProfileMeasure.brownian_zero h] with w hw
  funext i
  exact (integrateSteps_eq t w j u i).trans (by rw [hu,hj,hw,sub_zero])

theorem IsBrownian.gaussian_process (h : IsBrownian ν) :
    IsGaussianProcess (fun t (w : C(ℝ,ℝ)) => w t) (ν : Measure C(ℝ,ℝ)) :=
  ⟨fun I => h.joint (fun i : I => i.val)⟩

end LPP.TwoSided
