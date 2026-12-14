module

public import LPP.PrefixMove.Regular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transporting the additive rectangle event -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

open LastRectangle Layer

theorem kernel (w : Site) (ω : ArrayEnv) (d q : ℝ) (h : a ≤ b) (h' : a+w ≤ b+w) :
    K (translate (-w) ω) d q h' = K ω d q h := by
  simp only [K,arrival_eq_passage,passage_translate,Grid.layer_shift,
    Prod.fst_add,Int.cast_add,add_sub_add_right_eq_sub]
  simp [translate]

theorem index (hp : p.Sized) (c : Cell) (s i : ℤ) (z : ℝ) :
    i+(p.offset c).1 ∈ window (p.move c) (s+layer (p.offset c)) z ↔ i ∈ window p s z := by
  rw [mem_window_iff (move_sized hp c),mem_window_iff hp,(p.aligned c).cut]

theorem additive_move (hp : p.Sized) {z : ℝ} (h : ω ∈ LastRectangle.add p s t z) (c : Cell) :
    translate (-(p.offset c)) ω ∈ LastRectangle.add (p.move c)
      (s+layer (p.offset c)) (t+layer (p.offset c)) z := by
  let w := p.offset c
  intro _ _ hc
  have h₁ : ∀ i : (window p s z : Set ℤ), ∀ j : (window p t z : Set ℤ),
      Communicate s t i j := by
    intro i j
    have he := hc ⟨i.1+w.1,(index hp c _ _ _).mpr i.2⟩ ⟨j.1+w.1,(index hp c _ _ _).mpr j.2⟩
    simpa only [Communicate,w,add_sub_add_right_eq_sub] using he
  obtain ⟨A,B,hAB⟩ := h (window_nonempty hp _ _) (window_nonempty hp _ _) h₁
  refine ⟨fun i => A (i-w.1),fun j => B (j-w.1),?_⟩
  intro i hi j hj hle
  obtain ⟨i,rfl⟩ : ∃ i', i = i'+(p.offset c).1 := ⟨i-(p.offset c).1,by omega⟩
  obtain ⟨j,rfl⟩ : ∃ j', j = j'+(p.offset c).1 := ⟨j-(p.offset c).1,by omega⟩
  have hi' := (index hp c _ _ _).mp hi
  have hj' := (index hp c _ _ _).mp hj
  have hh := site_le_site_iff.mpr (h₁ ⟨_,hi'⟩ ⟨_,hj'⟩)
  simp only [site_add,w,add_sub_cancel_right] at hle ⊢
  exact (kernel _ _ p.f.d p.f.b hh hle).trans (hAB i hi' j hj' hh)

theorem first_add (hp : p.Sized) (c : Cell) :
    translate (-(p.offset c)) ω ∈ firstAdd (p.move c) ↔ ω ∈ firstAdd p := by
  constructor
  · intro h
    have h' := additive_move (move_sized hp c) h p.f.c
    have ha := (p.move c).aligned p.f.c
    rw [← ha.t₂,← ha.s₀,move_home,offset_home,neg_neg,undo_translate] at h'
    exact h'
  intro h
  rw [firstAdd,(p.aligned c).t₂,(p.aligned c).s₀]
  exact additive_move hp h c

end LPP.PrefixMove
