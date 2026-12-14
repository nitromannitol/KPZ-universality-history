module

public import LPP.ReportGrid.Refine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Enumerating a cell by time and transverse lattice index -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportGrid.Grid

variable (g : Grid)

/-- Each layer has exactly one station per integer in the transverse
half-open index interval, even when the velocity is not integral. -/
def unshear (w : ℤ × ℤ) := site (w.2+⌈g.vn*w.1⌉) w.1

theorem unshear_injective : Function.Injective g.unshear := by
  rintro ⟨t,i⟩ ⟨s,j⟩ he
  have ht := congrArg layer he
  simp only [unshear,layer_site] at ht
  subst s
  have hi := congrArg Prod.fst he
  simp only [unshear,site,add_left_inj] at hi
  exact Prod.ext rfl hi

def sites (c : Cell) : Finset Site :=
  ((Finset.Ico (c.1*g.h) ((c.1+1)*g.h)) ×ˢ
    Finset.Ico (c.2*g.span) ((c.2+1)*g.span)).image g.unshear

def descendants (p : Grid) (c : Cell) : Finset Cell := (p.sites c).image g.locate

variable {g} {z : Site} {c : Cell}

/-- Integer index of a station after shearing to the grid velocity. -/
private theorem index_iff (v : ℝ) (i a b : ℤ) :
    (a ≤ i-⌈v⌉ ∧ i-⌈v⌉ < b) ↔ ((a:ℝ) ≤ (i:ℝ)-v ∧ (i:ℝ)-v < b) := by
  have ha : a ≤ i-⌈v⌉ ↔ ⌈v⌉ ≤ i-a := by omega
  have hb : i-⌈v⌉ < b ↔ i-b < ⌈v⌉ := by omega
  rw [ha,hb,Int.ceil_le,Int.lt_ceil,Int.cast_sub,Int.cast_sub]
  constructor <;> rintro ⟨h₁,h₂⟩ <;> constructor <;> linarith only [h₁,h₂]

theorem Valid.mem_sites (hg : g.Valid) : z ∈ g.sites c ↔ z ∈ g.cell c := by
  let w := (layer z,z.1-⌈g.vn*layer z⌉)
  have hw : g.unshear w = z := by simp [unshear,w]
  have hmem : z ∈ g.sites c ↔
      w ∈ ((Finset.Ico (c.1*g.h) ((c.1+1)*g.h)) ×ˢ
            Finset.Ico (c.2*g.span) ((c.2+1)*g.span)) := by
    rw [sites,Finset.mem_image]
    constructor
    · rintro ⟨u,hu,he⟩
      exact g.unshear_injective (he.trans hw.symm) ▸ hu
    · exact fun h => ⟨_,h,hw⟩
  rw [hmem,Finset.mem_product,Finset.mem_Ico,Finset.mem_Ico,hg.cell_iff]
  dsimp only [w]
  rw [index_iff]
  simp only [Int.cast_mul,Int.cast_add,Int.cast_one,transverse]

theorem Valid.sites_card (hg : g.Valid) (c : Cell) :
    (g.sites c).card = (g.h*g.span).toNat := by
  rw [sites,Finset.card_image_of_injective _ g.unshear_injective,Finset.card_product,
    Int.card_Ico,Int.card_Ico,Int.toNat_mul hg.h_pos.le hg.span_pos.le]
  rw [show (c.1+1)*g.h-c.1*g.h = g.h by ring,
    show (c.2+1)*g.span-c.2*g.span = g.span by ring]

theorem Valid.cell_finite (hg : g.Valid) (c : Cell) : (g.cell c).Finite :=
  (g.sites c).finite_toSet.subset fun _ hz => hg.mem_sites.mpr hz

theorem Valid.card_le (hg : g.Valid) (c : Cell) :
    ((g.sites c).card:ℝ) ≤ (g.Λ:ℝ)*g.T*g.W/8 := by
  rw [hg.sites_card,← Int.cast_natCast,Int.toNat_of_nonneg (mul_pos hg.h_pos hg.span_pos).le]
  have ht : (g.T:ℝ) = 8*g.h := by exact_mod_cast hg.T_eq
  push_cast
  rw [ht]
  linarith only [mul_le_mul_of_nonneg_left hg.span_bounds.2
    (Int.cast_pos.mpr hg.h_pos : (0:ℝ)<g.h).le]

theorem Refines.mem_descendants {p : Grid} (hr : g.Refines p) (hg : g.Valid)
    (hp : p.Valid) {c' : Cell} :
    c' ∈ g.descendants p c ↔ g.ancestor p c' = c := by
  rw [descendants,Finset.mem_image]
  constructor
  · rintro ⟨x,hx,rfl⟩
    rw [hr.locate hg hp]
    exact hp.mem_sites.mp hx
  · intro he
    refine ⟨g.center c',hp.mem_sites.mpr ?_,hg.center_mem _⟩
    rw [p.mem_cell,← hr.ancestor_eq hg hp,he]

end LPP.ReportGrid.Grid
