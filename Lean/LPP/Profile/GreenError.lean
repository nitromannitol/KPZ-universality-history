module

public import LPP.Profile.GreenArea
public import LPP.Profile.GreenPair
import Mathlib.Tactic.Linarith

/-!
# Exact error and its expected bound on one segment, p. 54

For the linear test the discrepancy equals the area of the marked-ancestor
event above the random lower cutoff. Removing the lift and the cutoff
bounds its mean by the boosted probability integrated over the triangle.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Profile
open Stationary

def liftSet (s : ℕ) (x k : ℤ) (a : ℝ) : Set (State × ℝ × ℝ) :=
  {z | pinned (-(s:ℤ)-1) z.1 x ≤ pinned (-(s:ℤ)-1) z.1 (x+1) ∧
    z.2 ∈ liftTriangle (max 0 (pinned (-(s:ℤ)-1) z.1 x + a - pinned (-(s:ℤ)-1) z.1 (x+1))) ∧
    Boost s x 0 k a z.2.1 z.2.2 z.1}

def liftError (s : ℕ) (x k : ℤ) (a : ℝ) (σ : State) : ℝ :=
  (liftSquare a).real (Prod.mk σ ⁻¹' liftSet s x k a)

variable (s : ℕ) (x k : ℤ) (a : ℝ)

theorem measurableSet_liftSet : MeasurableSet (liftSet s x k a) := by
  have hm (i : ℤ) : Measurable (fun z : State × ℝ × ℝ => pinned (-(s:ℤ)-1) z.1 i) :=
    (measurable_pi_apply i).comp ((measurable_pinned _).comp measurable_fst)
  exact (measurableSet_le (hm x) (hm (x+1))).inter
    (((measurableSet_lt (measurable_const.max (((hm x).add measurable_const).sub (hm (x+1))))
      measurable_snd.fst).inter (measurableSet_le measurable_snd.snd measurable_snd.fst)).inter
        (measurableSet_boost s x 0 k measurable_fst measurable_const
          measurable_snd.fst measurable_snd.snd))

theorem liftError_nonneg (σ : State) : 0 ≤ liftError s x k a σ := measureReal_nonneg

theorem liftError_integral (σ : State) : liftError s x k a σ =
    ∫ z, (liftSet s x k a).indicator (fun _ => (1:ℝ)) (σ,z) ∂liftSquare a := by
  have he (z : ℝ × ℝ) : (liftSet s x k a).indicator (fun _ => (1:ℝ)) (σ,z) =
      (Prod.mk σ ⁻¹' liftSet s x k a).indicator (fun _ => (1:ℝ)) z :=
    (indicator_comp_right (Prod.mk σ) (s := liftSet s x k a)
      (g := fun _ => (1:ℝ)) (x := z)).symm
  simp_rw [he]
  rw [integral_indicator_const _ ((measurableSet_liftSet ..).preimage measurable_prodMk_left),
    smul_eq_mul,mul_one]
  rfl

theorem integrable_liftError (ν : ProbabilityMeasure State) :
    Integrable (liftError s x k a) (ν : Measure State) := by
  have hi : Integrable ((liftSet s x k a).indicator (fun _ => (1:ℝ)))
      ((ν : Measure State).prod (liftSquare a)) :=
    (integrable_const _).indicator (measurableSet_liftSet ..)
  exact hi.integral_prod_left.congr (ae_of_all _ fun σ => (liftError_integral s x k a σ).symm)

variable {a k}

theorem replacedSegment_sub (hk : 0 ≤ k) (ha : 0 ≤ a) (d : ℝ) (σ : State) :
    replacedSegment k s x a (Tk d k) σ -
      segmentIntegral (later (s+1) σ) (pinned (-((s+1:ℕ):ℤ)) σ) k (s+1) x a (Tk d k) =
      liftError s x k a σ := by
  let h := pinned (-(s:ℤ)-1) σ
  rw [replacedSegment,segmentIntegral_succ]
  by_cases hpq : h x ≤ h (x+1)
  · have hh := (pairRow_twoSite s x a σ).replacement_linear (later s σ) s 0 k hk
      (d * (k:ℝ)) hpq ha
    refine hh.trans ?_
    let S : Set (ℝ × ℝ) := {z | Boost s x 0 k a z.1 z.2 σ}
    have hm : MeasurableSet S :=
      measurableSet_boost s x 0 k measurable_const measurable_const measurable_fst measurable_snd
    have he : Prod.mk σ ⁻¹' liftSet s x k a =
        liftTriangle (max 0 (h x+a-h (x+1))) ∩ S := by
      ext z
      exact and_iff_right hpq
    rw [liftError, he, liftTriangle_integral_one (le_max_left ..)
      (max_le ha (by linarith only [hpq])) hm]
    apply intervalIntegral.integral_congr
    intro α _
    apply intervalIntegral.integral_congr
    intro β _
    have hiff : (α,β) ∈ S ↔
        ancestor (later s σ) s (pairRow s x a σ (h (x+1)+α) (h (x+1)+β)) 0 = x ∧
        ancestor (later s σ) s (pairRow s x a σ (h (x+1)+α) (h (x+1)+β)) k = x+1 := by
      rw [show pairRow s x a σ (h (x+1)+α) (h (x+1)+β) =
        marked h (W (-(s:ℤ)) σ) x a (W (-(s:ℤ)) σ x+α) (W (-(s:ℤ)) σ (x+1)+β)
        from pairInput_boost _ _ _ _ hpq]
      rfl
    simp only [indicator, hiff]
  · rw [replacement_of_ge _ _ (le_of_not_ge hpq) ha,sub_self]
    have he : Prod.mk σ ⁻¹' liftSet s x k a = ∅ :=
      eq_empty_of_forall_notMem fun _ hz => hpq hz.1
    rw [liftError,he,measureReal_empty]

theorem liftError_mean_le (ν : ProbabilityMeasure State) (ha : 0 ≤ a) :
    (∫ σ, liftError s x k a σ ∂(ν : Measure State)) ≤
      ∫ α in (0:ℝ)..a, ∫ β in (0:ℝ)..α, boostProb ν s x k α β := by
  let g := fun z : ℝ × ℝ => boostProb ν s x k z.1 z.2
  have hg : Integrable g (liftSquare a) := boostProb_integrable ν s x k
  have hi : Integrable ((liftSet s x k a).indicator (fun _ => (1:ℝ)))
      ((ν : Measure State).prod (liftSquare a)) :=
    (integrable_const _).indicator (measurableSet_liftSet ..)
  simp_rw [liftError_integral]
  rw [integral_integral_swap
    (f := fun σ z => (liftSet s x k a).indicator (fun _ => (1:ℝ)) (σ,z)) hi,
    ← liftTriangle_full ha hg]
  apply integral_mono hi.integral_prod_right (hg.indicator (measurableSet_liftTriangle _))
  intro z
  let E := (fun σ : State => (σ,z)) ⁻¹' liftSet s x k a
  have he (σ : State) : (liftSet s x k a).indicator (fun _ => (1:ℝ)) (σ,z) =
      E.indicator (fun _ => (1:ℝ)) σ :=
    (indicator_comp_right (fun σ => (σ,z)) (s := liftSet s x k a)
      (g := fun _ => (1:ℝ)) (x := σ)).symm
  have hm : MeasurableSet E := (measurableSet_liftSet ..).preimage measurable_prodMk_right
  dsimp only
  simp_rw [he]
  rw [integral_indicator_const _ hm,smul_eq_mul,mul_one]
  by_cases hz : z ∈ liftTriangle 0
  · rw [indicator_of_mem hz]
    have heq : E ∩ {σ | Boost s x 0 k a z.1 z.2 σ} = E :=
      inter_eq_left.mpr fun _ hσ => hσ.2.2
    simpa only [heq] using lift_prob_le ν s x k z.1 z.2 ha E
  · rw [indicator_of_notMem hz, show E = ∅ from eq_empty_of_forall_notMem
      (fun _ hσ => hz ⟨(le_max_left ..).trans_lt hσ.2.1.1,hσ.2.1.2⟩), measureReal_empty]

end LPP.Profile
