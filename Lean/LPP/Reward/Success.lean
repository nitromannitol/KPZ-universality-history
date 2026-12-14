module

public import LPP.Reward.Bounds
public import LPP.RewardTrial.Slices
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The simultaneous reward conditions, (8.5)–(8.7) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes RewardTrial

def success (s t : ℤ) (d q A v c W y y' r β γ R F₀ Y κ : ℝ) : Set ArrayEnv :=
  {ω | Safe s t d q A v c W r β γ R {y,y'} ω ∧
    (∀ z ∈ ({y,y'} : Finset ℝ), freeMax s t d q A v z W r ω ∈ Icc F₀ Y) ∧
    |freeMax s t d q A v y W r ω - freeMax s t d q A v y' W r ω| ≤ κ}

def pieceTest (s H : ℤ) (d q A v c W E B ε : ℝ) (n : ℕ) (i : Fin n) : Set ArrayEnv :=
  limited (cutTime s H i.val) (cutTime s H (i.val+1)) d q A v c W E B ε univ

theorem reads_pieceTest (s H : ℤ) (d q A v c W E B ε : ℝ) (n : ℕ) (i : Fin n) :
    Reads (layers (cutTime s H i.val) (cutTime s H (i.val+1)))
      (pieceTest s H d q A v c W E B ε n i) := by
  rw [pieceTest,cutTime_succ]
  exact reads_slice ..

theorem pieceTest_fail {μ : Measure ℝ} [IsProbabilityMeasure μ] {H : ℤ}
    {d q A v c W E B ε δ : ℝ}
    (hf : ∀ s : ℤ, (iid μ).real {ω | ¬ SliceBound ω s H v c W d q A E B ε} ≤ δ)
    (s : ℤ) (n : ℕ) (i : Fin n) :
    (iid μ).real (pieceTest s H d q A v c W E B ε n i)ᶜ ≤ δ := by
  rw [pieceTest,cutTime_succ]
  refine le_trans (measureReal_mono ?_) (hf (cutTime s H i.val))
  exact fun _ hω h => hω (fun _ _ π ha hb _ => h π ha hb)

theorem accepted_slices {s H : ℤ} {d q A v c W E B ε : ℝ} {n : ℕ}
    {ω : ArrayEnv} (h : ∀ i, ω ∈ pieceTest s H d q A v c W E B ε n i) :
    ∀ i < n, SliceBound ω (cutTime s H i) H v c W d q A E B ε := by
  intro i hi
  have he := h ⟨i,hi⟩
  rw [pieceTest,cutTime_succ] at he
  intro a b π ha hb
  exact slice_of_limited he π ha hb

end LPP.Reward
