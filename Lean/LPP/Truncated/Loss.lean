module

public import LPP.Truncated.Basic
public import LPP.StartLaw.Tail
public import LPP.Profile.MomentRaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The loss is supported on the event of a distant starting point -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Truncated
open Stationary Layer Shape Landscape LowerTail Contact NeighborWidth StartLaw
open Profile (H pinned Row Realization)
open GaussianMax (peak)
open RecoveryBox (Index)
open BlockDensity (ArrayEnv)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T j : ℤ} {a : ℕ} {s : State}
  {d e p r v R B C c z n : ℝ}

@[fun_prop] theorem measurable_offset_apply (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (d e : ℝ) (hf : Fits T j a) (i : Index a) :
    Measurable (fun ω => offset μ d e hf ω i) :=
  (measurable_pi_apply i).comp (measurable_offset μ d e hf)

theorem integrable_offset (hμ : ConditionB μ) (d e : ℝ) (hT : 0 < T)
    (hf : Fits T j a) (i : Index a) :
    Integrable (fun ω => offset μ d e hf ω i) (iid μ) := by
  refine Integrable.add (g := fun _ => (e-d)*(i.val:ℝ))
    (f := fun ω => K ω d (intercept (simplex μ) d) (hf i)) ?_ (integrable_const _)
  have hp := mean_lt_label hμ d
  refine (integrable_const ((2+label μ d+price μ (label μ d))*T)).mono'
    (measurable_K ..).aestronglyMeasurable ?_
  filter_upwards [hμ.ae_weights] with ω hω
  have h := bounded_K hμ hp (left_mem_Icc.mpr le_rfl) hT hω (hf i) (by simp)
  rw [price_label hμ,slope_label hμ] at h
  rwa [Real.norm_eq_abs,price_label hμ]

theorem loss_nonneg (hs : ∀ x, Update x s) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (d e : ℝ) (hf : Fits T j a) : 0 ≤ loss μ d e hf s := by
  rw [loss,sub_nonneg,restricted,peak]
  refine Finset.sup'_le _ _ fun i _ => ?_
  change Profile.Z e i s + offset μ d e hf (array s) i ≤ _
  rw [station_eq]
  exact sub_le_sub (sub_le_sub (arrival_le_H hs _) le_rfl) le_rfl

theorem loss_le (μ : Measure ℝ) [IsProbabilityMeasure μ] (d e : ℝ)
    (hf : Fits T j a) (s : State) (i : Index a) :
    loss μ d e hf s ≤ H T s j - (H 0 s i + arrival (array s) (hf i)) := by
  have he : Profile.Z e i s + offset μ d e hf (array s) i ≤ restricted μ d e hf (actual s) :=
    Finset.le_sup' (fun k : Index a => Profile.Z e k s + offset μ d e hf (array s) k)
      (Finset.mem_univ i)
  rw [station_eq] at he
  unfold loss
  linarith only [he]

theorem loss_zero (hs : ∀ x, Update x s) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (d e : ℝ) (hT : 0 < T) (hf : Fits T j a) (hi : |start T j s| ≤ (a:ℤ)) :
    loss μ d e hf s = 0 := by
  obtain ⟨_,he⟩ := start_arrival hs hT j
  let i : Index a := ⟨start T j s,Finset.mem_Icc.mpr (abs_le.mp hi)⟩
  refine le_antisymm ((loss_le μ d e hf s i).trans ?_) (loss_nonneg hs μ d e hf)
  exact sub_nonpos.mpr he.ge

def envelope (T : ℤ) (s : State) : ℝ :=
  Profile.rowMax (Finset.Icc (-T) T) (pinned 0 s) + 2*T

@[fun_prop] theorem measurable_envelope (T : ℤ) : Measurable (envelope T) := by
  unfold envelope
  fun_prop

theorem loss_bound (hs : ∀ x, Update x s) (hw : ∀ x, array s x ∈ Icc (0:ℝ) 1)
    (μ : Measure ℝ) [IsProbabilityMeasure μ] (d e : ℝ) (hT : 0 < T) (hf : Fits T j a) :
    loss μ d e hf s ≤ envelope T s := by
  obtain ⟨hi,he⟩ := start_arrival hs hT j
  have hl := loss_le μ d e hf s (zeroIndex a)
  have hzero : H 0 s (zeroIndex a) = 0 := by change H 0 s 0 = _; simp
  rw [hzero,zero_add,← he] at hl
  have hp := arrival_nonneg (fun x => (hw x).1) (hf (zeroIndex a))
  have h : arrival (array s) hi ≤ 2*T := by
    rw [arrival_eq_passage]
    have ha := (passage_mem_Icc hw hi).2
    rw [layer_site,layer_site,sub_zero] at ha
    have ht : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T by omega)
    linarith only [ha,ht,(hw (site j T)).2,(hw (site (start T j s) 0)).1]
  have hh := Profile.le_rowMax (Finset.mem_Icc.mpr (abs_le.mp (fits_block hf hi))) (H 0 s)
  unfold envelope
  rw [Profile.pinned_layer_zero]
  exact hl.trans ((sub_le_self _ hp).trans (add_le_add ((le_abs_self _).trans hh) h))

end LPP.Truncated
