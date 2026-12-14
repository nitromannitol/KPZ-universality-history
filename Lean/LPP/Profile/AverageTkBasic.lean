module

public import LPP.Profile.TranslationZero
public import LPP.Profile.MomentVariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Double telescoping of the linear test, pp. 58–59

A spatial sum of L translates of the test at distance k equals a sum of
k translates of the test at distance L. The identity holds on any row.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Profile
open Stationary

def shiftTk (d : ℝ) (k r : ℤ) (h : Row) : ℝ :=
  Tk d k (fun i => h (i+r))

def averageTk (d : ℝ) (k : ℤ) (L : ℕ) (h : Row) : ℝ :=
  (∑ r ∈ Finset.range L, shiftTk d k r h) / L

theorem shiftTk_eq (d : ℝ) (k r : ℤ) (h : Row) :
    shiftTk d k r h = h r - h (k+r) + d * k := by simp [shiftTk,Tk]

theorem shiftTk_add_const (d : ℝ) (k r : ℤ) (h : Row) (c : ℝ) :
    shiftTk d k r (fun i => h i + c) = shiftTk d k r h :=
  Tk_add_const d k (fun i => h (i+r)) c

theorem averageTk_add_const (d : ℝ) (k : ℤ) (L : ℕ) (h : Row) (c : ℝ) :
    averageTk d k L (fun i => h i + c) = averageTk d k L h := by
  simp only [averageTk,shiftTk_add_const]

theorem averageTk_pin (d : ℝ) (k : ℤ) (L : ℕ) (h : Row) :
    averageTk d k L (pin h) = averageTk d k L h :=
  averageTk_add_const d k L h (-h 0)

theorem sum_shiftTk_comm (d : ℝ) (k L : ℕ) (h : Row) :
    (∑ r ∈ Finset.range L, shiftTk d k r h) =
      ∑ i ∈ Finset.range k, shiftTk d L i h := by
  let f (n : ℕ) := h n - d * n
  have he (a b : ℕ) : shiftTk d a b h = f b - f (a+b) := by
    simp only [shiftTk_eq,f,Nat.cast_add,Int.cast_natCast]
    ring
  have hk := Finset.sum_range_add f k L
  rw [Nat.add_comm k L] at hk
  simp only [he,Finset.sum_sub_distrib]
  linarith only [hk,Finset.sum_range_add f L k]

theorem averageTk_exchange (d : ℝ) {k : ℤ} (hk : 0 ≤ k) (L : ℕ) (h : Row) :
    averageTk d k L h = (∑ i ∈ Finset.range k.toNat, shiftTk d L i h) / L := by
  lift k to ℕ using hk
  simpa only [averageTk,Int.toNat_natCast] using
    congrArg (fun y : ℝ => y / L) (sum_shiftTk_comm d k L h)

theorem averageTk_telescope (d : ℝ) {k : ℤ} (hk : 0 ≤ k) (L : ℕ) (h : Row) :
    averageTk d k L h =
      -(∑ i ∈ Finset.range k.toNat, (h ((i:ℤ)+L) - h i - d * L)) / L := by
  rw [averageTk_exchange d hk, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [shiftTk_eq,add_comm (L:ℤ),Int.cast_natCast]
  ring

theorem shiftTk_eq_Z_sub (d : ℝ) (k r : ℤ) (σ : State) :
    shiftTk d k r (H 0 σ) = Z d r σ - Z d (k+r) σ := by
  simp only [shiftTk_eq,Z,pinned_layer_zero,Int.cast_add]
  ring

theorem measurable_shiftTk (d : ℝ) (k r : ℤ) :
    Measurable (fun σ => shiftTk d k r (H 0 σ)) := by
  simp only [shiftTk_eq_Z_sub]
  fun_prop

theorem measurable_averageTk (d : ℝ) (k : ℤ) (L : ℕ) :
    Measurable (fun σ => averageTk d k L (H 0 σ)) := by
  simp only [averageTk,shiftTk_eq_Z_sub]
  fun_prop

end LPP.Profile
