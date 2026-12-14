module

public import LPP.Routes.Values
import Mathlib.Tactic.Linarith

/-! # The prices exposed by deleting one connection, p. 108 -/

@[expose] public section
noncomputable section
open Set
open scoped Classical

namespace LPP.Routes.Plan
open LocalKernel Layer Priced BlockDensity

variable (p : Plan) (σ : ℝ) (P Q : ℤ → ℝ) (j : ℕ)

def leftList : Finset ℤ :=
  first (p.tickets σ P Q 0 (j+1)) (p.start 0) (p.stop j) (p.route σ) (p.input σ j)

def rightList : Finset ℤ :=
  last (p.tickets σ P Q 0 (j+1)) (p.start (j+1)) (p.stop (j+1)) (p.route σ) (p.output σ j)

def Ready : Prop := (p.leftList σ P Q j).Nonempty ∧ (p.rightList σ P Q j).Nonempty

def offerAt (d q : ℝ) (ω : ArrayEnv) : Prices :=
  if h : p.Ready σ P Q j then middle d q ω h.1 h.2 else p.tickets σ P Q 0 (j+1)

def offer (d q : ℝ) (ω : ArrayEnv) : Prices := p.offerAt σ P Q (p.N-1) d q ω

variable {p σ P Q j} {zmin L d q : ℝ} {ω η : ArrayEnv} {i k : ℤ}

/-- The price assigned to a station is the optimum of its outer piece,
with no restriction on communication across the missing connection. -/
theorem Ready.eq (h : p.Ready σ P Q j) (d q : ℝ) (ω : ArrayEnv) :
    p.offerAt σ P Q j d q ω = middle d q ω h.1 h.2 := by
  rw [offerAt,dite_eq_left h]

theorem Ready.lists (h : p.Ready σ P Q j) (d q : ℝ) (ω : ArrayEnv) :
    (p.side σ j).Lists (p.offerAt σ P Q j d q ω) := by
  rw [h.eq]
  exact ⟨Finset.filter_subset ..,Finset.filter_subset ..⟩

variable {l r : ℤ}

theorem left_mem (ht : p.Timed) (hs : p.Spatial zmin L) (hj : j < p.N)
    (hi : i ∈ (p.tickets σ P Q 0 (j+1)).input)
    {π : Path (site i (p.start 0)) (site l (p.stop j))} (hπ : Stays (p.route σ) π) :
    l ∈ p.leftList σ P Q j := by
  have h := (hπ π.visits_end).1 j hj.le (by rw [layer_site]; exact ⟨(ht.reward_lt _).le,le_rfl⟩)
  exact Finset.mem_filter.mpr ⟨hs.reward_input h (layer_site ..),
    i,hi,l,Finset.mem_singleton_self _,π,hπ⟩

theorem right_mem (ht : p.Timed) (hs : p.Spatial zmin L) (hj : j < p.N)
    (hk : k ∈ (p.tickets σ P Q 0 (j+1)).output)
    {π : Path (site r (p.start (j+1))) (site k (p.stop (j+1)))} (hπ : Stays (p.route σ) π) :
    r ∈ p.rightList σ P Q j := by
  have h := (hπ π.visits_start).1 (j+1) hj (by rw [layer_site]; exact ⟨le_rfl,(ht.reward_lt _).le⟩)
  exact Finset.mem_filter.mpr ⟨hs.reward_output h (layer_site ..),
    r,Finset.mem_singleton_self _,k,hk,π,hπ⟩

theorem ready (ht : p.Timed) (hs : p.Spatial zmin L) (hσ : |σ| = 1) (hj : j < p.N)
    (hl : Reach (p.tickets σ P Q 0 j) (p.start 0) (p.stop j) (p.route σ))
    (ho : p.Open σ (j+1)) : p.Ready σ P Q j := by
  obtain ⟨i,hi,l,_,π,hπ⟩ := hl
  obtain ⟨r,_,k,hk,τ,hτ⟩ := reach_reward ht hs hσ P Q hj ho
  exact ⟨⟨l,left_mem ht hs hj hi hπ⟩,⟨r,right_mem ht hs hj hk hτ⟩⟩

theorem Ready.m_eq (h : p.Ready σ P Q j) (ht : p.Timed) (hs : p.Spatial zmin L)
    (hj : j < p.N) (d q : ℝ) (ω : ArrayEnv)
    (hl : Reach (p.tickets σ P Q 0 j) (p.start 0) (p.stop j) (p.route σ))
    (hr : Reach (p.tickets σ P Q (j+1) (j+1)) (p.start (j+1)) (p.stop (j+1)) (p.route σ)) :
    (p.offerAt σ P Q j d q ω).m =
    p.part σ P Q d q ω 0 j + p.part σ P Q d q ω (j+1) (j+1) := by
  rw [h.eq,part,part]
  let X := p.tickets σ P Q 0 (j+1)
  let Y := middle d q ω h.1 h.2
  apply le_antisymm
  · obtain ⟨l,hl',r,hr',he⟩ := Y.m_attained
    have hx : Reach (toCut X l) (p.start 0) (p.stop j) (p.route σ) :=
      (Finset.mem_filter.mp (show l ∈ p.leftList σ P Q j from hl')).2
    have hy : Reach (fromCut X r) (p.start (j+1)) (p.stop (j+1)) (p.route σ) :=
      (Finset.mem_filter.mp (show r ∈ p.rightList σ P Q j from hr')).2
    obtain ⟨i,hi,π,hπ,he₁⟩ := prefix_attained hx d q ω
    obtain ⟨k,hk,τ,hτ,he₂⟩ := suffix_attained hy d q ω
    have h₁ := (hπ π.visits_end).1 j hj.le
      (by rw [layer_site]; exact ⟨(ht.reward_lt j).le,le_rfl⟩)
    have h₂ := (hτ τ.visits_start).1 (j+1) hj
      (by rw [layer_site]; exact ⟨le_rfl,(ht.reward_lt _).le⟩)
    apply he.le.trans
    apply add_le_add
    · apply he₁.le.trans
      have he' := le_value (X := p.tickets σ P Q 0 j) d q ω hi
        (show l ∈ _ from stop_mem hs.width P Q 0 (layer_site ..) h₁) hπ
      simpa only [X,tickets,ite_eq_right hj.ne,add_zero] using he'
    · apply he₂.le.trans
      have he' := le_value (X := p.tickets σ P Q (j+1) (j+1)) d q ω
        (show r ∈ _ from start_mem hs.width P Q (j+1) (layer_site ..) h₂) hk hτ
      simpa only [X,tickets,ite_eq_right (Nat.succ_ne_zero j),zero_add] using he'
  obtain ⟨i,hi,l,_,π,hπ,e₁⟩ := hl.attained d q ω
  obtain ⟨r,_,k,hk,τ,hτ,e₂⟩ := hr.attained d q ω
  have hl' : l ∈ Y.input := left_mem (P := P) (Q := Q) ht hs hj hi hπ
  have hr' : r ∈ Y.output := right_mem (P := P) (Q := Q) ht hs hj hk hτ
  apply le_trans _ (Y.price_le_m hl' hr')
  apply add_le_add
  · apply e₁.le.trans
    have he' := prefix_le (X := X) d q ω hi hπ
    simpa only [Y,middle,X,tickets,ite_eq_right hj.ne,add_zero] using he'
  apply e₂.le.trans
  have he' := suffix_le (X := X) d q ω hk hτ
  simpa only [Y,middle,X,tickets,ite_eq_right (Nat.succ_ne_zero j),zero_add] using he'

end LPP.Routes.Plan
