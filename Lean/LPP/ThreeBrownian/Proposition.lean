module

public import LPP.ThreeBrownian.Ends
public import LPP.BarrierTransfer.Asymptotic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Ordering three Brownian curves and transferring a local near-contact estimate, p. 167 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

open BarrierTransfer Cylinder Landscape ParabolicBox

def close (x d : ℝ) : Set (Trio Curve) := {z | ∀ s ∈ Icc (x-1) (x+1),
    -d ≤ (z.2 s-z.2 x) - (z.1.1 s-z.1.1 x) ∧
    -d ≤ (z.1.2 s-z.1.2 x) - (z.2 s-z.2 x)}

theorem closed_close (x d : ℝ) : IsClosed (close x d) := by
  simp only [close,ofPred_forall,ofPred_and]
  exact isClosed_iInter fun s => isClosed_iInter fun _ =>
    (isClosed_le continuous_const (by fun_prop)).inter (isClosed_le continuous_const (by fun_prop))

theorem local_close (x d : ℝ) : Local x (close x d) := by
  intro l m l' m' z hl hm h s hs
  simpa only [hl s hs,hm s hs] using h s hs

theorem ordered (hW : IsBrownian W) : ∃ C : ℝ, 0 < C ∧ ∀ x d : ℝ, 0 < d →
    (reference W (W.map (input 0) : Measure Curve)).real (close x d) ≤ C*d^6 := by
  obtain ⟨C,hC,h⟩ := orderedEvent_bound hW
  refine ⟨C,hC,fun x d hd => ?_⟩
  have hp : MeasurePreserving (input 0) (W : Measure Curve) (W.map (input 0) : Measure Curve) :=
    ⟨(continuous_input _).measurable,by rw [ProbabilityMeasure.toMeasure_map]⟩
  let f := Prod.map (Prod.map (input 0) (input 0)) (input 0)
  have hf : MeasurePreserving f (law W) (reference W (W.map (input 0) : Measure Curve)) :=
    triple_preserving hp
  rw [measureReal_def,← hf.map_eq,Measure.map_apply hf.measurable (closed_close ..).measurableSet]
  refine (measureReal_mono (μ:=law W) (s₂:=orderedEvent x d) ?_).trans (h x d hd)
  intro z hz s hs i
  have hh := hz s hs
  simp only [f,Prod.map_fst,Prod.map_snd,input_apply,zero_mul,add_zero] at hh
  have hb (r : ℝ) (hr : -d ≤ Real.sqrt 2*r) : -d ≤ r := by
    by_contra! hlt
    have ht : 1 ≤ Real.sqrt 2 := Real.one_le_sqrt.mpr (by norm_num)
    nlinarith only [ht,hr,hlt,hd]
  cases i
  · change d ≤ z.2 s-z.2 x - (z.1.1 s-z.1.1 x-2*d)
    linarith only [hb (z.2 s-z.2 x - (z.1.1 s-z.1.1 x)) (by linarith only [hh.1])]
  · change d ≤ z.1.2 s-z.1.2 x+2*d - (z.2 s-z.2 x)
    linarith only [hb (z.1.2 s-z.1.2 x - (z.2 s-z.2 x)) (by linarith only [hh.2])]

variable {P Q : ProbabilityMeasure Curve} {ν τ : ProbabilityMeasure Landscape.Field}

theorem near (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (h₁ : T3 ν) (h₂ : T3 τ) (ht : 0 < t)
    (hε : 0 < ε) (N : ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ {u v : ℝ}, u ≤ t → v ≤ t → ∀ x d : ℝ,
      0 < d → (trials P Q ν τ (W.map (input 0) : Measure Curve)).real
        (observe u v ⁻¹' close x d) ≤ δ^N + δ^(-ε) * C * d^5 := by
  obtain ⟨C,hC,h⟩ := ordered hW
  refine ⟨C^(5/6:ℝ),by positivity,?_⟩
  filter_upwards [self_mem_nhdsWithin,equation_14_6 hW hP hQ hν hτ h₁ h₂ ht hε N] with δ hd he
  change 0 < δ at hd
  intro u v hu hv x d hpos
  refine (he hu hv x _ (local_close x d)).trans (add_le_add le_rfl ?_)
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  refine (Real.rpow_le_rpow measureReal_nonneg (h x d hpos) (by norm_num : (0:ℝ) ≤ 5/6)).trans_eq ?_
  rw [Real.mul_rpow hC.le (by positivity),← Real.rpow_natCast_mul hpos.le]
  norm_num

end LPP.ThreeBrownian

