module

public import LPP.GaussianProjection.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Convexity and slope bound for the random maximum, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianProjection

open RecoveryBox (Index)
open GaussianMax (normal peak)
open BrownianGrid (Edge W)

variable {a : ℕ}

variable {r D n p : ℝ}

def s (a : ℕ) (r D n : ℝ) : ℝ := r*Real.sqrt D*n / Real.sqrt (2*a)

def value (u : Index a → ℝ) (r D n p : ℝ) (y : Index a → ℝ) : ℝ :=
  peak (fun i => u i + p*i.val/n) (fun i => r*Real.sqrt D * y i)

theorem le_value (u : Index a → ℝ) (r D n p : ℝ) (y : Index a → ℝ) (i : Index a) :
    r*Real.sqrt D*y i + (u i + p*i.val/n) ≤ value u r D n p y :=
  Finset.le_sup' (fun j : Index a => r*Real.sqrt D*y j + (u j + p*j.val/n)) (Finset.mem_univ i)

theorem attains (u : Index a → ℝ) (r D n p : ℝ) (y : Index a → ℝ) :
    ∃ i : Index a, value u r D n p y = r*Real.sqrt D*y i + (u i + p*i.val/n) := by
  obtain ⟨i,_,hi⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty
    (fun i : Index a => r*Real.sqrt D*y i + (u i + p*i.val/n))
  exact ⟨i,hi⟩

theorem convex_value (u : Index a → ℝ) (r D n : ℝ) (y : Index a → ℝ) :
    ConvexOn ℝ univ (fun p => value u r D n p y) := by
  refine ⟨convex_univ,?_⟩
  intro p _ q _ c d hc hd he
  obtain ⟨i,hi⟩ := attains u r D n (c*p+d*q) y
  simp only [smul_eq_mul]
  rw [hi]
  refine le_trans ?_ (add_le_add (mul_le_mul_of_nonneg_left (le_value u r D n p y i) hc)
    (mul_le_mul_of_nonneg_left (le_value u r D n q y i) hd))
  simp only [div_eq_mul_inv]
  apply le_of_eq
  linear_combination -(r*Real.sqrt D*y i + u i)*he

theorem abs_value_sub (u : Index a → ℝ) (r D : ℝ) (hn : 0 < n) (p q : ℝ) (y : Index a → ℝ) :
    |value u r D n p y - value u r D n q y| ≤ (a:ℝ)/n * |p-q| := by
  have hh (b c : ℝ) : value u r D n b y - value u r D n c y ≤ (a:ℝ)/n * |b-c| := by
    obtain ⟨i,hi⟩ := attains u r D n b y
    have hi' : |(i.val:ℝ)| ≤ a := by exact_mod_cast abs_le.mpr (Finset.mem_Icc.mp i.property)
    calc
      _ ≤ (i.val:ℝ)/n * (b-c) := by
        rw [hi]
        simp only [div_eq_mul_inv]
        have h := le_value u r D n c y i
        simp only [div_eq_mul_inv] at h
        linarith only [h]
      _ ≤ _ := (le_abs_self _).trans (by
        rw [abs_mul,abs_div,abs_of_pos hn]
        exact mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right hi' hn.le) (abs_nonneg _))
  exact abs_sub_le_iff.mpr ⟨hh p q,(hh q p).trans_eq (by rw [abs_sub_comm])⟩

theorem value_projection (ha : 0 < a) (hn : 0 < n) (u : Index a → ℝ)
    (r D p : ℝ) (x : Edge a → ℝ) :
    value u r D n p (fun i => W a i.val x) =
      value u r D n (p + s a r D n * G a x) (residual a x) := by
  unfold value peak
  refine Finset.sup'_congr _ rfl fun i _ => ?_
  simp only [residual,s]
  field_simp
  ring

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {u : Ω → Index a → ℝ}

private theorem value_eq (u : Index a → ℝ) (r D n p : ℝ) (y : Index a → ℝ) :
    value u r D n p y =
      peak 0 (fun i => r*Real.sqrt D*y i + (u i + p*i.val/n)) := by
  simp [value,peak]

@[fun_prop] theorem measurable_value {y : Ω → Index a → ℝ} {q : Ω → ℝ}
    (hu : Measurable u) (r D n : ℝ) (hp : Measurable q) (hy : Measurable y) :
    Measurable (fun ω => value (u ω) r D n (q ω) (y ω)) := by
  simp_rw [value_eq]
  exact (GaussianMax.measurable_peak 0).comp (Measurable.of_eval fun _ => by fun_prop)

theorem integrable_value {y : Ω → Index a → ℝ} {q : Ω → ℝ}
    (hu : Measurable u) (r D n : ℝ) (hp : Measurable q) (hy : Measurable y)
    (hu' : ∀ i, Integrable (fun ω => u ω i) P) (hp' : Integrable q P)
    (hy' : ∀ i, Integrable (fun ω => y ω i) P) :
    Integrable (fun ω => value (u ω) r D n (q ω) (y ω)) P := by
  simp_rw [value_eq]
  refine GaussianMax.integrable_peak 0 (Measurable.of_eval fun _ => by fun_prop) fun i => ?_
  exact ((hy' i).const_mul _).add ((hu' i).add ((hp'.mul_const _).div_const _))

end LPP.GaussianProjection
