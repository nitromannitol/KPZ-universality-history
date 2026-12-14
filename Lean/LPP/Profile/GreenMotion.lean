module

public import LPP.Profile.GreenMotionIntegrable
public import LPP.Profile.EndpointAge
public import LPP.Profile.Relabel
public import LPP.Profile.Green
import Mathlib.Tactic.Ring

/-!
# Difference of translation integrals at a fixed age, pp. 54–55

Regrouping by the moving site puts both integrals on the same middle
intervals. Relabeling cancels their expectations. The endpoint pieces
survive as the difference between a shared and two independent noises.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C v : ℝ} (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
  (hmax : MaxBound μ p ν C) (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)

include hν hv hlim

theorem integral_midPiece (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ) {T : Row → ℝ}
    (ht : Measurable T)
    (hi : Integrable (atUpdate s (midPiece false j s r a T)) (ν : Measure State)) :
    (∫ σ, atUpdate s (midPiece true j s r a T) σ ∂(ν : Measure State)) =
      ∫ σ, atUpdate s (midPiece false j s r a T) σ ∂(ν : Measure State) :=
  integral_relabel_state hν hv hlim s r (middle j s r a T) (measurable_middle j s r a ht)
    (fun h V => middle_offSite h V j s r a T) hi

theorem integral_pairedEnds_sub (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ) {T : Row → ℝ}
    (ht : Continuous T)
    (hi : ∀ d, Integrable (atUpdate s (pairedEnds d j s x a T)) (ν : Measure State)) :
    (∫ σ, atUpdate s (pairedEnds true j s x a T) σ ∂(ν : Measure State)) -
      (∫ σ, atUpdate s (pairedEnds false j s x a T) σ ∂(ν : Measure State)) =
      endpointTerm ν μ j s x a T := by
  let F (h : Row) (V : ℕ → Row) (w : Row) := T ∘ motionPair s x a h V w
  let J (h : Row) (V : ℕ → Row) (w : Row) (z : ℝ × ℝ) := motionPair s x a h V w z j
  have hq : Continuous (fun z : UpdateData × ℝ × ℝ =>
      motionPair s x a z.1.1.1 z.1.1.2 z.1.2 z.2) :=
    continuous_motionPair s x a continuous_fst.fst.fst continuous_fst.fst.snd
      continuous_fst.snd continuous_snd
  exact integral_relabel_ends_state hν hv hlim s x F J (ht.comp hq).measurable
    ((continuous_apply j).comp hq) (fun h V => motionPair_offPair h V s x a T)
    (fun h V => motionPair_offPair h V s x a (fun f => f j)) (hi true) (hi false)

theorem M_sub_Mtilde_of_integrable (j : ℤ) (s : ℕ) (a : ℝ) {T : Row → ℝ}
    (ht : Continuous T) (hs : ∀ (f : Row) (c : ℝ), T (fun l => f l+c) = T f)
    (hi : ∀ d r, Integrable (atUpdate s (midPiece d j s r a T)) (ν : Measure State))
    (he : ∀ d x, Integrable (atUpdate s (pairedEnds d j s x a T)) (ν : Measure State)) :
    M ν j s a T - Mtilde ν j s a T =
      ∑ x ∈ Finset.Icc (j-(s+1:ℕ)) j, endpointTerm ν μ j s x a T := by
  have htot (d : Bool) :
      (∫ σ, totalMotion d j s a T σ ∂(ν : Measure State)) =
        (∑ r ∈ Finset.Icc (j-s) j,
          ∫ σ, atUpdate s (midPiece d j s r a T) σ ∂(ν : Measure State)) +
        ∑ x ∈ Finset.Icc (j-(s+1:ℕ)) j,
          ∫ σ, atUpdate s (pairedEnds d j s x a T) σ ∂(ν : Measure State) := by
    simp_rw [totalMotion_split d j s a ht]
    rw [integral_add (integrable_finsetSum _ (fun r _ => hi d r))
        (integrable_finsetSum _ (fun r _ => he d r)),
      integral_finsetSum _ (fun r _ => hi d r), integral_finsetSum _ (fun r _ => he d r)]
  have hmid (r : ℤ) := integral_midPiece hν hv hlim j s r a ht.measurable (hi false r)
  rw [M, Mtilde, integral_congr_ae (ae_translateIntegral_motion j s a hν hs)]
  simp_rw [replacedIntegral_motion j s a ht, htot, hmid]
  rw [add_sub_add_left_eq_sub, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun x _ => integral_pairedEnds_sub hν hv hlim j s x a ht
    (fun d => he d x)

include hμ hmax

/-- At each age a translation-invariant Lipschitz cylinder test gives an
exact sum of two-site endpoint terms. The lift may have either sign. -/
theorem M_sub_Mtilde {ι : Type*} [Fintype ι] {T : (ι → ℝ) → ℝ} {L : ℝ≥0}
    (j : ℤ) (s : ℕ) (a : ℝ) (i : ι → ℤ) (ht : LipschitzWith L T)
    (hs : ∀ (u : ι → ℝ) (c : ℝ), T (fun k => u k + c) = T u) :
    M ν j s a (fun f => T (fun k => f (i k))) - Mtilde ν j s a (fun f => T (fun k => f (i k))) =
      ∑ x ∈ Finset.Icc (j-(s+1:ℕ)) j, endpointTerm ν μ j s x a (fun f => T (fun k => f (i k))) :=
  M_sub_Mtilde_of_integrable hν hv hlim j s a
    (ht.continuous.comp (continuous_pi fun k => continuous_apply (i k)))
    (fun f c => hs (fun k => f (i k)) c)
    (fun d r => integrable_midPiece hμ hν hmax d j s r a i ht)
    (fun d x => integrable_pairedEnds hμ hν hmax d j s x a i ht)

/-- In particular, the endpoint formula holds for the centered increment test. -/
theorem M_sub_Mtilde_Tk (j k : ℤ) (s : ℕ) (a d : ℝ) :
    M ν j s a (Tk d k) - Mtilde ν j s a (Tk d k) =
      ∑ x ∈ Finset.Icc (j-(s+1:ℕ)) j, endpointTerm ν μ j s x a (Tk d k) :=
  M_sub_Mtilde hμ hν hmax hv hlim j s a (fun b : Bool => if b then k else 0)
    (lipschitz_Tk_finite k d) (by intro u c; dsimp only; ring)

end LPP.Profile
