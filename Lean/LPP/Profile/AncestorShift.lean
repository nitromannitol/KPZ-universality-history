module

public import LPP.Profile.AncestorComposition
public import LPP.Profile.MarkedEvent
public import LPP.Profile.Stationary
import Mathlib.Tactic.Ring

/-!
# Station shifts of the modified update, (4.5)–(4.6)

Shifting the state changes the pin on the input row. This common constant
is passed unchanged through the modified update and all later updates.
Neither the pin nor a tie in the maximization affects the translated
ancestor identities.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

theorem base_spatial (h : Row) (r : ℤ) (c : ℝ) (i : ℤ) :
    base (fun k => h (k+r) + c) i = base h (i+r) + c := by
  simp only [base, show i-1+r = i+r-1 by omega, max_add_add_right]

theorem marked_spatial (h w : Row) (x : ℤ) (a u v : ℝ) (r : ℤ) (c : ℝ) :
    marked (fun k => h (k+r) + c) (fun k => w (k+r)) x a u v =
      fun k => marked h w (x+r) a u v (k+r) + c := by
  funext k
  simp only [marked, base_spatial, show k+1+r = k+r+1 by omega,
    show x+1+r = x+r+1 by omega]
  split_ifs <;> first | omega | ring

theorem pinned_spatial (t r : ℤ) (σ : State) :
    pinned t (shift (-(site r 0)) σ) =
      fun k => pinned t σ (k+r) + -pinned t σ r := by
  funext k
  rw [pinned_shift,add_zero]
  simp only [pinned,pin]
  ring

variable (s : ℕ) (x i j : ℤ) (a u v : ℝ) (r : ℤ) (σ : State)

theorem later_shift :
    later s (shift (-(site r 0)) σ) = fun n k => later s σ n (k+r) := by
  funext n k
  simp only [later,W_shift,add_zero]

theorem modified_shift :
    modified s x a u v (shift (-(site r 0)) σ) =
      fun k => modified s (x+r) a u v σ (k+r) + -pinned (-(s:ℤ)-1) σ r := by
  have hw : W (-(s:ℤ)) (shift (-(site r 0)) σ) =
      fun k => W (-(s:ℤ)) σ (k+r) := by
    funext k
    rw [W_shift,add_zero]
  unfold modified
  rw [pinned_spatial,hw,marked_spatial]

theorem markedOutput_shift :
    markedOutput s x a u v (shift (-(site r 0)) σ) i =
      markedOutput s (x+r) a u v σ (i+r) - pinned (-(s:ℤ)-1) σ r := by
  unfold markedOutput
  rw [later_shift,modified_shift,Qs_add_const]
  dsimp only
  rw [Qs_spatial]
  exact (sub_eq_add_neg _ _).symm

theorem markedAncestor_shift :
    markedAncestor s x i a u v (shift (-(site r 0)) σ) + r =
      markedAncestor s (x+r) (i+r) a u v σ := by
  unfold markedAncestor
  rw [later_shift,modified_shift,ancestor_add_const,ancestor_spatial]

theorem markedPair_shift :
    MarkedPair s x i j a u v (shift (-(site r 0)) σ) ↔
      MarkedPair s (x+r) (i+r) (j+r) a u v σ := by
  unfold MarkedPair
  rw [← markedAncestor_shift,← markedAncestor_shift]
  omega

theorem boost_shift :
    Boost s x i j a u v (shift (-(site r 0)) σ) ↔
      Boost s (x+r) (i+r) (j+r) a u v σ := by
  simp only [Boost,W_shift,add_zero,show x+1+r = x+r+1 by omega,markedPair_shift]

section Law

variable {π : ProbabilityMeasure Environment} {ν : ProbabilityMeasure State}

theorem measure_markedPair_shift (hν : RecoveringLaw π ν) (s : ℕ) (x i j : ℤ) (a u v : ℝ)
    (r : ℤ) : (ν : Measure State) {σ | MarkedPair s (x+r) (i+r) (j+r) a u v σ} =
      (ν : Measure State) {σ | MarkedPair s x i j a u v σ} := by
  have hm : MeasurableSet {σ | MarkedPair s x i j a u v σ} :=
    measurableSet_markedPair s x i j measurable_id measurable_const measurable_const measurable_const
  rw [← (hν.preserving (-(site r 0))).measure_preimage hm.nullMeasurableSet]
  exact congrArg _ (Set.ext fun σ => (markedPair_shift s x i j a u v r σ).symm)

theorem measure_boost_shift (hν : RecoveringLaw π ν) (s : ℕ) (x i j : ℤ) (a u v : ℝ)
    (r : ℤ) : (ν : Measure State) {σ | Boost s (x+r) (i+r) (j+r) a u v σ} =
      (ν : Measure State) {σ | Boost s x i j a u v σ} := by
  have hm : MeasurableSet {σ | Boost s x i j a u v σ} :=
    measurableSet_boost s x i j measurable_id measurable_const measurable_const measurable_const
  rw [← (hν.preserving (-(site r 0))).measure_preimage hm.nullMeasurableSet]
  exact congrArg _ (Set.ext fun σ => (boost_shift s x i j a u v r σ).symm)

theorem measure_markedPair_zero (hν : RecoveringLaw π ν) (s : ℕ) (x i j : ℤ) (a u v : ℝ) :
    (ν : Measure State) {σ | MarkedPair s x i j a u v σ} =
      (ν : Measure State) {σ | MarkedPair s (x-i) 0 (j-i) a u v σ} := by
  simpa only [sub_add_cancel,zero_add] using
    measure_markedPair_shift hν s (x-i) 0 (j-i) a u v i

theorem measureReal_markedPair_zero (hν : RecoveringLaw π ν) (s : ℕ) (x i j : ℤ) (a u v : ℝ) :
    (ν : Measure State).real {σ | MarkedPair s x i j a u v σ} =
      (ν : Measure State).real {σ | MarkedPair s (x-i) 0 (j-i) a u v σ} :=
  congrArg ENNReal.toReal (measure_markedPair_zero hν s x i j a u v)

theorem measureReal_boost_zero (hν : RecoveringLaw π ν) (s : ℕ) (x i j : ℤ) (a u v : ℝ) :
    (ν : Measure State).real {σ | Boost s x i j a u v σ} =
      (ν : Measure State).real {σ | Boost s (x-i) 0 (j-i) a u v σ} := by
  simpa only [sub_add_cancel,zero_add,Measure.real] using
    congrArg ENNReal.toReal (measure_boost_shift hν s (x-i) 0 (j-i) a u v i)

end Law
end LPP.Profile
