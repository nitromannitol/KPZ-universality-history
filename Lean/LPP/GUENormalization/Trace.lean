module

public import LPP.GUENormalization.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
public import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Trace and Gaussian factorization in the free coordinates -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Topology ENNReal

namespace LPP.GUENormalization

variable {n : ℕ}

def mult (p : Fin n × Fin n) : ℝ := if p.1 = p.2 then 1 else 2

theorem entry (x : Coords n) (i j : Fin n) :
    matrix n x i j * matrix n x j i =
      ((x (i,j)^2 + (if i=j then 0 else x (j,i)^2) : ℝ) : ℂ) := by
  rcases lt_trichotomy i j with h|rfl|h
  · apply Complex.ext <;> simp [matrix,h.ne,h.ne',h,h.not_gt,sq]
    ring
  · simp [matrix,sq]
  · apply Complex.ext <;> simp [matrix,h.ne,h.ne',h,h.not_gt,sq] <;> ring

theorem trace_sq (x : Coords n) :
    (matrix n x ^ 2).trace = ((∑ p, mult p * x p^2 : ℝ) : ℂ) := by
  have he : ∑ i, ∑ j, (x (i,j)^2 + (if i=j then 0 else x (j,i)^2)) =
      ∑ p, mult p * x p^2 := by
    simp only [Finset.sum_add_distrib]
    rw [Finset.sum_comm (f:=fun i j => if i=j then 0 else x (j,i)^2),
      ← Finset.sum_add_distrib,Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases h : i = j
    · simp [h,mult]
    simp [h,Ne.symm h,mult,two_mul]
  simp only [sq (matrix n x),Matrix.trace,Matrix.diag_apply,Matrix.mul_apply,entry,
    ← Complex.ofReal_sum]
  exact congrArg Complex.ofReal he

def rate (n : ℕ) (p : Fin n × Fin n) : ℝ := n * mult p / 2

theorem rate_pos [NeZero n] (p : Fin n × Fin n) : 0 < rate n p := by
  have hn : (0:ℝ) < n := by exact_mod_cast NeZero.pos n
  unfold rate mult
  split <;> positivity

def density (n : ℕ) (x : Coords n) :=
  Real.exp (-(n:ℝ) * (matrix n x ^ 2).trace.re / 2)

theorem density_factor (n : ℕ) (x : Coords n) :
    density n x = ∏ p, Real.exp (-rate n p * x p^2) := by
  rw [density,trace_sq,Complex.ofReal_re,← Real.exp_sum,Finset.mul_sum,Finset.sum_div]
  congr 1
  refine Finset.sum_congr rfl fun p _ => ?_
  unfold rate
  ring

@[fun_prop] theorem continuous_density (n : ℕ) : Continuous (density n) := by
  have he : density n = fun x => ∏ p, Real.exp (-rate n p * x p^2) := funext (density_factor n)
  rw [he]
  fun_prop

def partition (n : ℕ) := ∏ p, Real.sqrt (Real.pi / rate n p)

theorem partition_pos (n : ℕ) [NeZero n] : 0 < partition n := by
  refine Finset.prod_pos fun p _ => ?_
  exact Real.sqrt_pos.mpr (div_pos Real.pi_pos (rate_pos p))

theorem integral_density (n : ℕ) :
    (∫ x, density n x ∂volume) = partition n := by
  simp_rw [density_factor]
  rw [integral_fintype_prod_volume_eq_prod (E:=fun _ : Fin n × Fin n => ℝ)
    (fun p x => Real.exp (-rate n p * x^2))]
  simp_rw [integral_gaussian]
  rfl

theorem integrable_density (n : ℕ) [NeZero n] : Integrable (density n) volume := by
  by_contra h
  exact (partition_pos n).ne' ((integral_density n).symm.trans (integral_undef h))

end LPP.GUENormalization

