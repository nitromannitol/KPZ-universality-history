module

public import LPP.Profile.RelabelLaw
public import LPP.Profile.RelabelProduct

/-!
# Cancellation and resampling on the stationary state, pp. 54–55

All integrability assumptions here concern the original tests of the state.
The pinned height and later weight rows are left fixed by resampling.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v : ℝ}
  (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
  (s : ℕ) (x : ℤ)

include hν hv hlim

theorem integrable_relabel_state_iff (T : Row → (ℕ → Row) → Row → ℝ)
    (hm : Measurable (fun z : UpdateData => T z.1.1 z.1.2 z.2))
    (ho : ∀ h b, OffSite x (T h b)) :
    Integrable (atUpdate s (fun h b w => T h b (relabel x w))) (ν : Measure State) ↔
      Integrable (atUpdate s T) (ν : Measure State) := by
  have hm' : Measurable (fun z : UpdateData => T z.1.1 z.1.2 (relabel x z.2)) :=
    hm.comp (measurable_fst.prodMk ((measurable_relabel x).comp measurable_snd))
  rw [integrable_atUpdate_iff hν hv hlim s (T := fun h b w => T h b (relabel x w)) hm',
      integrable_atUpdate_iff hν hv hlim s (T := T) hm]
  exact integrable_relabel_prod_iff (T := fun y : Row × (ℕ → Row) => T y.1 y.2)
    hm (fun y => ho y.1 y.2)

theorem integral_relabel_state (T : Row → (ℕ → Row) → Row → ℝ)
    (hm : Measurable (fun z : UpdateData => T z.1.1 z.1.2 z.2))
    (ho : ∀ h b, OffSite x (T h b)) (hi : Integrable (atUpdate s T) (ν : Measure State)) :
    (∫ σ, atUpdate s (fun h b w => T h b (relabel x w)) σ ∂(ν : Measure State)) =
      ∫ σ, atUpdate s T σ ∂(ν : Measure State) := by
  have hm' : Measurable (fun z : UpdateData => T z.1.1 z.1.2 (relabel x z.2)) :=
    hm.comp (measurable_fst.prodMk ((measurable_relabel x).comp measurable_snd))
  rw [integral_atUpdate hν hv hlim s (T := fun h b w => T h b (relabel x w)) hm',
      integral_atUpdate hν hv hlim s (T := T) hm]
  exact integral_relabel_prod (T := fun y : Row × (ℕ → Row) => T y.1 y.2)
    hm (fun y => ho y.1 y.2) ((integrable_atUpdate_iff hν hv hlim s (T := T) hm).mp hi)

theorem integral_relabel_gap_state (G : Row → (ℕ → Row) → Row → ℝ × ℝ → ℝ)
    (hm : Measurable (fun z : UpdateData × ℝ × ℝ => G z.1.1.1 z.1.1.2 z.1.2 z.2))
    (ho : ∀ h b, OffPair x (G h b))
    (hd : Integrable (atUpdate s (fun h b w => G h b (relabel x w) (w (x+1),w (x+1))))
      (ν : Measure State))
    (hi : Integrable (atUpdate s (fun h b w => G h b w (w x,w (x+1)))) (ν : Measure State)) :
    (∫ σ, atUpdate s (fun h b w => G h b (relabel x w) (w (x+1),w (x+1))) σ
      ∂(ν : Measure State)) -
      (∫ σ, atUpdate s (fun h b w => G h b w (w x,w (x+1))) σ ∂(ν : Measure State)) =
    ∫ σ, atUpdate s (fun h b w => ∫ p : ℝ × ℝ, G h b w (p.1,p.1) - G h b w p ∂μ.prod μ)
      σ ∂(ν : Measure State) := by
  let D (h : Row) (b : ℕ → Row) (w : Row) := G h b (relabel x w) (w (x+1),w (x+1))
  let I (h : Row) (b : ℕ → Row) (w : Row) := G h b w (w x,w (x+1))
  let K (h : Row) (b : ℕ → Row) (w : Row) :=
    ∫ p : ℝ × ℝ, G h b w (p.1,p.1) - G h b w p ∂μ.prod μ
  have hw (k : ℤ) : Measurable (fun z : UpdateData => z.2 k) := by fun_prop
  have hD : Measurable (fun z : UpdateData => D z.1.1 z.1.2 z.2) :=
    hm.comp ((measurable_fst.prodMk ((measurable_relabel x).comp measurable_snd)).prodMk
      ((hw (x+1)).prodMk (hw (x+1))))
  have hI : Measurable (fun z : UpdateData => I z.1.1 z.1.2 z.2) :=
    hm.comp (measurable_id.prodMk ((hw x).prodMk (hw (x+1))))
  have hK : Measurable (fun z : UpdateData => K z.1.1 z.1.2 z.2) := by
    have hi' : Measurable (fun z : UpdateData × ℝ × ℝ =>
        G z.1.1.1 z.1.1.2 z.1.2 (z.2.1,z.2.1) - G z.1.1.1 z.1.1.2 z.1.2 z.2) :=
      (hm.comp (measurable_fst.prodMk (measurable_snd.fst.prodMk measurable_snd.fst))).sub hm
    exact (hi'.stronglyMeasurable.integral_prod_right' (ν := μ.prod μ)).measurable
  change (∫ σ, atUpdate s D σ ∂(ν : Measure State)) - (∫ σ, atUpdate s I σ ∂(ν : Measure State)) =
    ∫ σ, atUpdate s K σ ∂(ν : Measure State)
  rw [integral_atUpdate hν hv hlim s (T := D) hD, integral_atUpdate hν hv hlim s (T := I) hI,
    integral_atUpdate hν hv hlim s (T := K) hK]
  exact integral_relabel_gap_prod (G := fun y : Row × (ℕ → Row) => G y.1 y.2)
    hm (fun y => ho y.1 y.2) ((integrable_atUpdate_iff hν hv hlim s (T := D) hD).mp hd)
    ((integrable_atUpdate_iff hν hv hlim s (T := I) hI).mp hi)

end LPP.Profile
