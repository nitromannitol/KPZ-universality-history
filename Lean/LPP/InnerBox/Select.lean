module

public import LPP.Walk.Ordinary
public import LPP.ReportMarks.Congr
public import LPP.BoundaryData.Basic
import Mathlib.Tactic.Linarith

/-! # The leftmost maximizing ordinary trace even in the presence of ties -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox
open Profile ReportMarks BoundaryData
open Walk (Trace Valid vertex)

def chosen (t₀ i : ℤ) (z : Data) : Trace := fun t => station t₀ t i z

def prefer (h : Row) (j : ℤ) : ℤ := if h j ≤ h (j-1) then j-1 else j

variable {z : Data} {s t t₀ i : ℤ} {π : Trace}

@[simp] theorem chosen_zero (t₀ i : ℤ) (z : Data) : chosen t₀ i z 0 = i := by
  simp [chosen,station]

theorem row_step (z : Data) (h : t₀ < t) :
    row t₀ t z = update (fun j => z.2 (site j t)) (row t₀ (t-1) z) := by
  exact BoundaryData.rows_succ _ z h

theorem chosen_step (h : t₀ < t) (ht : t ≤ 0) (i : ℤ) (z : Data) :
    chosen t₀ i z (t-1) = prefer (row t₀ (t-1) z) (chosen t₀ i z t) := by
  have hr : (fun n => rows (t-1) z (n+1)) = rows t z := by
    funext n i
    rw [rows,rows,show t-1+↑(n+1:ℕ)+1 = t+n+1 by omega]
  have hw : rows (t-1) z 0 = fun j => z.2 (site j t) := by funext j; simp [rows]
  rw [chosen,station,show (-(t-1)).toNat = (-t).toNat+1 by omega,
    ancestor_cons,hr,hw,← row_step z h]
  rfl

theorem chosen_valid (h : t₀ ≤ s) (ht : t ≤ 0) (i : ℤ) (z : Data) :
    Valid none s t (chosen t₀ i z) := by
  intro u hu
  rw [chosen_step (h.trans_lt hu.1) (hu.2.trans ht)]
  unfold prefer Walk.Allowed
  rw [Walk.parent]
  split <;> simp


theorem prefer_value (h : Row) (j : ℤ) : h (prefer h j) = max (h (j-1)) (h j) := by
  rw [prefer]
  split
  · exact (max_eq_left ‹_›).symm
  · exact (max_eq_right (not_le.mp ‹_›).le).symm

theorem prefer_le {j a b : ℤ} (h : Row) (hab : a = b-1 ∨ a = b)
    (hmax : h a = max (h (b-1)) (h b)) (hj : j ≤ b) : prefer h j ≤ a := by
  unfold prefer
  split
  · omega
  · rename_i hn
    by_contra! hh
    obtain rfl : j = b := by omega
    rw [show a = j-1 by omega] at hmax
    exact hn ((le_max_right ..).trans_eq hmax.symm)

theorem chosen_tight (μ : Measure ℝ) (z : Data) (i : ℤ) {t₀ : ℤ}
    (hl : t₀ ≤ s) (ht : t ≤ 0) : Tight μ none z t₀ s t (chosen t₀ i z) := by
  refine ⟨chosen_valid hl ht i z,?_⟩
  intro u hu
  have hu' := hl.trans_lt hu.1
  change row t₀ u z _ = _ + row t₀ (u-1) z _
  rw [chosen_step hu' (hu.2.trans ht),prefer_value (row t₀ (u-1) z),row_step z hu']
  rfl


/-- Every optimal trace with the same terminal site is weakly to the
right. This replaces the need to exclude predecessor ties. -/
theorem chosen_le {μ : Measure ℝ} (h : Tight μ none z t₀ s t π) (hl : t₀ ≤ s)
    (hst : s ≤ t) (ht : t ≤ 0) (he : chosen t₀ i z t ≤ π t) : chosen t₀ i z s ≤ π s := by
  generalize hn : (t-s).toNat = n
  induction n generalizing t with
  | zero =>
    obtain rfl : t = s := by omega
    exact he
  | succ n ih =>
    have hp : s < t := by omega
    have hu := hl.trans_lt hp
    have hv : Tight μ none z t₀ s (t-1) π :=
      ⟨h.1.sub le_rfl (by omega),fun u hh => h.2 u ⟨hh.1,hh.2.trans (by omega)⟩⟩
    refine ih hv (by omega) (by omega) ?_ (by omega)
    rw [chosen_step hu ht]
    have hm := h.2 t ⟨hp,le_rfl⟩
    change row t₀ t z (π t) = z.2 (site (π t) t) + row t₀ (t-1) z (π (t-1)) at hm
    rw [row_step z hu,update,add_right_inj] at hm
    exact prefer_le _ (h.1 t ⟨hp,le_rfl⟩) hm.symm he

end LPP.InnerBox

