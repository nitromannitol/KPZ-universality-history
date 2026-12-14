module

public import LPP.Profile.RelabelState

/-!
# The endpoint identity in the stationary experiment, p. 55

This applies the relabeling argument to the paired oriented line integrals.
The kernel computation can then be made separately for each state.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

theorem measurable_ends_comp {Ω : Type*} [MeasurableSpace Ω] [TopologicalSpace Ω]
    [OpensMeasurableSpace Ω] {F J : Ω → ℝ × ℝ → ℝ}
    (hf : Measurable (Function.uncurry F)) (hj : Continuous (Function.uncurry J)) :
    Measurable (fun z : Ω × ℝ × ℝ => ends (F z.1) (J z.1) z.2) := by
  have hu : Continuous (fun z : (Ω × ℝ × ℝ) × ℝ => (z.1.1,z.2,z.1.2.2)) := by fun_prop
  have hv : Continuous (fun z : (Ω × ℝ × ℝ) × ℝ => (z.1.1,z.1.2.1,z.2)) := by fun_prop
  exact (measurable_lineIntegral (a := fun _ : Ω × ℝ × ℝ => 0)
    (F := fun p t => F p.1 (t,p.2.2)) (J := fun p t => J p.1 (t,p.2.2))
    (hf.comp (measurable_fst.fst.prodMk (measurable_snd.prodMk measurable_fst.snd.snd))) (hj.comp hu) measurable_const measurable_snd.fst).sub
    (measurable_lineIntegral (a := fun _ : Ω × ℝ × ℝ => 0)
      (F := fun p t => F p.1 (p.2.1,t)) (J := fun p t => J p.1 (p.2.1,t))
      (hf.comp (measurable_fst.fst.prodMk (measurable_fst.snd.fst.prodMk measurable_snd))) (hj.comp hv) measurable_const measurable_snd.snd)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v : ℝ}
  (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
  (s : ℕ) (x : ℤ)

include hν hv hlim

theorem integral_relabel_ends_state (F J : Row → (ℕ → Row) → Row → ℝ × ℝ → ℝ)
    (hm : Measurable (fun z : UpdateData × ℝ × ℝ => F z.1.1.1 z.1.1.2 z.1.2 z.2))
    (hc : Continuous (fun z : UpdateData × ℝ × ℝ => J z.1.1.1 z.1.1.2 z.1.2 z.2))
    (hf : ∀ h b, OffPair x (F h b)) (hj : ∀ h b, OffPair x (J h b))
    (hd : Integrable (atUpdate s (fun h b w => ends (F h b (relabel x w))
      (J h b (relabel x w)) (w (x+1),w (x+1)))) (ν : Measure State))
    (hi : Integrable (atUpdate s (fun h b w => ends (F h b w) (J h b w)
      (w x,w (x+1)))) (ν : Measure State)) :
    (∫ σ, atUpdate s (fun h b w => ends (F h b (relabel x w)) (J h b (relabel x w))
      (w (x+1),w (x+1))) σ ∂(ν : Measure State)) -
    (∫ σ, atUpdate s (fun h b w => ends (F h b w) (J h b w) (w x,w (x+1))) σ
      ∂(ν : Measure State)) =
    ∫ σ, atUpdate s (fun h b w => ∫ p, endGap (F h b w) (J h b w) p ∂μ.prod μ)
      σ ∂(ν : Measure State) :=
  integral_relabel_gap_state hν hv hlim s x (fun h b w => ends (F h b w) (J h b w))
    (measurable_ends_comp (F := fun z : UpdateData => F z.1.1 z.1.2 z.2)
      (J := fun z : UpdateData => J z.1.1 z.1.2 z.2) hm hc)
    (fun h b => (hf h b).ends (hj h b)) hd hi

end LPP.Profile
