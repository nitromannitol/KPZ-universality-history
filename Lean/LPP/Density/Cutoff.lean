module

public import LPP.Density.CutoffBasic
import Mathlib.Tactic.Linarith

/-!
# Simple minimizing paths and preservation on zero-length edges, pp. 61–62

Deleting a loop never increases the cost. A simple minimizer of cost
below one uses only light edges and therefore has fewer than R edges
outside the second excluded event. Extending it by one edge compares the
two endpoint cutoffs.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Density

variable {ι : Type*} {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
  {len : ι → ι → ℝ} {u v : ι}

namespace CutoffPath

/-- Truncating a simple walk at a visited vertex preserves simplicity. -/
theorem exists_prefix (p : CutoffPath A M u) (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y)
    (hp : p.Simple) (hv : v ∈ p.vertices) :
    ∃ q : CutoffPath A M v, q.Simple ∧ q.length ≤ p.length ∧ q.cost len ≤ p.cost len := by
  induction p with
  | @mark x hx =>
    have he : v = x := by simpa only [vertices,List.mem_singleton] using hv
    subst v
    exact ⟨.mark hx,hp,le_rfl,le_rfl⟩
  | @step x y p e ih =>
    rw [vertices,List.mem_cons] at hv
    rcases hv with rfl | hv
    · exact ⟨p.step e,hp,le_rfl,le_rfl⟩
    obtain ⟨q,hq,hl,hc⟩ := ih ((simple_step p e).mp hp).2 hv
    exact ⟨q,hq,hl.trans (Nat.le_succ _),hc.trans (le_add_of_nonneg_right (hn e))⟩

/-- Remove loops by truncating whenever the new endpoint already occurred. -/
theorem exists_simple (p : CutoffPath A M v) (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y) :
    ∃ q : CutoffPath A M v, q.Simple ∧ q.length ≤ p.length ∧ q.cost len ≤ p.cost len := by
  induction p with
  | mark hv => exact ⟨.mark hv,by simp [Simple,vertices],le_rfl,le_rfl⟩
  | @step x y p e ih =>
    obtain ⟨q,hq,hl,hc⟩ := ih
    by_cases h : y ∈ q.vertices
    · obtain ⟨r,hr,hl',hc'⟩ := q.exists_prefix hn hq h
      exact ⟨r,hr,hl'.trans (hl.trans (Nat.le_succ _)),
        hc'.trans (hc.trans (le_add_of_nonneg_right (hn e)))⟩
    · exact ⟨q.step e,(simple_step q e).mpr ⟨h,hq⟩,Nat.succ_le_succ hl,
        add_le_add_left hc _⟩

end CutoffPath

variable [Finite ι]

/-- A positive cutoff has a simple minimizing witness, even before
excluding light paths of length R. -/
theorem exists_simple_of_χ_pos (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y)
    (h : 0 < χ A M R len v) :
    ∃ p : CutoffPath A M v, p.Simple ∧ p.length ≤ R ∧ p.Light len ∧
      p.cost len < 1 ∧ χ A M R len v = 1 - p.cost len := by
  obtain ⟨p,hp,hc,he⟩ := exists_path_of_χ_pos h
  obtain ⟨q,hq,hl,hcost⟩ := p.exists_simple hn
  have hq' := hl.trans hp
  have hc' := hcost.trans_lt hc
  exact ⟨q,hq,hq',q.light_of_cost_lt_one hn hc',hc',
    le_antisymm (he.trans_le (sub_le_sub_left hcost 1)) (q.score_le_χ hq' len)⟩

theorem exists_short_of_χ_pos (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y)
    (hR : NoLightPath A M R len) (h : 0 < χ A M R len v) :
    ∃ p : CutoffPath A M v, p.Simple ∧ p.length < R ∧ p.Light len ∧
      p.cost len < 1 ∧ χ A M R len v = 1 - p.cost len := by
  obtain ⟨p,hp,hl,he,hc,hχ⟩ := exists_simple_of_χ_pos hn h
  have hne : p.length ≠ R := fun h => hR p h hp he
  exact ⟨p,hp,lt_of_le_of_ne hl hne,he,hc,hχ⟩

theorem χ_sub_le_edge (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y)
    (hR : NoLightPath A M R len) (e : A u v) :
    χ A M R len u - χ A M R len v ≤ len u v := by
  rcases le_or_gt (χ A M R len u) 0 with h | h
  · exact (sub_le_self _ (χ_nonneg ..)).trans (h.trans (hn e))
  obtain ⟨p,_,hl,_,_,he⟩ := exists_short_of_χ_pos hn hR h
  have h' := (p.step e).score_le_χ (R := R) hl len
  rw [CutoffPath.cost] at h'
  linarith only [he,h']

theorem abs_χ_sub_le_edge (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y)
    (hA : ∀ ⦃x y⦄, A x y → A y x) (hs : ∀ ⦃x y⦄, A x y → len x y = len y x)
    (hR : NoLightPath A M R len) (e : A u v) :
    |χ A M R len u - χ A M R len v| ≤ len u v := by
  rw [abs_sub_le_iff]
  exact ⟨χ_sub_le_edge hn hR e,(χ_sub_le_edge hn hR (hA e)).trans_eq (hs e).symm⟩

theorem χ_eq_of_zero_edge (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y)
    (hA : ∀ ⦃x y⦄, A x y → A y x) (hs : ∀ ⦃x y⦄, A x y → len x y = len y x)
    (hR : NoLightPath A M R len) (e : A u v) (he : len u v = 0) :
    χ A M R len u = χ A M R len v :=
  sub_eq_zero.mp (abs_nonpos_iff.mp ((abs_χ_sub_le_edge hn hA hs hR e).trans_eq he))

end LPP.Density
