module

public import LPP.Evolution.Uniform
public import LPP.Landscape.Finite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Compact penalty bounds for approximation by continuous profiles, pp. 169–170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Wedge
open Landscape Evolution

variable {ν reference : ProbabilityMeasure Landscape.Field} {t : ℚ} {M : Landscape.Field}


/-- A continuous error is dominated by a large multiple of a
nonnegative penalty if it is strictly negative on the zero set. -/
theorem penalty {X : Type*} [TopologicalSpace X] {K : Set X} (hK : IsCompact K)
    {F d : X → ℝ} (hF : Continuous F) (hd : Continuous d) (hp : ∀ x, 0 ≤ d x)
    (h₀ : ∀ x ∈ K, d x = 0 → F x < 0) :
    ∀ᶠ n : ℕ in atTop, ∀ x ∈ K, F x < (n:ℝ) * d x := by
  let U (n : ℕ) := {x | F x < (n:ℝ) * d x}
  have hm : Monotone U := by
    intro m n h x hx
    exact lt_of_lt_of_le hx (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h) (hp x))
  have hc : K ⊆ ⋃ n, U n := by
    intro x hx
    refine mem_iUnion.mpr ?_
    rcases (hp x).eq_or_lt with h|h
    · exact ⟨0,by simpa [U] using h₀ x hx h.symm⟩
    obtain ⟨n,hn⟩ := exists_nat_gt (F x / d x)
    exact ⟨n,(div_lt_iff₀ h).mp hn⟩
  obtain ⟨n,hn⟩ := hK.elim_directed_cover U
    (fun _ => isOpen_lt hF (continuous_const.mul hd)) hc hm.directed_le
  exact (eventually_ge_atTop n).mono fun m hm' x hx => hm hm' (hn hx)

def peak (f : NW) (n : ℕ) (x : ℝ) : ℝ :=
  f.support.attach.sup' f.nonempty.attach
    (fun i => (f.height i : ℝ) - n*|x-(i : ℚ)|)

def approx (f : NW) (n : ℕ) : Curve :=
  ⟨fun x => max (-(n:ℝ)) (peak f n x),
    continuous_const.max (Continuous.finset_sup'_apply f.nonempty.attach
      (f := fun i : f.support => fun x : ℝ => (f.height i : ℝ) - n*|x-(i : ℚ)|)
      (fun _ _ => by fun_prop))⟩

theorem approx_site (f : NW) (n : ℕ) (i : f.support) :
    (f.height i : ℝ) ≤ approx f n (i : ℚ) := by
  refine le_trans ?_ (le_max_right _ (peak f n (i : ℚ)))
  have hl := Finset.le_sup' (fun j : f.support =>
    (f.height j : ℝ) - n*|((i : ℚ):ℝ)-(j : ℚ)|) (Finset.mem_attach _ i)
  rw [sub_self,abs_zero,mul_zero,sub_zero] at hl
  exact hl

theorem approx_attained (f : NW) (n : ℕ) (x : ℝ) :
    approx f n x = -(n:ℝ) ∨
      ∃ i : f.support, approx f n x = (f.height i : ℝ) - n*|x-(i : ℚ)| := by
  obtain ⟨i,_,hi⟩ := Finset.exists_mem_eq_sup' f.nonempty.attach
    (fun j : f.support => (f.height j : ℝ) - n*|x-(j : ℚ)|)
  rcases le_total (peak f n x) (-(n:ℝ)) with h|h
  · exact Or.inl (max_eq_left h)
  exact Or.inr ⟨i,(max_eq_right h).trans hi⟩

theorem approx_bound (f : NW) : ∃ C : ℝ, 0 ≤ C ∧ ∀ n x, approx f n x ≤ C := by
  let a (i : f.support) := |(f.height i : ℝ)|
  let C := f.support.attach.sup' f.nonempty.attach a
  have hc (i : f.support) : a i ≤ C := Finset.le_sup' a (Finset.mem_attach _ i)
  obtain ⟨i⟩ := f.nonempty.to_subtype
  have hC : 0 ≤ C := (abs_nonneg _).trans (hc i)
  refine ⟨C,hC,fun n x => ?_⟩
  rcases approx_attained f n x with he|⟨j,he⟩
  · rw [he]; exact (neg_nonpos.mpr (Nat.cast_nonneg n)).trans hC
  rw [he]
  exact (sub_le_self _ (by positivity)).trans ((le_abs_self _).trans (hc j))

theorem approx_sublinear (f : NW) (n : ℕ) : Sublinear (approx f n) := by
  obtain ⟨C,hC,h⟩ := approx_bound f
  intro ε hε
  refine ⟨C+n,by positivity,fun x => abs_le.mpr ?_⟩
  have hl : -(n:ℝ) ≤ approx f n x := le_max_left _ _
  constructor <;> linarith only [h n x,hl,hC,Nat.cast_nonneg (α:=ℝ) n,
    mul_nonneg hε.le (abs_nonneg x)]

end LPP.Wedge
