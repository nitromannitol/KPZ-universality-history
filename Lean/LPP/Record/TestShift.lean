module

public import LPP.Record.TestBasic
import LPP.LowerTail.MarkTerminalVisit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Horizontal translation of tube tests, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Record
open Slab LowerTail Tube Shape

private theorem shift_visits (u : Site) {x y : Site} (a : Path x y) {v : Site}
    (hv : (a.shift u).Visits v) : ∃ w, a.Visits w ∧ w + u = v := by
  have h (v : Site) (hv : v ∈ (a.shift u).departureSites) :
      ∃ w ∈ a.departureSites, w + u = v := by
    clear * - hv
    induction a with
    | nil => simp [Path.shift, Path.departureSites] at hv
    | cons e a ih =>
      rw [Path.shift,Path.departureSites,Finset.mem_insert] at hv
      rw [Path.departureSites]
      rcases hv with rfl | hv
      · exact ⟨_,Finset.mem_insert_self ..,rfl⟩
      obtain ⟨w,hw,he⟩ := ih hv
      exact ⟨w,Finset.mem_insert_of_mem hw,he⟩
  rw [Path.visits_iff_mem_insert,Finset.mem_insert] at hv
  rcases hv with rfl | hv
  · exact ⟨y,a.visits_end,rfl⟩
  obtain ⟨w,hw,he⟩ := h v hv
  exact ⟨w,a.visits_iff_mem_insert.mpr (Finset.mem_insert_of_mem hw),he⟩

theorem rowScore_shift (ω : Site → ℝ) (p q : ℝ) (u : Site) {x y : Site} (a : Path x y) :
    (a.shift u).rowScore ω p q = a.rowScore (translate u ω) p q := by
  simp only [Path.rowScore, Path.departure_shift,translate,Prod.fst_add,Prod.snd_add,Int.cast_add]
  ring

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {H : ℤ} (hH : 0 < H)
  (D F ρ R : ℝ)

private theorem highTube_translate {z i : ℤ} {ω : Site → ℝ}
    (h : translate (i,0) ω ∈ highTube μ p hH D F z ρ R) :
    ω ∈ highTube μ p hH D F (z+i) ρ R := by
  intro x hx y hy
  obtain ⟨a,ha,hb⟩ := h (x-i) (by rw [mem_Ico] at hx ⊢; omega) y hy
  have hu : ∃ b : Path (((x-i,0) : Site) + (i,0)) (((x-i+y,H-1) : Site) + (i,0)),
      F * costScale μ p hH ≤ b.rowScore ω p (price μ p) ∧
      ∀ v, b.Visits v → v ∈ highRegion H (z+i) ρ R (width μ p hH) := by
    refine ⟨a.shift (i,0),by rwa [rowScore_shift],?_⟩
    intro v hv
    obtain ⟨w,hw,rfl⟩ := shift_visits _ a hv
    obtain ⟨h₁,h₂,h₃⟩ := hb w hw
    simp only [highRegion,mem_ofPred_eq,Prod.snd_add,add_zero,position,
      Prod.fst_add,Int.cast_add] at h₃ ⊢
    exact ⟨h₁,h₂,by convert h₃ using 2; ring⟩
  rw [show ((x-i,0) : Site) + (i,0) = (x,0) by ext <;> simp,
    show ((x-i+y,H-1) : Site) + (i,0) = (x+y,H-1) by ext <;> simp; omega] at hu
  exact hu

variable (l : ℕ) (z i : ℤ)

theorem testEvent_translate (ω : Site → ℝ) :
    translate (i,0) ω ∈ testEvent μ p hH D F ρ R l (z-i) ↔
      ω ∈ testEvent μ p hH D F ρ R l z := by
  let η := translate (0,(l:ℤ)*H) ω
  have he : translate (0,(l:ℤ)*H) (translate (i,0) ω) = translate (i,0) η := by
    funext v
    exact congrArg ω (add_right_comm v ((0:ℤ),(l:ℤ)*H) (i,0))
  rw [testEvent,testEvent,mem_preimage,mem_preimage,he]
  constructor
  · intro h
    simpa only [sub_add_cancel] using highTube_translate μ p hH D F ρ R h
  intro h
  have hu : translate (-i,0) (translate (i,0) η) = η := by
    funext v
    simp [translate,add_assoc,Prod.mk_add_mk,show ((0,0) : Site) = 0 from rfl]
  rw [sub_eq_add_neg]
  exact highTube_translate μ p hH D F ρ R (by rw [hu]; exact h)

theorem test_translate (ω : Site → ℝ) :
    test μ p hH D F ρ R l (z-i) (translate (i,0) ω) = test μ p hH D F ρ R l z ω := by
  have he : translate (i,0) ⁻¹' testEvent μ p hH D F ρ R l (z-i) =
      testEvent μ p hH D F ρ R l z := Set.ext (testEvent_translate μ p hH D F ρ R l z i)
  have hm := (iid_translate μ (i,0)).measureReal_preimage
    (measurableSet_testEvent μ p hH D F ρ R l (z-i)).nullMeasurableSet
  rw [he] at hm
  simp only [test,indicator,testEvent_translate,hm]

theorem twinTest_translate (w : Twin) :
    twinTest μ p hH D F ρ R l (z-i) (translate (i,0) w.1,translate (i,0) w.2) =
      twinTest μ p hH D F ρ R l z w := test_translate ..

end LPP.Record

