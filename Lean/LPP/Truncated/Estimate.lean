module

public import LPP.Truncated.Loss
public import LPP.Profile.OscillationSquare
public import LPP.Growth.BoostMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Cauchy–Schwarz for the discarded starting points -/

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

theorem envelope_norm (law : Realization μ v) (hC : law.C ≤ C)
    (hd : |deriv (simplex μ) v| ≤ R) (hT : 0 < T) :
    eLpNorm (envelope T) 2 (law.ν : Measure State) ≤
      ENNReal.ofReal ((2*C+R+2)*T) := by
  have ht : 1 ≤ (T:ℝ) := by exact_mod_cast (show 1 ≤ T by omega)
  have ht' := zero_lt_one.trans_le ht
  have hc := law.constant_pos.trans_le hC
  have hr := (abs_nonneg _).trans hd
  have hu := Profile.eLpNorm_rowMax law.maximal 0 (S:=Finset.Icc (-T) T) (k:=T.toNat)
    (fun i hi => by rw [Int.toNat_of_nonneg hT.le]; exact abs_le.mpr (Finset.mem_Icc.mp hi))
    (show (1:ℝ) ≤ 2 by norm_num)
  rw [ENNReal.ofReal_ofNat,law.slope_eq,
    show (T.toNat:ℝ) = T by exact_mod_cast Int.toNat_of_nonneg hT.le] at hu
  have hrm : eLpNorm (fun _ : State => 2*(T:ℝ)) 2 (law.ν : Measure State) =
      ENNReal.ofReal (2*(T:ℝ)) := by
    rw [eLpNorm_const _ (by norm_num : (2:ℝ≥0∞) ≠ 0)
      (IsProbabilityMeasure.ne_zero (law.ν : Measure State)), Real.eNorm_eq_ofReal_abs,
      abs_of_pos (by positivity),measure_univ, ENNReal.one_rpow, mul_one]
  refine (eLpNorm_add_le (f := Profile.rowMax (Finset.Icc (-T) T) ∘ pinned 0)
    (g := fun _ => 2*(T:ℝ)) (by norm_num : (1:ℝ≥0∞) ≤ 2)).trans ?_
  have hp := law.constant_pos
  refine (add_le_add hu hrm.le).trans ?_
  rw [← ENNReal.ofReal_add (by positivity) (by positivity),
    ← ENNReal.ofReal_add (by positivity) (by positivity)]
  refine ENNReal.ofReal_le_ofReal ?_
  have hs := mul_le_mul (mul_le_mul_of_nonneg_right hC zero_le_two)
    (Real.sqrt_le_self_iff.mpr (.inr ht)) (Real.sqrt_nonneg _) (by positivity)
  linarith only [hs,mul_le_mul_of_nonneg_right hd ht'.le]

theorem loss_mean (hμ : ConditionB μ) (law : Realization μ v) (hC : law.C ≤ C)
    (hd : |deriv (simplex μ) v| ≤ R) (d e : ℝ) (hT : 0 < T) (hf : Fits T j a) :
    Integrable (loss μ d e hf) (law.ν : Measure State) ∧
    (∫ s, loss μ d e hf s ∂(law.ν : Measure State)) ∈
      Icc (0:ℝ) (Real.sqrt ((law.ν : Measure State).real {s | (a:ℤ) < |start T j s|}) *
        ((2*C+R+2)*T)) := by
  let E := {s | (a:ℤ) < |start T j s|}
  have he : MeasurableSet E := (show MeasurableSet {i : ℤ | (a:ℤ) < |i|} from
    Set.Countable.measurableSet (Set.to_countable _)).preimage (measurable_start T j)
  have hh := envelope_norm law hC hd hT
  have hm : MemLp (envelope T) 2 (law.ν : Measure State) := hh.trans_lt ENNReal.ofReal_lt_top
  have hi := (hm.integrable (by norm_num)).indicator he
  have hl : ∀ᵐ s ∂(law.ν : Measure State), 0 ≤ loss μ d e hf s :=
    law.law.localRule.mono fun _ hs => loss_nonneg hs μ d e hf
  have hu : ∀ᵐ s ∂(law.ν : Measure State), loss μ d e hf s ≤ E.indicator (envelope T) s := by
    filter_upwards [law.law.localRule,(array_preserving law.law).quasiMeasurePreserving.ae
      hμ.ae_weights] with s hs hw
    by_cases h : s ∈ E
    · rw [indicator_of_mem h]
      exact loss_bound hs hw μ d e hT hf
    rw [indicator_of_notMem h,loss_zero hs μ d e hT hf (le_of_not_gt h)]
  have hli : Integrable (loss μ d e hf) (law.ν : Measure State) := by
    refine hi.mono' (measurable_loss ..).aestronglyMeasurable ?_
    filter_upwards [hl,hu] with s hx hy
    rwa [Real.norm_eq_abs,abs_of_nonneg hx]
  have hc := law.constant_pos.trans_le hC
  have hr := (abs_nonneg _).trans hd
  have ht : 0 ≤ (2*C+R+2)*(T:ℝ) := by positivity
  have hs := Profile.sqrt_integral_sq_le_of_eLpNorm (measurable_envelope T) ht hh
  exact ⟨hli,integral_nonneg_of_ae hl,(integral_mono_ae hli hi hu).trans
    (Growth.fallback_integral he hm ht (Real.sqrt_le_iff.mp hs).2)⟩

end LPP.Truncated
