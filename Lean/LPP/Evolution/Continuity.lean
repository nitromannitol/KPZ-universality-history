module

public import LPP.Evolution.Uniform
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Local uniform convergence of evolved profiles under a common linear upper bound -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

theorem KernelGrowth.tendsto_out {ι : Type*} {l : Filter ι} [l.NeBot] {F : ι → Curve}
    (hg : KernelGrowth hh M) (hf : Tendsto F l (𝓝 f))
    (hb : ∀ᶠ i in l, ∀ x, F i x ≤ C*(1+|x|)) :
    Tendsto (fun i => out hh (F i) M) l (𝓝 (out hh f M)) := by
  have he (x : ℝ) : Tendsto (fun i => F i x) l (𝓝 (f x)) :=
    (continuous_eval_const x).continuousAt.tendsto.comp hf
  have h₀ (x : ℝ) : f x ≤ C*(1+|x|) := le_of_tendsto (he x) (hb.mono fun _ h => h x)
  have hd : - (1-f 0) < f 0 := by linarith
  rw [ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn] at hf ⊢
  intro K hK
  obtain ⟨R,hR⟩ := hK.bddAbove_image continuous_abs.continuousOn
  obtain ⟨L,_,ht⟩ := hg.uniform_attainment C (1-f 0) 0 R
  refine Metric.tendstoUniformlyOn_iff.mpr ?_
  intro ε hε
  have hv := (Metric.tendstoUniformlyOn_iff.mp (hf (Icc (-L) L) isCompact_Icc)) ε hε
  filter_upwards [hv,hb,(he 0).eventually (lt_mem_nhds hd)] with i hi hi' hd'
  intro y hy
  have hy' := hR (mem_image_of_mem _ hy)
  obtain ⟨⟨x,hx,h₁⟩,h₂,_⟩ := ht f h₀ hd.le y hy'
  obtain ⟨⟨z,hz,h₃⟩,h₄,_⟩ := ht (F i) hi' hd'.le y hy'
  have ha := hi x hx
  have ha' := hi z hz
  specialize h₂ z
  specialize h₄ x
  rw [Real.dist_eq,abs_lt] at ha ha' ⊢
  unfold score at h₁ h₂ h₃ h₄
  constructor <;> linarith only [h₁,h₂,h₃,h₄,ha,ha']

end LPP.Evolution
