module

public import LPP.StartLaw.Full
public import LPP.BlockMaximum.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The restricted stationary maximum and the offsets in §12.1 -/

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

def Br (μ : Measure ℝ) [IsProbabilityMeasure μ] (d r : ℝ) (T : ℤ) (p : ℝ) : ℝ :=
  r*T*(intercept (simplex μ) (d+r*p) - intercept (simplex μ) d + r*p*velocity μ d)

abbrev Fits (T j : ℤ) (a : ℕ) := ∀ i : Index a, Feasible T j i

def zeroIndex (a : ℕ) : Index a := ⟨0,Finset.mem_Icc.mpr (by constructor <;> omega)⟩

theorem fits_zero (hf : Fits T j a) : Feasible T j 0 := hf (zeroIndex a)

theorem fits_block (hf : Fits T j a) {i : ℤ} (hi : Feasible T j i) : |i| ≤ T := by
  obtain ⟨hl,hu⟩ := feasible_iff.mp (fits_zero hf)
  obtain ⟨hb,hc⟩ := feasible_iff.mp hi
  rw [abs_le]
  constructor <;> omega

def offset (μ : Measure ℝ) [IsProbabilityMeasure μ] (d e : ℝ) {T j : ℤ} {a : ℕ}
    (hf : Fits T j a) (ω : ArrayEnv) (i : Index a) : ℝ :=
  K ω d (intercept (simplex μ) d) (hf i) + (e-d)*i.val

@[fun_prop] theorem measurable_offset (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (d e : ℝ) (hf : Fits T j a) :
    Measurable (offset μ d e hf) :=
  Measurable.of_eval fun i => (measurable_K _ _ (hf i)).add_const _

def restricted (μ : Measure ℝ) [IsProbabilityMeasure μ] (d e : ℝ) {T j : ℤ} {a : ℕ}
    (hf : Fits T j a) (z : Row × ArrayEnv) : ℝ :=
  peak (offset μ d e hf z.2) (fun i => z.1 i-e*i.val)

@[fun_prop] theorem measurable_restricted (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (d e : ℝ) (hf : Fits T j a) : Measurable (restricted μ d e hf) := by
  convert Finset.measurable_sup' (Finset.univ_nonempty (α:=Index a))
    (f:=fun i (z : Row × ArrayEnv) => z.1 i-e*i.val+offset μ d e hf z.2 i)
    (fun i _ => by fun_prop) using 1
  ext z
  simp only [restricted,peak,Finset.sup'_apply]

theorem restricted_congr (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (d e : ℝ) (hf : Fits T j a) (h : Row) (ω η : ArrayEnv) (he : ∀ x, 0 < layer x → ω x = η x) :
    restricted μ d e hf (h,ω) = restricted μ d e hf (h,η) := by
  have h₀ : offset μ d e hf ω = offset μ d e hf η := by
    funext i
    rw [offset,offset,K,K,arrival_congr (hf i) he]
  exact congrArg (fun u => peak u (fun i : Index a => h i-e*i.val)) h₀

theorem station_eq (μ : Measure ℝ) [IsProbabilityMeasure μ] (d e : ℝ)
    (hf : Fits T j a) (s : State) (i : Index a) :
    Profile.Z e i s + offset μ d e hf (array s) i =
      H 0 s i + arrival (array s) (hf i) - d*j - (T:ℝ)*intercept (simplex μ) d := by
  rw [offset,Profile.Z,Profile.pinned_layer_zero,K,layer_site,layer_site]
  simp only [Int.cast_zero,site]
  ring

def loss (μ : Measure ℝ) [IsProbabilityMeasure μ] (d e : ℝ) {T j : ℤ} {a : ℕ}
    (hf : Fits T j a) (s : State) : ℝ :=
  H T s j - d*j - (T:ℝ)*intercept (simplex μ) d - restricted μ d e hf (actual s)

@[fun_prop] theorem measurable_loss (μ : Measure ℝ) [IsProbabilityMeasure μ] (d e : ℝ)
    (hf : Fits T j a) : Measurable (loss μ d e hf) := by
  unfold loss
  fun_prop

end LPP.Truncated
