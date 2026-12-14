module

public import LPP.PieceTest.Ends
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # One-step errors and the two time ranges at a dyadic level -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

def stepCost (d b A W : ℝ) := (1+|d|+|b|)/A + 2/W

variable {μ : Measure ℝ} {ω : ArrayEnv} {d b A W v c D : ℝ}

theorem hold (hA : 0 < A) (hW : 0 < W) (hv : |v| ≤ 1)
    (hw : ∀ a, ω a ∈ Icc (0:ℝ) 1) (hc : stepCost d b A W ≤ D)
    (μ : Measure ℝ) (o : Option Site) (c : ℝ) (s i : ℤ) :
    Connect μ o ω (x v c W) d b A s (s+1) (fun _ => i) D :=
  Connect.stay μ o hv c hW hA hw
    ((le_add_of_nonneg_right (by positivity : 0 ≤ 2/W)).trans hc)
    ((le_add_of_nonneg_left (by positivity : 0 ≤ (1+|d|+|b|)/A)).trans hc) s i

theorem inverse_cost (hA : 0 < A) (hW : 0 < W) (d b : ℝ) : 1/A ≤ stepCost d b A W :=
  (div_le_div_of_nonneg_right (show (1:ℝ) ≤ 1+|d|+|b| by linarith [abs_nonneg d,abs_nonneg b])
    hA.le).trans (le_add_of_nonneg_right (by positivity))

def size (i j : ℕ) := decay 1 j * (2:ℝ)^i

theorem size_pos (i j : ℕ) : 0 < size i j := mul_pos (decay_pos ..) (by positivity)

theorem size_ratio {i j : ℕ} {U : ℤ} (h : (2:ℝ)^i ≤ U) :
    size i j / U ≤ decay 1 j := by
  have hh : 0 < (U:ℝ) := lt_of_lt_of_le (by positivity) h
  exact (div_le_iff₀ hh).mpr (mul_le_mul_of_nonneg_left h (decay_pos ..).le)

theorem size_four {i j : ℕ} (h : j+2 ≤ i) : 1 ≤ size i j/4 := by
  rw [size,decay,neg_mul,one_mul,Real.rpow_neg (by norm_num),Real.rpow_natCast,inv_mul_eq_div]
  have hp : (2:ℝ)^(j+2) ≤ 2^i := pow_le_pow_right₀ (by norm_num) h
  rw [pow_add] at hp
  rw [le_div_iff₀ (by norm_num),le_div_iff₀ (by positivity)]
  linarith

variable {θ η κ ξ τ K : ℝ} {i m j₀ : ℕ}

def base (K : ℝ) := max 1 (scaleLog K)

def load (K ξ : ℝ) (j₀ i m : ℕ) :=
  if i ≤ m+j₀+2 then base K * decay (-ξ) j₀ else base K * decay ξ (q j₀ i m)

theorem load_lower (K : ℝ) (he : 0 < ξ) (j₀ i m : ℕ) :
    decay ξ (q j₀ i m) ≤ load K ξ j₀ i m := by
  have hh : 1 ≤ base K := le_max_left ..
  rw [load]
  split
  · exact (decay_le_one he.le _).trans (one_le_mul_of_one_le_of_one_le hh (grow he _))
  exact le_mul_of_one_le_left (decay_pos ..).le hh

theorem load_bound (h : Rates θ η κ ξ τ) (hθ : 0 < θ) (hK : 1 ≤ K)
    {u : ℝ} (hu : u ∈ Icc (0:ℝ) 1) (ht : ¬i ≤ m+j₀+2 → u ≤ decay 1 (q j₀ i m)) :
    scaleLog K * (decay (-ξ) (q j₀ i m) * u^θ) ≤ load K ξ j₀ i m := by
  have hx := scaleLog_pos hK
  have hy : scaleLog K ≤ base K := le_max_right ..
  have hd := decay_pos (-ξ) (q j₀ i m)
  rw [load]
  split
  · next hi =>
      have he : q j₀ i m = j₀ := max_eq_left (by omega)
      rw [he] at hd ⊢
      exact mul_le_mul hy (mul_le_of_le_one_right hd.le (Real.rpow_le_one hu.1 hu.2 hθ.le))
        (mul_nonneg hd.le (Real.rpow_nonneg hu.1 _)) (hx.le.trans hy)
  next hi =>
    refine mul_le_mul hy ?_ (mul_nonneg hd.le (Real.rpow_nonneg hu.1 _)) (hx.le.trans hy)
    refine (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hu.1 (ht hi) hθ.le) hd.le).trans ?_
    rw [decay_pow,one_mul,decay_mul]
    exact decay_rev (by linarith only [h.movement,h.first,h.small.1]) _

theorem load_loss {b₀ Z C : ℝ} (hb : 0 < b₀) (hξ : 0 < ξ)
    (hZ : loss (2*b₀) (base K * decay (-ξ) j₀) (base K * decay (-ξ) j₀) ≤ Z)
    (hC : loss (2*b₀) (base K) (base K) ≤ C) (i m : ℕ) :
    loss (2*b₀) (load K ξ j₀ i m) (load K ξ j₀ i m) ≤ z ξ Z C j₀ i m := by
  simp only [load,z]
  split
  · exact hZ
  exact (loss_small (by positivity : 0 < 2*b₀)
    (show decay ξ (q j₀ i m) ∈ Icc (0:ℝ) 1 from ⟨(decay_pos ..).le,decay_le_one hξ.le _⟩)).trans
      (mul_le_mul_of_nonneg_right hC (decay_pos ..).le)

end LPP.PieceTest
