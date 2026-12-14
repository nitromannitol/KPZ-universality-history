module

public import LPP.BoundaryData.Contact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exterior scores after an arbitrary replacement, equation (10.3) -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

variable {g : Grid} {c : Cell} {w : ℤ} {z' : Data} {A : ℝ}

structure Replacement (g : Grid) (c : Cell) (z z' : Data) : Prop where
  input : z'.1 = z.1
  outside : ∀ a ∉ g.box c, z'.2 a = z.2 a

theorem Replacement.same (h : Replacement g c z z') (μ : Measure ℝ) (o : Option Site)
    (ha : a ∉ g.box c) : Walk.value μ o z'.2 a = Walk.value μ o z.2 a := by
  cases o <;> simp only [Walk.value,h.outside a ha]

theorem Replacement.energy_eq (h : Replacement g c z z') (μ : Measure ℝ) (o : Option Site)
    (d b A : ℝ) (hπ : ∀ u ∈ Ioc s t, vertex π u ∉ g.box c) :
    energy μ o z'.2 d b A s t π = energy μ o z.2 d b A s t π := by
  have he : Walk.arrival μ o z'.2 s t π = Walk.arrival μ o z.2 s t π :=
    Finset.sum_congr rfl fun i hi => h.same μ o (hπ i (Finset.mem_Ioc.mp hi))
  rw [energy,energy,he]

theorem Replacement.value_eq (h : Replacement g c z z') (μ : Measure ℝ) (o : Option Site)
    (d b A ZY : ℝ) (hπ : ∀ u ∈ Ioc s t, vertex π u ∉ g.box c) :
    value μ o z' s d b A ZY t π = value μ o z s d b A ZY t π := by
  rw [value,value,h.input,h.energy_eq μ o d b A hπ]

theorem miss_le (hd : Replacement g c z z') (ho : Begins o t₀)
    (hA : 0 < A) (hs : t₀ ≤ t) (hπ : Valid o t₀ t π)
    {d b ZY : ℝ} (ht : Z μ o z t₀ d b (vertex π t) - ZY ≤ A)
    (h : ¬ Visits g c π t₀ t) :
    value μ o z' t₀ d b A ZY t π ≤ 1 := by
  have he (u : ℤ) (hu : u ∈ Ioc t₀ t) : vertex π u ∉ g.box c :=
    fun hx => h ⟨u,⟨hu.1.le,hu.2⟩,g.box_closed c hx⟩
  rw [hd.value_eq μ o d b A ZY he]
  exact (value_le ho d b ZY μ z hA hs hπ).trans ((div_le_one hA).mpr ht)

theorem prefix_le (hd : Replacement g c z z') (ho : Begins o t₀)
    (hA : 0 < A) (hπ : Valid o t₀ t π) (d b P₀ : ℝ)
    (hl : t₀ ≤ u) (hr : u ≤ t) (he : ∀ j ∈ Ioc t₀ u, vertex π j ∉ g.box c) :
    value μ o z' t₀ d b A P₀ t π ≤
      P μ o z t₀ d b A P₀ (vertex π u) + energy μ o z'.2 d b A u t π := by
  have hm := value_le ho d b P₀ μ z hA hl (hπ.sub le_rfl hr)
  rw [← hd.value_eq μ o d b A P₀ he] at hm
  rw [value,Walk.energy_add μ o z'.2 d b A π hl hr,← add_assoc]
  exact add_le_add hm le_rfl

/-- Equation (10.3). The suffix term is the old value of the actual
continuation, so the comparison also holds with the optimal old suffix. -/
theorem Contact.value_le (h : Contact g c π t₀ t u w)
    (hd : Replacement g c z z') (ho : Begins o t₀)
    (hA : 0 < A) (hπ : Valid o t₀ t π) (d b P₀ ZY : ℝ) :
    value μ o z' t₀ d b A ZY t π ≤ P μ o z t₀ d b A P₀ (vertex π u) +
      energy μ o z'.2 d b A u w π + R μ o z d b A P₀ ZY w t π := by
  have he := prefix_le (μ := μ) hd ho hA (hπ.sub le_rfl h.stop) d b P₀
    h.start h.middle h.before
  rw [R,← hd.energy_eq μ o d b A h.after,value,
    Walk.energy_add μ o z'.2 d b A π (h.start.trans h.middle) h.stop]
  rw [value] at he
  ring_nf at he ⊢
  linarith only [he]

/-- Interior target. With an optimal new prefix the right side bounds
the new centered height directly. -/
theorem Contact.target (h : Contact g c π t₀ t u w)
    (hd : Replacement g c z z') (ho : Begins o t₀)
    (hA : 0 < A) (hπ : Tight μ o z' t₀ t₀ t π) (d b P₀ : ℝ) :
    P μ o z' t₀ d b A P₀ (vertex π t) ≤ P μ o z t₀ d b A P₀ (vertex π u) +
      energy μ o z'.2 d b A u t π := by
  rw [P,← hπ.value_eq ho (h.start.trans (h.middle.trans h.stop))]
  exact prefix_le hd ho hA hπ.1 d b P₀ h.start (h.middle.trans h.stop) h.before

end LPP.BoundaryData
