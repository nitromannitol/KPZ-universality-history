module

public import LPP.GaussianMax.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Smoothing the maximum of an integrable vector, pp. 136–138 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.GaussianMax

open SmoothMax (U F π blend)
open Profile (testPartial)

variable {ι κ : Type*} [Fintype ι] [Fintype κ] {s t : ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {Y : Ω → ι → ℝ}

variable [Nonempty ι]

def peak (u y : ι → ℝ) : ℝ := Finset.univ.sup' Finset.univ_nonempty (fun i => y i+u i)

@[fun_prop] theorem measurable_peak (u : ι → ℝ) : Measurable (peak u) := by
  convert Finset.measurable_sup' Finset.univ_nonempty
    (f := fun i (y : ι → ℝ) => y i + u i)
    (fun i _ => (measurable_pi_apply i).add_const (u i)) using 1
  ext y
  simp only [peak,Finset.sup'_apply]

theorem integrable_peak (u : ι → ℝ) (hm : Measurable Y)
    (hi : ∀ i, Integrable (fun ω => Y ω i) P) :
    Integrable (fun ω => peak u (Y ω)) P := by
  have hsum := integrable_finsetSum Finset.univ
    (fun i _ => ((hi i).add (integrable_const (u i))).abs)
  refine hsum.mono' ((measurable_peak u).comp hm).aestronglyMeasurable
    (ae_of_all _ fun ω => ?_)
  obtain ⟨i,hi',he⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty (fun i => Y ω i + u i)
  change ‖peak u (Y ω)‖ ≤ ∑ i, |Y ω i + u i|
  rw [peak,he,Real.norm_eq_abs]
  exact Finset.single_le_sum (f:=fun j => |Y ω j + u j|) (fun _ _ => abs_nonneg _) hi'

theorem integrable_U (hs : 0 < s) (u : ι → ℝ) (hm : Measurable Y)
    (hi : ∀ i, Integrable (fun ω => Y ω i) P) :
    Integrable (fun ω => U s u (Y ω)) P := by
  have h := integrable_peak u hm hi
  have hu : Measurable (fun ω => U s u (Y ω)) :=
    (SmoothMax.contDiff_U (n:=1) s u).continuous.measurable.comp hm
  refine (h.abs.add (integrable_const (Real.log (Fintype.card ι)/s))).mono' hu.aestronglyMeasurable
    (ae_of_all _ fun ω => ?_)
  have h' : U s u (Y ω) - peak u (Y ω) ∈ Icc 0 (Real.log (Fintype.card ι)/s) :=
    SmoothMax.approximation hs u (Y ω)
  rw [Real.norm_eq_abs]
  have hh := abs_sub_le (U s u (Y ω)) (peak u (Y ω)) 0
  rw [sub_zero,sub_zero,abs_of_nonneg h'.1] at hh
  exact hh.trans ((add_le_add h'.2 le_rfl).trans_eq (add_comm _ _))

theorem smoothing_error (hs : 0 < s) (u : ι → ℝ) (hm : Measurable Y)
    (hi : ∀ i, Integrable (fun ω => Y ω i) P) :
    |(∫ ω, U s u (Y ω) ∂P) - (∫ ω, peak u (Y ω) ∂P)| ≤ Real.log (Fintype.card ι)/s := by
  have hU := integrable_U hs u hm hi
  have hp := integrable_peak u hm hi
  have h : 0 ≤ ∫ ω, U s u (Y ω) - peak u (Y ω) ∂P :=
    integral_nonneg (fun ω => (SmoothMax.approximation hs u (Y ω)).1)
  rw [← integral_sub hU hp,abs_of_nonneg h]
  exact (integral_mono (hU.sub hp) (integrable_const _)
    (fun ω => (SmoothMax.approximation hs u (Y ω)).2)).trans_eq (by simp)

end LPP.GaussianMax
