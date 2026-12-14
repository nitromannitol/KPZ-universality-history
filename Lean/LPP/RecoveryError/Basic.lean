module

public import LPP.SeparationLaw.Regular
public import LPP.ReportAges.Truncation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Recovering a window after the modified update, p. 134 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.RecoveryError
open Stationary Profile SeparationLaw ReportGrid ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v K V L Q : ℝ}
    {P k n : ℕ} {g : Grid}

/-- Edges immediately before the modified update, for all the sites in the window. -/
def cone (n t : ℕ) : Finset ℤ :=
  Finset.Icc (-(2*(n:ℤ))-(t:ℤ)-1) (2*(n:ℤ))

theorem zero_mem_cone (n t : ℕ) : 0 ∈ cone n t :=
  Finset.mem_Icc.mpr (by omega)

theorem cone_nonempty (n t : ℕ) : (cone n t).Nonempty := ⟨0,zero_mem_cone n t⟩

def jump (t : ℕ) (i : ℤ) (σ : State) : ℝ :=
  |H (-(t:ℤ)-1) σ (i+1) - H (-(t:ℤ)-1) σ i|

/-- The maximum required edge increment with one extra unit for the changed rank. -/
def Ustar (n : ℕ) (s : Sample) : ℝ :=
  1 + (cone n s.1.1).sup' (cone_nonempty n s.1.1) (fun i => jump s.1.1 i s.2)

@[fun_prop] theorem measurable_Ustar (n : ℕ) : Measurable (Ustar n) := by
  refine measurable_from_prod_countable_right fun o => ?_
  have hm (i : ℤ) : Measurable (jump o.1 i) := by
    unfold jump
    fun_prop
  have h := Finset.measurable_sup' (cone_nonempty n o.1)
    (f:=jump o.1) (fun i _ => hm i)
  convert (measurable_const (a:=(1:ℝ))).add h using 1
  ext σ
  simp only [Ustar,Finset.sup'_apply,Pi.add_apply]

theorem Ustar_nonneg (n : ℕ) (s : Sample) : 0 ≤ Ustar n s := by
  exact add_nonneg zero_le_one ((abs_nonneg _).trans
    (Finset.le_sup' (fun i => jump s.1.1 i s.2) (zero_mem_cone n s.1.1)))

theorem Ustar_le_iff (n : ℕ) (s : Sample) (B : ℝ) :
    Ustar n s ≤ 1+B ↔ ∀ i ∈ Finset.Icc (-(2*(n:ℤ))) (2*(n:ℤ)), RowControl s.1.1 i B s.2 := by
  rw [Ustar,add_le_add_iff_left,Finset.sup'_le_iff]
  constructor
  · intro h i hi j hj
    rw [Finset.mem_Icc] at hi
    rw [mem_Icc] at hj
    exact h j (Finset.mem_Icc.mpr (by omega))
  intro h j hj
  rw [cone,Finset.mem_Icc] at hj
  exact h (max j (-(2*(n:ℤ)))) (Finset.mem_Icc.mpr (by omega)) j (by rw [mem_Icc]; omega)

theorem single_error (s : Sample) (hs : Regular μ s.2)
    {i : ℤ} (hi : |i| ≤ 2*(n:ℤ)) :
    |observed μ s i - (H 0 s.2 i - H (-(s.1.1:ℤ)-1) s.2 0)| ≤ Ustar n s := by
  have hh := (Ustar_le_iff n s (Ustar n s-1)).mp (by linarith) i
    (Finset.mem_Icc.mpr (abs_le.mp hi))
  have h := abs_Qs_sub_le_of_cone (later s.1.1 s.2) s.1.1 i
    (replacement_error μ hs.unit (o := s.1) hh)
  rw [initial_output hs.rule,add_sub_cancel] at h
  exact h

theorem pair_error (s : Sample) (hs : Regular μ s.2)
    {i j : ℤ} (hi : |i| ≤ 2*(n:ℤ)) (hj : |j| ≤ 2*(n:ℤ)) :
    |(observed μ s i - observed μ s j) - (H 0 s.2 i - H 0 s.2 j)| ≤ 2*Ustar n s := by
  have h₁ := abs_le.mp (single_error s hs hi)
  have h₂ := abs_le.mp (single_error s hs hj)
  rw [abs_le]
  constructor <;> linarith only [h₁.1,h₁.2,h₂.1,h₂.2]

theorem ae_pair_error (hμ : ConditionB μ) (r : Realization μ v)
    (g : Grid) (P k n : ℕ) (K : ℝ) :
    ∀ᵐ s ∂truncated μ r.ν g P k K, ∀ i j : ℤ, |i| ≤ 2*(n:ℤ) → |j| ≤ 2*(n:ℤ) →
      |(observed μ s i - observed μ s j) - (H 0 s.2 i - H 0 s.2 j)| ≤ 2*Ustar n s := by
  apply ae_restrict_of_ae
  filter_upwards [displaced_regular hμ r.law r.interior r.limit k] with s hs
  exact fun _ _ => pair_error s hs.1

end LPP.RecoveryError
