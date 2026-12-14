module

public import LPP.GaussianMax.Joint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Gaussian interpolation and comparison of maxima with arbitrary offsets, p. 138 -/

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

/-- The angle parameter removes both square-root singularities. The
weight on the error integrates exactly to one. -/
theorem angle_comparison {f f' : ℝ → ℝ} {C : ℝ} (hd : ∀ t, HasDerivAt f (f' t) t)
    (h : ∀ t ∈ Ioo (0:ℝ) (Real.pi/2), |f' t| ≤ Real.cos t*C) :
    |f (Real.pi/2) - f 0| ≤ C := by
  have hm {g g' : ℝ → ℝ} (hg : ∀ t, HasDerivAt g (g' t) t)
      (hp : ∀ t ∈ Ioo (0:ℝ) (Real.pi/2), 0 ≤ g' t) :
      g 0 ≤ g (Real.pi/2) := by
    have hh : 0 ≤ Real.pi/2 := by positivity
    have hmono : MonotoneOn g (Icc 0 (Real.pi/2)) := by
      refine monotoneOn_of_deriv_nonneg (convex_Icc ..)
        (fun t _ => (hg t).continuousAt.continuousWithinAt)
        (fun t _ => (hg t).differentiableAt.differentiableWithinAt) ?_
      rw [interior_Icc]
      exact fun t ht => (hg t).deriv.symm ▸ hp t ht
    exact hmono (left_mem_Icc.mpr hh) (right_mem_Icc.mpr hh) hh
  have ha := hm (fun t => ((Real.hasDerivAt_sin t).mul_const C).fun_add (hd t))
    (fun t ht => by linarith only [(abs_le.mp (h t ht)).1])
  have hb := hm (fun t => ((Real.hasDerivAt_sin t).mul_const C).fun_sub (hd t))
    (fun t ht => by linarith only [(abs_le.mp (h t ht)).2])
  rw [Real.sin_zero,Real.sin_pi_div_two] at ha hb
  rw [abs_le]
  constructor <;> linarith only [ha,hb]

variable [Nonempty ι] [DecidableEq ι] {E : ℝ}

theorem smooth_comparison (hs : 0 < s) (u : ι → ℝ) (L : ι → κ → ℝ)
    (hy : Measurable Y) (hi : ∀ a, Integrable (fun ω => Y ω a) P)
    (h : Estimate P Y s u L E) :
    |(∫ ω, U s u (Y ω) ∂P) - (∫ x, U s u (vector L x) ∂normal κ)| ≤
      (Fintype.card ι:ℝ)*E := by
  have hm : Measurable (fun w : Ω × (κ → ℝ) => Y w.1) := hy.comp measurable_fst
  have hn : Measurable (fun w : Ω × (κ → ℝ) => vector L w.2) :=
    (measurable_vector L).comp measurable_snd
  have hh := angle_comparison
    (fun θ => expectation_derivative (P:=P.prod (normal κ)) hs u θ hm hn
      (fun a => (hi a).comp_fst _) (fun a => (integrable_vector L a).comp_snd _))
    (fun _ hθ => joint_sum hs u L hy hi h hθ)
  have hleft (y z : ι → ℝ) : mix 0 y z = z := by ext; simp [mix]
  have hright (y z : ι → ℝ) : mix (Real.pi/2) y z = y := by ext; simp [mix]
  simp only [hleft,hright] at hh
  rw [integral_fun_fst (fun ω => U s u (Y ω)),
    integral_fun_snd (fun x => U s u (vector L x))] at hh
  simpa using hh

theorem maximum_comparison (hs : 0 < s) (u : ι → ℝ) (L : ι → κ → ℝ)
    (hy : Measurable Y) (hi : ∀ a, Integrable (fun ω => Y ω a) P)
    (h : Estimate P Y s u L E) :
    |(∫ ω, peak u (Y ω) ∂P) - (∫ x, peak u (vector L x) ∂normal κ)| ≤
      (Fintype.card ι:ℝ)*E + 2*Real.log (Fintype.card ι)/s := by
  have h₁ := abs_le.mp (smoothing_error hs u hy hi)
  have h₂ := abs_le.mp (smoothing_error hs u (measurable_vector L) (integrable_vector L))
  have h₃ := abs_le.mp (smooth_comparison hs u L hy hi h)
  rw [abs_le,mul_div_assoc]
  constructor <;> linarith only [h₁.1,h₁.2,h₂.1,h₂.2,h₃.1,h₃.2]

end LPP.GaussianMax
