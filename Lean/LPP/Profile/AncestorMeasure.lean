module

public import LPP.Profile.AncestorShift
public import LPP.Profile.AncestorMarked
public import LPP.Profile.TwoSiteMeasure

/-!
# Covariance of the two-site measure, (4.6)

The change of variables shifts the state, relabels the station by `x-r`,
and leaves both the age and the two integration variables unchanged.
This gives covariance on all data before passing to tests of the output.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Profile
open Stationary

def trialShift (r : ℤ) : Trial → Trial := Prod.map id (shift (-(site r 0)))

def recordShift (r : ℤ) (R : Record) : Record :=
  (R.1,R.2.1-r,trialShift r R.2.2)

theorem measurable_trialShift (r : ℤ) : Measurable (trialShift r) :=
  measurable_fst.prodMk ((continuous_shift _).measurable.comp measurable_snd)

theorem measurable_recordShift (r : ℤ) : Measurable (recordShift r) :=
  measurable_fst.prodMk ((measurable_snd.fst.sub measurable_const).prodMk
    ((measurable_trialShift r).comp measurable_snd.snd))

theorem recordShift_tag (r : ℤ) (s : ℕ) (x : ℤ) :
    recordShift r ∘ tag s (x+r) = tag s x ∘ trialShift r := by
  funext t
  simp only [Function.comp_apply, tag, recordShift, add_sub_cancel_right]

theorem result_shift (r : ℤ) (R : Record) (k : ℤ) :
    result (recordShift r R) k = result R (k+r) - pinned (-(R.1:ℤ)-1) R.2.2.2 r := by
  simp only [result,recordShift,trialShift,Prod.map, id_eq,markedOutput_shift,sub_add_cancel]

variable {π : ProbabilityMeasure Environment} {ν : ProbabilityMeasure State}
  (hν : RecoveringLaw π ν) (μ : Measure ℝ) [IsProbabilityMeasure μ] (i j r : ℤ)
include hν

theorem trialShift_preserving :
    MeasurePreserving (trialShift r) (trialLaw ν) (trialLaw ν) := by
  have he : MeasurePreserving id noiseSquare noiseSquare := ⟨measurable_id,Measure.map_id⟩
  exact he.prod (hν.preserving _)

theorem piece_shift (s : ℕ) (x : ℤ) :
    MeasurePreserving (trialShift r) (piece μ ν (i+r) (j+r) s (x+r)) (piece μ ν i j s x) := by
  have he : trialShift r ⁻¹' pairEvent s x i j = pairEvent s (x+r) (i+r) (j+r) :=
    Set.ext fun t => markedPair_shift s x i j 0 t.1.1 t.1.2 r t.2
  have hp := (trialShift_preserving hν r).restrict_preimage (measurableSet_pairEvent s x i j)
  rw [he] at hp
  have hf : Measurable (fun t : Trial => ENNReal.ofReal (KF μ t.1.1 t.1.2)) := by
    have hc := (monotone_cdf μ).measurable
    exact ((hc.comp (measurable_fst.fst.min measurable_fst.snd)).mul
      (measurable_const.sub (hc.comp (measurable_fst.fst.max measurable_fst.snd)))).ennreal_ofReal
  refine ⟨hp.measurable,Measure.ext fun E hE => ?_⟩
  rw [Measure.map_apply hp.measurable hE, piece, piece,
    withDensity_apply _ (hE.preimage hp.measurable), withDensity_apply _ hE]
  exact (hp.restrict_preimage hE).lintegral_comp hf

theorem ageLaw_shift (s : ℕ) :
    MeasurePreserving (recordShift r) (ageLaw μ ν (i+r) (j+r) s) (ageLaw μ ν i j s) := by
  have hm := measurable_recordShift r
  refine ⟨hm,?_⟩
  unfold ageLaw
  rw [Measure.map_finset_sum hm.aemeasurable]
  symm
  refine Finset.sum_bij (fun x _ => x+r) ?_ ?_ ?_ ?_
  · simp only [Finset.mem_Icc]
    intros
    omega
  · intros
    omega
  · intro y hy
    rw [Finset.mem_Icc] at hy
    exact ⟨y-r,Finset.mem_Icc.mpr (by omega),sub_add_cancel _ _⟩
  · intro x _
    rw [Measure.map_map hm (measurable_tag _ _),recordShift_tag,
      ← Measure.map_map (measurable_tag _ _) (measurable_trialShift _),
      (piece_shift hν μ i j r s x).map_eq]

theorem twoSiteLaw_shift :
    MeasurePreserving (recordShift r) (twoSiteLaw μ ν (i+r) (j+r)) (twoSiteLaw μ ν i j) := by
  refine ⟨measurable_recordShift r,?_⟩
  unfold twoSiteLaw
  rw [Measure.map_sum (measurable_recordShift r).aemeasurable]
  exact congrArg Measure.sum (funext fun s => (ageLaw_shift hν μ i j r s).map_eq)

theorem Dij_shift {T : Row → ℝ≥0∞} (hm : Measurable T)
    (hc : ∀ (h : Row) (c : ℝ), T (fun k => h k + c) = T h) :
    Dij μ ν i j T = Dij μ ν (i+r) (j+r) (fun h => T (fun k => h (k+r))) := by
  unfold Dij
  rw [← (twoSiteLaw_shift hν μ i j r).lintegral_comp (f := fun R => T (result R))
    (hm.comp measurable_result)]
  refine lintegral_congr fun R => ?_
  change T (result (recordShift r R)) = T (fun k => result R (k+r))
  rw [show result (recordShift r R) =
      (fun k => result R (k+r) + -pinned (-(R.1:ℤ)-1) R.2.2.2 r) by
    funext k
    exact result_shift r R k]
  exact hc (fun k => result R (k+r)) _

theorem Dij_one_shift :
    Dij μ ν (i+r) (j+r) (fun _ => 1) = Dij μ ν i j (fun _ => 1) :=
  (Dij_shift hν μ i j r (T := fun _ => 1) measurable_const (fun _ _ => rfl)).symm

theorem Dij_one_zero :
    Dij μ ν i j (fun _ => 1) = Dij μ ν 0 (j-i) (fun _ => 1) := by
  simpa only [zero_add,sub_add_cancel] using Dij_one_shift hν μ 0 (j-i) i

end LPP.Profile
