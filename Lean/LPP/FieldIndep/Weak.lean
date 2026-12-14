module

public import Mathlib.MeasureTheory.Measure.FiniteMeasurePi
public import Mathlib.Probability.Independence.Process.Basic
public import LPP.FieldLimit.Observation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Weak limits of independent finite arrays, p. 147 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.FieldIndep

open Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*}

variable {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    {P : ProbabilityMeasure Ω} {Q : ProbabilityMeasure Ω'}

theorem map_map {E G : Type*} [MeasurableSpace E] [MeasurableSpace G]
    {f : Ω → E} {g : E → G} (hf : Measurable f) (hg : Measurable g) :
    (P.map f).map g = P.map (g ∘ f) :=
  ProbabilityMeasure.toMeasure_injective (Measure.map_map hg hf)

variable [Fintype ι] {J : ι → Type*} [∀ i, Fintype (J i)]

theorem grouped_limit {X : ℕ → Ω → (Σ i, J i) → ℝ} {Y : Ω' → (Σ i, J i) → ℝ}
    (hm : ∀ n, Measurable (X n)) (hm' : Measurable Y)
    (ht : Tendsto (fun n => P.map (X n)) atTop (𝓝 (Q.map Y))) :
    Tendsto (fun n => P.map (fun ω i (j : J i) => X n ω ⟨i,j⟩)) atTop
      (𝓝 (Q.map (fun ω i (j : J i) => Y ω ⟨i,j⟩))) := by
  let g (x : (Σ i, J i) → ℝ) (i : ι) (j : J i) := x ⟨i,j⟩
  have hc : Continuous g := continuous_pi fun _ => continuous_pi fun _ => continuous_apply _
  have he := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht hc
  simp_rw [map_map (hm _) hc.measurable,map_map hm' hc.measurable] at he
  exact he

theorem independent_of_limits {X : ℕ → ∀ i, Ω → J i → ℝ}
    {Y : ∀ i, Ω' → J i → ℝ}
    (hm : ∀ n i, Measurable (X n i)) (hm' : ∀ i, Measurable (Y i))
    (hi : ∀ n, iIndepFun (X n) (P : Measure Ω))
    (hj : Tendsto (fun n => P.map (fun ω i => X n i ω)) atTop
      (𝓝 (Q.map (fun ω i => Y i ω))))
    (ht : ∀ i, Tendsto (fun n => P.map (X n i)) atTop (𝓝 (Q.map (Y i)))) :
    iIndepFun Y (Q : Measure Ω') := by
  have h : Tendsto (fun n i => P.map (X n i)) atTop (𝓝 (fun i => Q.map (Y i))) :=
    tendsto_pi_nhds.mpr ht
  have hp := (ProbabilityMeasure.continuous_pi.tendsto _).comp h
  have he : Q.map (fun ω i => Y i ω) = ProbabilityMeasure.pi (fun i => Q.map (Y i)) := by
    refine tendsto_nhds_unique hj (hp.congr' (Eventually.of_forall fun n => ?_))
    exact ProbabilityMeasure.toMeasure_injective
      ((hi n).map_fun_eq_pi_map (fun i => (hm n i).aemeasurable)).symm
  rw [iIndepFun_iff_map_fun_eq_pi_map (fun i => (hm' i).aemeasurable)]
  exact congrArg (fun m : ProbabilityMeasure (∀ i, J i → ℝ) => m.toMeasure) he

end LPP.FieldIndep
