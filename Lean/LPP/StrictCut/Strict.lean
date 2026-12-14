module

public import LPP.StrictCut.Split
public import LPP.SeparationLaw.Regular
import Mathlib.Tactic.Linarith

/-! # Monotone continuations and exact strict comparison without a bin -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw


variable {μ : Measure ℝ} {s k : ℕ} {σ : State} {o : Option Source} {l r : ℤ}

theorem Δ_antitone (h : l ≤ r) (hf : Feasible s k l r) :
    Δ s k r σ ≤ Δ s k l σ := by
  have hl : l ∈ Icc (0-(s:ℤ)) 0 := by
    have := hf.1.1
    have := hf.2.2
    rw [mem_Icc]
    omega
  have hr : r ∈ Icc ((k:ℤ)-s) (k:ℤ) := by
    have := hf.1.1
    have := hf.2.2
    rw [mem_Icc]
    omega
  have ha : Northwest (-(site k 0)) (-(site 0 0)) := by
    simp only [Northwest,site,Prod.fst_neg,Prod.snd_neg]
    omega
  have hb : Northwest (-(site r (-(s:ℤ)))) (-(site l (-(s:ℤ)))) := by
    simp only [Northwest,site,Prod.fst_neg,Prod.snd_neg]
    omega
  rw [Δ,Δ,continuation,continuation,continuation,continuation,
    routeWeight_eq_passage σ hl,routeWeight_eq_passage σ hr,
    routeWeight_eq_passage σ hf.1,routeWeight_eq_passage σ hf.2]
  linarith only [passage_four_point (weights σ) ha hb (arrival_order hf.1) (arrival_order hf.2)]

/-- An untied interior evolution forces any maximizing continuation to
start at the selected site. -/
theorem origin_eq {i l : ℤ} {w : ℕ → Row} {h : Row} (hl : l ∈ Icc (i-s) i)
    (hu : ∀ j < s, Untied (Qs w j h)) (he : routeWeight w s i l + h l = Qs w s h i) :
    ancestor w s h i = l := by
  induction s generalizing i with
  | zero => simp at hl; exact hl.symm
  | succ s ih =>
    have hp : ∃ j : ℤ, (j = i-1 ∨ j = i) ∧ l ∈ Icc (j-s) j ∧
        routeWeight w (s+1) i l = w s i + routeWeight w s j l := by
      rw [mem_Icc] at hl
      rw [routeWeight]
      split_ifs
      · exact ⟨i,.inr rfl,mem_Icc.mpr (by omega),rfl⟩
      · exact ⟨i-1,.inl rfl,mem_Icc.mpr (by omega),rfl⟩
      rcases max_choice (routeWeight w s (i-1) l) (routeWeight w s i l) with h' | h'
      · exact ⟨i-1,.inl rfl,mem_Icc.mpr (by omega),congrArg _ h'⟩
      exact ⟨i,.inr rfl,mem_Icc.mpr (by omega),congrArg _ h'⟩
    obtain ⟨j,hj,hl',hp⟩ := hp
    have hn := hu s (by omega) (i-1)
    rw [sub_add_cancel] at hn
    rw [hp,add_assoc,Qs_succ,update,add_right_inj] at he
    have hm := routeWeight_le w h hl'
    have hu' (u : ℕ) (hh : u < s) := hu u (by omega)
    rw [ancestor_succ]
    rcases hj with rfl | hji
    · have hle : Qs w s h i ≤ Qs w s h (i-1) := (le_max_right ..).trans (he.ge.trans hm)
      rw [ite_eq_left hle]
      rw [max_eq_left hle] at he
      exact ih hl' hu' he
    subst j
    have hle : Qs w s h (i-1) ≤ Qs w s h i := (le_max_left ..).trans (he.ge.trans hm)
    rw [ite_eq_right (lt_of_le_of_ne hle hn).not_ge]
    rw [max_eq_right hle] at he
    exact ih hl' hu' he

theorem untied_at (h : Regular μ σ) (ha : After s o) (j : ℕ) :
    Untied (Qs (later s σ) j (cutRow μ s o σ)) := by
  cases o with
  | some O =>
    have he := h.modified O (O.1-s+j)
    rw [evolved,Qs_add,cut_later (s := s) (O := O) ha] at he
    rw [cut_some ha]
    exact he
  | none =>
    have he : cutRow μ s none σ = fun i => H (-(s:ℤ)) σ i + -H (-(s:ℤ)-1) σ 0 :=
      funext (initial_eq h.rule (s,0))
    have hq : Qs (later s σ) j (H (-(s:ℤ)) σ) = H (-(s:ℤ)+j) σ := by
      induction j with
      | zero => simp
      | succ j ih =>
        rw [Qs_succ,ih,H_update_of_rule h.rule (-(s:ℤ)+↑(j+1:ℕ)),
          show -(s:ℤ)+↑(j+1:ℕ) = -(s:ℤ)+j+1 by omega,add_sub_cancel_right]
        rfl
    rw [he,Qs_add_const,hq]
    intro i hi
    exact h.original _ i (add_right_cancel hi)

theorem exact_strict (h : Regular μ σ) (ha : After s o)
    (hl : pick μ s o 0 σ = l) (hr : pick μ s o k σ = r)
    (hd : l < r) (hf : Feasible s k l r) :
    difference μ k o σ < Δ s k l σ ∧ Δ s k r σ < difference μ k o σ := by
  have hu (j : ℕ) (_ : j < s) := untied_at h ha j
  suffices difference μ k o σ + 0 < Δ s k l σ ∧ Δ s k r σ + 0 < difference μ k o σ by
    simpa only [add_zero] using this
  apply strict_scores h.rule ha hl hr hf
  · apply abs_pos.mpr
    intro he
    rw [sub_eq_zero,← hl,picked] at he
    exact hd.ne (hl.symm.trans (origin_eq hf.2 hu he.symm))
  apply abs_pos.mpr
  intro he
  rw [sub_eq_zero,← hr,picked] at he
  exact hd.ne ((origin_eq hf.1 hu he).symm.trans hr)

end LPP.StrictCut
