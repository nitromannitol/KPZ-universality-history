module

public import LPP.ReportGrid.Truncate
public import LPP.ReportGrid.Period

/-! # Refinement of finite sums and translations of descendant indices -/

@[expose] public section
noncomputable section

namespace LPP.ReportGrid.Grid

variable {g p : Grid} {c : Cell} {w : Site}

theorem Refines.partition (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid)
    (c : Cell) : (g.descendants p c).biUnion g.sites = p.sites c := by
  ext z
  simp only [Finset.mem_biUnion,hg.mem_sites,mem_cell,hr.mem_descendants hg hp,
    hp.mem_sites,exists_eq_right',hr.locate hg hp]

theorem Valid.disjoint_sites (hg : g.Valid) (S : Finset Cell) :
    Set.PairwiseDisjoint (↑S : Set Cell) g.sites := by
  intro c _ d _ hcd
  change Disjoint (g.sites c) (g.sites d)
  rw [Finset.disjoint_left]
  intro z hz hd
  exact hcd ((g.mem_cell.mp (hg.mem_sites.mp hz)).symm.trans (g.mem_cell.mp (hg.mem_sites.mp hd)))

theorem Refines.sum_sites {E : Type*} [AddCommMonoid E]
    (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid) (c : Cell) (f : Site → E) :
    ∑ d ∈ g.descendants p c, ∑ z ∈ g.sites d, f z = ∑ z ∈ p.sites c, f z := by
  rw [← hr.partition hg hp c,Finset.sum_biUnion (hg.disjoint_sites _)]

theorem Refines.descendants_card (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid)
    (c : Cell) : (g.descendants p c).card * (g.h*g.span).toNat = (p.h*p.span).toNat := by
  simpa only [Finset.sum_const,nsmul_eq_mul,Nat.cast_id,mul_one,hg.sites_card,hp.sites_card]
    using hr.sum_sites hg hp c (fun _ => (1:ℕ))


theorem Period.center (hw : g.Period w) (hg : g.Valid) (c : Cell) :
    g.center (c+g.locate w) = g.center c+w := by
  rw [Grid.center,Grid.center,hw.jc hg,hw.tc hg]
  ext <;> simp [site,layer]
  omega

theorem Principal.shift (h : g.Principal) (hg : g.Valid) (c c' : Cell) :
    c+g.locate (g.center c'-g.center c) = c' := by
  have hm : g.locate (g.center c) = c := hg.center_mem c
  have he := (h.period hg c c').locate hg (g.center c)
  rw [add_sub_cancel,hm] at he
  exact he.symm.trans (hg.center_mem c')

theorem Refines.ancestor_add (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid)
    (hw : p.Period w) (d : Cell) :
    g.ancestor p (d+g.locate w) = g.ancestor p d+p.locate w := by
  rw [hr.ancestor_eq hg hp,hr.ancestor_eq hg hp,(hr.period hw).center hg,hw.locate hp]

theorem Refines.shift_descendants (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid)
    (h : p.Principal) (c c' d : Cell) :
    d+g.locate (p.center c'-p.center c) ∈ g.descendants p c' ↔
      d ∈ g.descendants p c := by
  rw [hr.mem_descendants hg hp,hr.mem_descendants hg hp,
    hr.ancestor_add hg hp (h.period hp c c')]
  conv_lhs => rhs; rw [← h.shift hp c c']
  rw [add_left_inj]

end LPP.ReportGrid.Grid

