module

public import LPP.BoundaryData.Energy
public import LPP.ReportGrid.Boundary
import Mathlib.Tactic.Linarith

/-! # First and last contact for an arbitrary trajectory, p. 120 -/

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

variable {g : Grid} {c : Cell} {w : ℤ}

def Window (g : Grid) (c : Cell) (p : Site) : Prop :=
  g.bottom c ≤ layer p ∧ layer p ≤ g.top c ∧ |g.X c p| ≤ g.D+2

theorem window_of_closed (h : p ∈ g.closedBox c) : Window g c p :=
  ⟨h.1,h.2.1,h.2.2.trans (by linarith)⟩

structure Contact (g : Grid) (c : Cell) (π : Trace) (s t u w : ℤ) : Prop where
  start : s ≤ u
  middle : u ≤ w
  stop : w ≤ t
  before : ∀ r ∈ Ioc s u, vertex π r ∉ g.box c
  after : ∀ r ∈ Ioc w t, vertex π r ∉ g.box c
  entry : Window g c (vertex π u)
  entry_face : vertex π u ∈ g.lowerFace c ∨
    (g.D < |g.X c (vertex π u)| ∧ |g.X c (vertex π u)| ≤ g.D+2/g.W ∧
      u < w ∧ vertex π (u+1) ∈ g.lateral c)
  exit : vertex π w ∈ g.closedBox c
  exit_face : w < t → vertex π w ∈ g.upperFace c ∨ vertex π w ∈ g.lateral c

def Visits (g : Grid) (c : Cell) (π : Trace) (s t : ℤ) : Prop :=
  ∃ j ∈ Icc s t, vertex π j ∈ g.closedBox c

theorem exists_contact (hg : g.Valid) (hv : |g.v| ≤ 1) (hs : s < g.bottom c)
    (hπ : Valid o s t π) (hh : Visits g c π s t) :
    ∃ u w : ℤ, Contact g c π s t u w := by
  classical
  let S := (Finset.Icc s t).filter (fun j => vertex π j ∈ g.closedBox c)
  have hm (i : ℤ) : i ∈ S ↔ (s ≤ i ∧ i ≤ t) ∧ vertex π i ∈ g.closedBox c := by
    simp [S]
  have hne : S.Nonempty := by
    obtain ⟨j,hj,h⟩ := hh
    exact ⟨j,(hm _).mpr ⟨hj,h⟩⟩
  let v := S.min' hne
  let w := S.max' hne
  obtain ⟨⟨hsv,hvt⟩,hv'⟩ := (hm v).mp (Finset.min'_mem ..)
  obtain ⟨⟨_,hwt⟩,hw'⟩ := (hm w).mp (Finset.max'_mem ..)
  have hvw : v ≤ w := Finset.min'_le _ _ (Finset.max'_mem ..)
  have hlo := hv'.1
  have hhi := hv'.2.1
  rw [Walk.layer_vertex] at hlo hhi
  have hb (r : ℤ) (hr : s ≤ r) (hr' : r < v) : vertex π r ∉ g.closedBox c :=
    fun hh => hr'.not_ge (Finset.min'_le _ _ ((hm _).mpr ⟨⟨hr,hr'.le.trans hvt⟩,hh⟩))
  have hf (r : ℤ) (hr : w < r) (hr' : r ≤ t) : vertex π r ∉ g.closedBox c :=
    fun hh => hr.not_ge (Finset.le_max' _ _ ((hm _).mpr
      ⟨⟨by omega,hr'⟩,hh⟩))
  have hex (h : w < t) : vertex π w ∈ g.upperFace c ∨ vertex π w ∈ g.lateral c := by
    have he := (hπ (w+1) ⟨by omega,by omega⟩).step
    rw [add_sub_cancel_right] at he
    exact hg.last_contact (z := vertex π w) (z' := vertex π (w+1)) hv (by simp) he hw' (hf (w+1) (by omega) (by omega))
  have haf (r : ℤ) (hr : r ∈ Ioc w t) : vertex π r ∉ g.box c :=
    fun hh => hf r hr.1 hr.2 (g.box_closed _ hh)
  by_cases he : vertex π v ∈ g.lowerFace c
  · refine ⟨v,w,hsv,hvw,hwt,?_,haf,window_of_closed hv',.inl he,hw',hex⟩
    intro r hr h
    rcases hr.2.eq_or_lt with h₁|h₁
    · rw [h₁] at h
      exact (g.lower_disjoint c).le_bot ⟨he,h⟩
    exact hb r hr.1.le h₁ (g.box_closed _ h)
  have hneq : v ≠ g.bottom c :=
    fun h => he ⟨(Walk.layer_vertex π v).trans h,hv'.2.2⟩
  have hx : |(vertex π v).1-(vertex π (v-1)).1| ≤ 1 := (hπ v ⟨by omega,hvt⟩).step
  have ht : layer (vertex π v) = layer (vertex π (v-1))+1 := by simp
  have h₀ := hb (v-1) (by omega) (by omega)
  have h₁ := (hg.first_contact hv ht hx h₀ hv').resolve_left he
  have h₂ : g.D < |g.X c (vertex π (v-1))| := by
    apply lt_of_not_ge
    exact fun h => h₀ ⟨by rw [Walk.layer_vertex]; omega,by rw [Walk.layer_vertex]; omega,h⟩
  have h₃ : |g.X c (vertex π (v-1))| ≤ g.D+2/g.W := by
    have h := hg.X_step hv c ht hx
    rw [abs_sub_comm] at h
    linarith only [hv'.2.2,(abs_sub_abs_le_abs_sub ..).trans h]
  refine ⟨v-1,w,by omega,by omega,hwt,?_,haf,?_,.inr
    ⟨h₂,h₃,by omega,by rwa [sub_add_cancel]⟩,hw',hex⟩
  · intro r hr h
    exact hb r hr.1.le (by have := hr.2; omega) (g.box_closed _ h)
  refine ⟨by rw [Walk.layer_vertex]; omega,by rw [Walk.layer_vertex]; omega,
    h₃.trans (add_le_add le_rfl ?_)⟩
  rw [div_le_iff₀ hg.W_pos]
  linarith only [hg.W_one]

end LPP.BoundaryData
