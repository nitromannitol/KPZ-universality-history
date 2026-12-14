module

public import LPP.Profile.GreenTest
public import LPP.Profile.TranslationBasic
public import LPP.Profile.Boost
import Mathlib.Tactic.Ring

/-!
# The first update on one translating segment, pp. 53–54

The two variables in the replacement shape are heights before adding
the weights. The other inputs keep the lift on the left and their old
values on the right. The whole sum uses the cone of the original path.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped NNReal Interval

namespace LPP.Profile
open Stationary

def pairInput (h w : Row) (x : ℤ) (a u v : ℝ) : Row := fun k =>
  if k < x then base h (k+1) + w k + a
  else if k = x then w k + u
  else if k = x+1 then w k + v
  else base h k + w k

theorem pairInput_twoSite (h w : Row) (x : ℤ) (a : ℝ) : TwoSite (pairInput h w x a) x := by
  intro u v k
  unfold pairInput
  split_ifs <;> first | omega | ring

theorem pairInput_curve (h w : Row) (x : ℤ) (a t : ℝ) :
    pairInput h w x a (max (h x+a) t) (max t (h (x+1))) = update w (segment h x a t) := by
  funext k
  simp only [pairInput, update]
  by_cases hk : k < x
  · rw [ite_eq_left hk, segment_left hk, segment_left (by omega : k-1 < x), base]
    simp only [sub_add_cancel, add_sub_cancel_right, max_add_add_right]
    ring
  rw [ite_eq_right hk]
  by_cases he : k = x
  · subst k
    rw [ite_eq_left rfl, segment_at, segment_left (by omega : x-1 < x), sub_add_cancel]
  rw [ite_eq_right he]
  by_cases hn : k = x+1
  · subst k
    rw [ite_eq_left rfl, add_sub_cancel_right, segment_at,
      segment_right (by omega : x < x+1)]
  rw [ite_eq_right hn, segment_right (by omega : x < k),
    segment_right (by omega : x < k-1),base,add_comm]

theorem pairInput_boost {h : Row} (w : Row) {x : ℤ} (a α β : ℝ)
    (hpq : h x ≤ h (x+1)) :
    pairInput h w x a (h (x+1)+α) (h (x+1)+β) =
      marked h w x a (w x+α) (w (x+1)+β) := by
  have he : base h (x+1) = h (x+1) := by simp [base,max_eq_right hpq]
  funext k
  simp only [pairInput,marked,he]
  split_ifs <;> first | rfl | subst_vars; ring

def pairRow (s : ℕ) (x : ℤ) (a : ℝ) (σ : State) (u v : ℝ) : Row :=
  pairInput (pinned (-(s:ℤ)-1) σ) (W (-(s:ℤ)) σ) x a u v

def pairOutput (s : ℕ) (x : ℤ) (a : ℝ) (σ : State) (z : ℝ × ℝ) : Row :=
  Qs (later s σ) s (pairRow s x a σ z.1 z.2)

def replacedSegment (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ) (T : Row → ℝ) (σ : State) : ℝ :=
  replacementLine (T ∘ pairOutput s x a σ) (fun z => pairOutput s x a σ z j)
    (pinned (-(s:ℤ)-1) σ x) (pinned (-(s:ℤ)-1) σ (x+1)) a

def replacedIntegral (j : ℤ) (s : ℕ) (a : ℝ) (T : Row → ℝ) (σ : State) : ℝ :=
  ∑ x ∈ Finset.Icc (j - (s+1:ℕ)) j, replacedSegment j s x a T σ

def Mtilde (ν : ProbabilityMeasure State) (j : ℤ) (s : ℕ) (a : ℝ) (T : Row → ℝ) : ℝ :=
  ∫ σ, replacedIntegral j s a T σ ∂(ν : Measure State)

variable (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ) (T : Row → ℝ) (σ : State)

theorem pairRow_twoSite : TwoSite (pairRow s x a σ) x := pairInput_twoSite _ _ _ _

theorem pairOutput_maxOutput : MaxOutput (fun z => pairOutput s x a σ z j) :=
  (pairRow_twoSite s x a σ).maxOutput (later s σ) s j

theorem continuous_pairOutput : Continuous (pairOutput s x a σ) :=
  continuous_pi fun i => (pairOutput_maxOutput i s x a σ).lipschitz.continuous

theorem pairOutput_curve (t : ℝ) :
    pairOutput s x a σ (liftCurve (pinned (-(s:ℤ)-1) σ x) (pinned (-(s:ℤ)-1) σ (x+1)) a t) =
      Qs (later (s+1) σ) (s+1) (segment (pinned (-((s+1:ℕ):ℤ)) σ) x a t) := by
  have h₀ : later (s+1) σ 0 = W (-(s:ℤ)) σ := by
    unfold later
    congr 1
    omega
  have h₁ : (fun n => later (s+1) σ (n+1)) = later s σ := by
    funext n
    unfold later
    congr 1
    omega
  rw [Qs_cons,h₀,h₁,show -((s+1:ℕ):ℤ) = -(s:ℤ)-1 by omega]
  exact congrArg (Qs _ _) (pairInput_curve _ _ _ _ _)

theorem segmentIntegral_succ :
    segmentIntegral (later (s+1) σ) (pinned (-((s+1:ℕ):ℤ)) σ) j (s+1) x a T =
      liftedLine (T ∘ pairOutput s x a σ) (fun z => pairOutput s x a σ z j)
        (pinned (-(s:ℤ)-1) σ x) (pinned (-(s:ℤ)-1) σ (x+1)) a := by
  unfold segmentIntegral liftedLine
  simp only [Function.comp_def, pairOutput_curve]
  rw [show -((s+1:ℕ):ℤ) = -(s:ℤ)-1 by omega]

theorem replacedIntegral_zero (ht : Continuous T) :
    replacedIntegral j s 0 T σ = translateIntegral j (s+1) 0 T σ := by
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [replacedSegment,segmentIntegral_succ]
  exact replacement_zero (ht.comp (continuous_pairOutput s x 0 σ))
    (pairOutput_maxOutput j s x 0 σ).lipschitz _ _

theorem Mtilde_zero (ν : ProbabilityMeasure State) (ht : Continuous T) :
    Mtilde ν j s 0 T = M ν j (s+1) 0 T :=
  integral_congr_ae (ae_of_all _ fun σ => replacedIntegral_zero j s T σ ht)

end LPP.Profile
