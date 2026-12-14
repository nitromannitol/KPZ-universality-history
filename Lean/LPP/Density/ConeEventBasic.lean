module

public import LPP.Profile.Marked

/-!
# Reading ancestors from local height comparisons, pp. 60–62

At depth n the current layer is -s+n. Both possible predecessors lie
inside the next wider interval. Equal heights select the left predecessor,
as in the stationary profile update.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Density
open Profile

/-- Station of the ancestor on layer -s, starting at station q on layer
-s+n and using the stored heights for the intervening comparisons. -/
def trace (s : ℕ) (row : ℤ → Row) : ℕ → ℤ → ℤ
  | 0, q => q
  | n+1, q =>
    if row (-(s:ℤ)+n) q ≤ row (-(s:ℤ)+n) (q-1)
    then trace s row n (q-1)
    else trace s row n q

@[simp] theorem trace_zero (s : ℕ) (row : ℤ → Row) (q : ℤ) : trace s row 0 q = q := rfl

theorem trace_succ (s : ℕ) (row : ℤ → Row) (n : ℕ) (q : ℤ) :
    trace s row (n+1) q =
      if row (-(s:ℤ)+n) q ≤ row (-(s:ℤ)+n) (q-1)
      then trace s row n (q-1)
      else trace s row n q := rfl

@[fun_prop] theorem measurable_trace_comp {Ω : Type*} [MeasurableSpace Ω]
    {Y : Ω → ℤ → Row} (hy : Measurable Y) (s n : ℕ) (q : ℤ) :
    Measurable fun ω => trace s (Y ω) n q := by
  induction n generalizing q with
  | zero => exact measurable_const
  | succ n ih =>
    have hm (i : ℤ) := (measurable_pi_apply i).comp
      ((measurable_pi_apply (-(s:ℤ)+n)).comp hy)
    exact Measurable.ite (measurableSet_le (hm q) (hm (q-1))) (ih (q-1)) (ih q)

theorem measurable_trace (s n : ℕ) (q : ℤ) :
    Measurable fun row : ℤ → Row => trace s row n q :=
  measurable_trace_comp measurable_id s n q

variable {row row' : ℤ → Row} {s n : ℕ} {H q : ℤ}

/-- Only the order of adjacent heights on layers -s through -1 matters.
The equivalence includes ties. -/
theorem trace_congr_of_order
    (ho : ∀ m < s, ∀ i : ℤ, |i| ≤ H - (-(s:ℤ)+m) → |i-1| ≤ H - (-(s:ℤ)+m) →
      (row (-(s:ℤ)+m) i ≤ row (-(s:ℤ)+m) (i-1) ↔
        row' (-(s:ℤ)+m) i ≤ row' (-(s:ℤ)+m) (i-1)))
    (hn : n ≤ s) (hq : |q| ≤ H - (-(s:ℤ)+n)) :
    trace s row n q = trace s row' n q := by
  induction n generalizing q with
  | zero => rfl
  | succ n ih =>
    have h₀ : |q| ≤ H - (-(s:ℤ)+n) := by omega
    have h₁ : |q-1| ≤ H - (-(s:ℤ)+n) := by rw [abs_le] at hq ⊢; omega
    simp only [trace_succ,ho n hn q h₀ h₁,ih (by omega) h₁,ih (by omega) h₀]

theorem trace_eq_ancestor_of_le {w : ℕ → Row} {h : Row} {c : ℝ}
    (hy : ∀ m ≤ s, ∀ i : ℤ, |i| ≤ H - (-(s:ℤ)+m) →
      row (-(s:ℤ)+m) i = Qs w m h i + c)
    (hn : n ≤ s) (hq : |q| ≤ H - (-(s:ℤ)+n)) :
    trace s row n q = ancestor w n h q := by
  induction n generalizing q with
  | zero => rfl
  | succ n ih =>
    have h₀ : |q| ≤ H - (-(s:ℤ)+n) := by omega
    have h₁ : |q-1| ≤ H - (-(s:ℤ)+n) := by rw [abs_le] at hq ⊢; omega
    simp only [trace_succ,ancestor_succ,hy n (by omega) q h₀,hy n (by omega) (q-1) h₁,
      add_le_add_iff_right,ih (by omega) h₁,ih (by omega) h₀]

theorem trace_eq_ancestor {w : ℕ → Row} {h : Row} {c : ℝ}
    (hy : ∀ m ≤ s, ∀ i : ℤ, |i| ≤ H - (-(s:ℤ)+m) →
      row (-(s:ℤ)+m) i = Qs w m h i + c)
    (hq : |q| ≤ H) : trace s row s q = ancestor w s h q :=
  trace_eq_ancestor_of_le hy le_rfl (by simpa using hq)

end LPP.Density
