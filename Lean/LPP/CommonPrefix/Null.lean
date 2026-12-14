module

public import LPP.CommonPrefix.Common
public import LPP.BoundaryTest.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Simultaneous uniqueness on the independent input space -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Profile Stationary SeparationLaw Reports ReportLaw
open ReportMarks (Data)

def UniqueData (μ : Measure ℝ) (t₀ : ℤ) (z : Data) :=
  ∀ o, Begins o t₀ → Plan.Unique μ o z t₀

theorem measurableSet_uniqueData (μ : Measure ℝ) (t₀ : ℤ) :
    MeasurableSet {z | UniqueData μ t₀ z} := by
  simp only [UniqueData,Plan.Unique,Untied,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact (measurableSet_eq_fun ((measurable_pi_apply _).comp (measurable_profile ..))
    ((measurable_pi_apply _).comp (measurable_profile ..))).compl

variable {σ : State} {t₀ : ℤ} {z z' : Data}

theorem uniqueData_same (h : ReportMarks.Same t₀ z z') (hs : UniqueData μ t₀ z) :
    UniqueData μ t₀ z' := by
  intro o ho t ht
  rw [← profile_congr μ h ho ht.2.le]
  exact hs o ho t ht

theorem untied_add {r : Row} (h : Untied r) (a : ℝ) : Untied (fun x => r x+a) :=
  fun x he => h x (add_right_cancel he)

theorem uniqueData_of_regular (hs : SeparationLaw.Regular μ σ)
    (hd : ReportMarks.Represents t₀ σ z) : UniqueData μ t₀ z := by
  intro o ho t ht
  have hu : Untied (ReportMarks.row t₀ t z) := by
    rw [hd.row_eq hs.rule ht.1]
    simpa only [sub_eq_add_neg] using untied_add (hs.original t) (-(H t₀ σ 0))
  cases o with
  | none => exact hu
  | some a =>
    by_cases ha : layer a ≤ t
    · have hw := point_source (ha.trans ht.2.le)
      have h₀ := ho a rfl
      obtain ⟨O,rfl⟩ : ∃ O, point O = a := ⟨source a,hw⟩
      rw [layer_point] at h₀
      simp only [BoundaryData.profile,ite_eq_left ha,hd.rows_later h₀,hd.markedRow_eq hs.rule μ h₀,Qs_add_const]
      exact untied_add (hs.modified O _) _
    simpa only [BoundaryData.profile,ite_eq_right ha] using hu

variable [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v' : ℝ}

theorem uniqueData_ae (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v' ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v') (t₀ : ℤ) :
    ∀ᵐ z ∂(pinnedLaw ν).prod (iid μ), UniqueData μ t₀ z := by
  have hp := input_preserving hν hv hlim t₀
  rw [← hp.map_eq,ae_map_iff hp.measurable.aemeasurable (measurableSet_uniqueData μ t₀)]
  have hf : MeasurePreserving Prod.fst ((ν : Measure State).prod (iid μ)) (ν : Measure State) :=
    measurePreserving_fst
  filter_upwards [hf.quasiMeasurePreserving.ae (regular_ae hμ hν hv hlim)] with a hs
  exact uniqueData_of_regular hs (ReportMarks.represents_input t₀ a)

end LPP.CommonPrefix
