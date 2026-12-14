module

public import LPP.Profile.GreenChain
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The smooth maximum and its normalized weights, p. 136 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SmoothMax
open Profile (testPartial)

variable {ι : Type*} [Fintype ι] {s t : ℝ}

def mass (s : ℝ) (u y : ι → ℝ) : ℝ := ∑ i, Real.exp (s*(y i + u i))

def U (s : ℝ) (u y : ι → ℝ) : ℝ := Real.log (mass s u y)/s

def π (s : ℝ) (u : ι → ℝ) (a : ι) (y : ι → ℝ) : ℝ :=
  Real.exp (s*(y a + u a)) / mass s u y

def blend (t : ℝ) (z y : ι → ℝ) : ι → ℝ :=
  fun i => Real.sqrt t * y i + Real.sqrt (1-t) * z i

def F (s : ℝ) (u : ι → ℝ) (a : ι) (t : ℝ) (z y : ι → ℝ) : ℝ :=
  π s u a (blend t z y)

theorem exp_le_mass (s : ℝ) (u y : ι → ℝ) (i : ι) :
    Real.exp (s*(y i+u i)) ≤ mass s u y :=
  Finset.single_le_sum (f:=fun j => Real.exp (s*(y j + u j)))
    (fun _ _ => (Real.exp_pos _).le) (Finset.mem_univ i)

theorem mass_pos [Nonempty ι] (s : ℝ) (u y : ι → ℝ) : 0 < mass s u y :=
  (Real.exp_pos _).trans_le (exp_le_mass s u y (Classical.arbitrary ι))

theorem π_mem (s : ℝ) (u : ι → ℝ) (a : ι) (y : ι → ℝ) :
    π s u a y ∈ Icc (0:ℝ) 1 := by
  have : Nonempty ι := ⟨a⟩
  exact ⟨div_nonneg (Real.exp_pos _).le (mass_pos s u y).le,
    (div_le_one (mass_pos s u y)).mpr (exp_le_mass s u y a)⟩

theorem π_sum [Nonempty ι] (s : ℝ) (u y : ι → ℝ) : ∑ i, π s u i y = 1 := by
  unfold π
  rw [← Finset.sum_div]
  exact div_self (mass_pos s u y).ne'

theorem approximation [Nonempty ι] (hs : 0 < s) (u y : ι → ℝ) :
    U s u y - Finset.univ.sup' Finset.univ_nonempty (fun i => y i + u i) ∈
      Icc (0:ℝ) (Real.log (Fintype.card ι)/s) := by
  let m := Finset.univ.sup' Finset.univ_nonempty (fun i => y i + u i)
  have h₁ : Real.exp (s*m) ≤ mass s u y := by
    obtain ⟨a,_,ha⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty (fun i => y i + u i)
    unfold m
    rw [ha]
    exact exp_le_mass s u y _
  have h₂ : mass s u y ≤ (Fintype.card ι:ℝ)*Real.exp (s*m) := by
    refine (Finset.sum_le_sum (s:=Finset.univ) (g:=fun _ => Real.exp (s*m))
      (fun i hi => Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left
        (Finset.le_sup' (fun i => y i + u i) hi) hs.le))).trans_eq ?_
    rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  have h₃ := Real.log_le_log (Real.exp_pos _) h₁
  have h₄ := Real.log_le_log (mass_pos s u y) h₂
  rw [Real.log_exp] at h₃
  rw [Real.log_mul (by positivity) (Real.exp_pos _).ne',Real.log_exp] at h₄
  change 0 ≤ Real.log (mass s u y)/s - m ∧
    Real.log (mass s u y)/s - m ≤ Real.log (Fintype.card ι)/s
  constructor <;> field_simp <;> linarith only [h₃,h₄]

@[fun_prop] theorem contDiff_mass {n : WithTop ENat} (s : ℝ) (u : ι → ℝ) :
    ContDiff ℝ n (mass s u) := by
  unfold mass
  fun_prop

@[fun_prop] theorem contDiff_U [Nonempty ι] {n : WithTop ENat} (s : ℝ) (u : ι → ℝ) :
    ContDiff ℝ n (U s u) :=
  ((contDiff_mass s u).log (fun y => (mass_pos s u y).ne')).div_const s

@[fun_prop] theorem contDiff_π {n : WithTop ENat} (s : ℝ) (u : ι → ℝ) (a : ι) :
    ContDiff ℝ n (π s u a) := by
  have : Nonempty ι := ⟨a⟩
  have h : ContDiff ℝ n (fun y : ι → ℝ => Real.exp (s*(y a + u a))) := by fun_prop
  exact h.div (contDiff_mass s u) (fun y => (mass_pos s u y).ne')

@[fun_prop] theorem contDiff_blend {n : WithTop ENat} (t : ℝ) (z : ι → ℝ) :
    ContDiff ℝ n (blend t z) := by
  unfold blend
  fun_prop

@[fun_prop] theorem contDiff_F {n : WithTop ENat} (s : ℝ) (u : ι → ℝ) (a : ι)
    (t : ℝ) (z : ι → ℝ) : ContDiff ℝ n (F s u a t z) :=
  (contDiff_π s u a).comp (contDiff_blend t z)

end LPP.SmoothMax
