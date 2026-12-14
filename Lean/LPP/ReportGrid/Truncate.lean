module

public import LPP.ReportGrid.Sites
public import LPP.ReportGrid.Nested
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Finite truncation by age and station and propagation to descendants -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportGrid.Grid

/-- Ages between m and M and stations between -L and L. -/
def rectangle (m M L : ℤ) : Finset Site :=
  ((Finset.Icc (-M) (-m)) ×ˢ (Finset.Icc (-L) L)).image (fun u => site u.2 u.1)

def retained (g : Grid) (S : Finset Site) : Finset Cell := S.image g.locate

def retainedBelow (g p : Grid) (S : Finset Site) : Finset Cell :=
  (p.retained S).biUnion (g.descendants p)

variable {g p : Grid} {c : Cell} {z : Site} {S : Finset Site} {m M L τ : ℤ}

theorem mem_rectangle :
    z ∈ rectangle m M L ↔ m ≤ -layer z ∧ -layer z ≤ M ∧ |z.1| ≤ L := by
  simp only [rectangle,Finset.mem_image,Finset.mem_product,Finset.mem_Icc,abs_le]
  constructor
  · rintro ⟨⟨t,i⟩,⟨⟨ht₁,ht₂⟩,hi⟩,rfl⟩
    rw [layer_site]
    exact ⟨by omega,by omega,hi⟩
  · rintro ⟨h₁,h₂,h₃⟩
    exact ⟨⟨layer z,z.1⟩,⟨⟨by dsimp; omega,by dsimp; omega⟩,h₃⟩,by simp⟩

theorem rectangle_card (m M L : ℤ) :
    (rectangle m M L).card = (M-m+1).toNat * (2*L+1).toNat := by
  have hi : Function.Injective (fun u : ℤ × ℤ => site u.2 u.1) := by
    intro x y he
    have ht := congrArg layer he
    simp only [layer_site] at ht
    exact Prod.ext ht (congrArg Prod.fst he)
  rw [rectangle,Finset.card_image_of_injective _ hi,Finset.card_product,
    Int.card_Icc,Int.card_Icc]
  congr 2 <;> omega


theorem mem_retained :
    c ∈ g.retained S ↔ ∃ z ∈ S, z ∈ g.cell c := Finset.mem_image

theorem locate_retained (g : Grid) (hz : z ∈ S) :
    g.locate z ∈ g.retained S := mem_retained.mpr ⟨z,hz,rfl⟩

theorem retained_card (g : Grid) (S : Finset Site) : (g.retained S).card ≤ S.card :=
  Finset.card_image_le

theorem Refines.mem_retainedBelow (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid) :
    c ∈ g.retainedBelow p S ↔ g.ancestor p c ∈ p.retained S := by
  simp only [retainedBelow,Finset.mem_biUnion,hr.mem_descendants hg hp,exists_eq_right']

theorem Refines.locate_retainedBelow (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid)
    (z : Site) : g.locate z ∈ g.retainedBelow p S ↔ p.locate z ∈ p.retained S := by
  rw [hr.mem_retainedBelow hg hp,hr.locate hg hp]

/-- An entire retained box is sampled, with the bottom and top cuts strictly
between the initial layer and layer zero. -/
theorem Valid.retained_time (hg : g.Valid)
    (hm : 3*g.T < m) (hM : M+3*g.T < τ) (hc : c ∈ g.retained (rectangle m M L)) :
    -τ < g.bottom c ∧ g.top c < 0 := by
  obtain ⟨z,hz,h⟩ := mem_retained.mp hc
  obtain ⟨h₁,h₂,-⟩ := mem_rectangle.mp hz
  have hs := abs_le.mp (hg.s_le_T h)
  unfold s at hs
  unfold bottom top
  omega

theorem Nested.retained_time (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hm : 3*p.T < m) (hM : M+3*p.T < τ)
    (hc : c ∈ g.retainedBelow p (rectangle m M L)) :
    -τ < g.bottom c ∧ g.top c < 0 := by
  have hi := hn.time_inner hg hp c
  have he := hp.retained_time hm hM ((hn.toRefines.mem_retainedBelow hg hp).mp hc)
  exact ⟨he.1.trans hi.1,hi.2.trans he.2⟩

theorem closed_time (ht : -τ < g.bottom c ∧ g.top c < 0)
    (hz : z ∈ g.closedBox c) : -τ < layer z ∧ layer z < 0 :=
  ⟨ht.1.trans_le hz.1,hz.2.1.trans_lt ht.2⟩

end LPP.ReportGrid.Grid

