module

public import LPP.Density.CutoffPath
public import Mathlib.Data.Finset.Card

/-!
# Earlier neighbors on a simple light path, p. 61

Select an edge whenever its old endpoint has not yet been selected,
retaining the later vertex and its earlier neighbor. An edge can be
skipped only immediately after selecting the preceding edge.
The selection is made before the lengths are specified.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Density.CutoffPath

variable {ι : Type*} {A : ι → ι → Prop} {M : Set ι} {v : ι}

theorem terminal_mem (p : CutoffPath A M v) : v ∈ p.vertices := by
  cases p <;> simp [vertices]

private def Earlier (p : CutoffPath A M v) (index : ι → ℕ) (x z : ι) : Prop :=
  x ∈ p.vertices ∧ z ∈ p.vertices ∧ A x z ∧ index z < index x ∧
    ∀ len : ι → ι → ℝ, (∀ ⦃i j⦄, A i j → len i j = len j i) →
      p.Light len → len x z < 1

private theorem Earlier.step {u x z : ι} {p : CutoffPath A M u} {index : ι → ℕ}
    (h : Earlier p index x z) (e : A u v) : Earlier (p.step e) index x z := by
  refine ⟨List.mem_cons_of_mem _ h.1,List.mem_cons_of_mem _ h.2.1,h.2.2.1,h.2.2.2.1,?_⟩
  intro len hs hl
  exact h.2.2.2.2 len hs hl.1

private theorem last_edge_earlier {u : ι} (p : CutoffPath A M u)
    (e : A u v) (hv : v ∉ p.vertices) (index : ι → ℕ) (hi : Function.Injective index)
    (ha : ∀ ⦃x z⦄, A x z → A z x) :
    ∃ x z, (x = u ∨ x = v) ∧ Earlier (p.step e) index x z := by
  have hne : index v ≠ index u := fun h => hv ((hi h).symm ▸ p.terminal_mem)
  have hu : u ∈ (p.step e).vertices := List.mem_cons_of_mem _ p.terminal_mem
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨u,v,Or.inl rfl,hu,(p.step e).terminal_mem,e,h,fun _ _ hl => hl.2⟩
  · refine ⟨v,u,Or.inr rfl,(p.step e).terminal_mem,hu,ha e,h,?_⟩
    intro len hs hl
    exact (hs e).symm.trans_lt hl.2

/-- When the terminal vertex is selected we have a strict inequality.
This leaves enough room to skip the next edge in that case. -/
private theorem select_aux (p : CutoffPath A M v) (hp : p.Simple)
    (index : ι → ℕ) (hi : Function.Injective index) (ha : ∀ ⦃x z⦄, A x z → A z x) :
    ∃ S : Finset ι, p.length ≤ 2*S.card ∧ (v ∈ S → p.length < 2*S.card) ∧
      ∀ x ∈ S, ∃ z, Earlier p index x z := by
  classical
  induction p with
  | mark hv => exact ⟨∅,by simp [length],by simp,by simp⟩
  | @step u v p e ih =>
    obtain ⟨hv,hp'⟩ := (simple_step p e).mp hp
    obtain ⟨S,hS,hend,hs⟩ := ih hp'
    have hvs : v ∉ S := fun h => by
      obtain ⟨_,hz⟩ := hs v h
      exact hv hz.1
    have hold : ∀ x ∈ S, ∃ z, Earlier (p.step e) index x z := by
      intro x hx
      obtain ⟨z,hz⟩ := hs x hx
      exact ⟨z,hz.step e⟩
    by_cases hu : u ∈ S
    · exact ⟨S,hend hu,fun h => (hvs h).elim,hold⟩
    · obtain ⟨x,z,hx,hz⟩ := last_edge_earlier p e hv index hi ha
      have hx' : x ∉ S := hx.elim (fun h => h.symm ▸ hu) (fun h => h.symm ▸ hvs)
      have hl : (p.step e).length < 2*(insert x S).card := by
        rw [length,Finset.card_insert_of_notMem hx']
        omega
      refine ⟨insert x S,hl.le,fun _ => hl,?_⟩
      intro i h
      rcases Finset.mem_insert.mp h with rfl | h
      · exact ⟨z,hz⟩
      · exact hold i h

/-- Each selected vertex has an earlier neighbor on the path. The same
set and neighbor map work simultaneously for all symmetric edge lengths. -/
theorem select_earlier (p : CutoffPath A M v) (hp : p.Simple)
    (index : ι → ℕ) (hi : Function.Injective index) (ha : ∀ ⦃x z⦄, A x z → A z x) :
    ∃ (S : Finset ι) (nbr : ι → ι), p.length ≤ 2*S.card ∧
      (∀ i ∈ S, A i (nbr i) ∧ index (nbr i) < index i) ∧
      (∀ len : ι → ι → ℝ, (∀ ⦃i j⦄, A i j → len i j = len j i) →
        p.Light len → ∀ i ∈ S, len i (nbr i) < 1) ∧
      (∀ i ∈ S, i ∈ p.vertices ∧ nbr i ∈ p.vertices) := by
  classical
  obtain ⟨S,hS,_,hs⟩ := p.select_aux hp index hi ha
  have h (i : ι) : ∃ z, i ∈ S → Earlier p index i z := by
    by_cases h : i ∈ S
    · obtain ⟨z,hz⟩ := hs i h
      exact ⟨z,fun _ => hz⟩
    · exact ⟨i,fun hi => (h hi).elim⟩
  choose nbr hn using h
  exact ⟨S,nbr,hS,fun i h => ⟨(hn i h).2.2.1,(hn i h).2.2.2.1⟩,
    fun len he hl i h => (hn i h).2.2.2.2 len he hl,
    fun i h => ⟨(hn i h).1,(hn i h).2.1⟩⟩

end LPP.Density.CutoffPath
