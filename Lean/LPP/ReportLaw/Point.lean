module

public import LPP.ReportLaw.Basic

/-! # Enumerating source coordinates in an observed cell -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Classical

namespace LPP.ReportLaw
open Profile Stationary ReportMarks ReportGrid Reports
open SeparationLaw (Source Sample point)

def source (a : Site) : Source := ((-layer a).toNat,a.1)

def sources (g : Grid) (c : Cell) : Finset Source := (g.sites c).image source

@[simp] theorem source_point (o : Source) : source (point o) = o := by
  rw [source,SeparationLaw.layer_point,neg_neg,Int.toNat_natCast]
  rfl

theorem point_source {a : Site} (h : layer a ≤ 0) : point (source a) = a := by
  rw [point,source]
  dsimp only
  rw [show -(↑(-layer a).toNat:ℤ) = layer a by omega,site_layer]

variable {t₀ : ℤ} {g : Grid} {c : Cell} {o : Source}

theorem mem_sources (hc : Inside t₀ g c) :
    o ∈ sources g c ↔ point o ∈ g.sites c := by
  rw [sources,Finset.mem_image]
  constructor
  · rintro ⟨a,ha,rfl⟩
    rwa [point_source (hc a ha).2]
  · exact fun h => ⟨_,h,source_point _⟩

theorem source_layer (hc : Inside t₀ g c) (ho : o ∈ sources g c) : t₀ < -(o.1:ℤ) := by
  simpa only [SeparationLaw.layer_point] using (hc _ ((mem_sources hc).mp ho)).1

theorem sum_sources {E : Type*} [AddCommMonoid E] (hc : Inside t₀ g c) (f : Site → E) :
    ∑ o ∈ sources g c, f (point o) = ∑ a ∈ g.sites c, f a := by
  refine Finset.sum_bij (fun o _ => point o) (fun _ h => (mem_sources hc).mp h) ?_ ?_
    (fun _ _ => rfl)
  · exact fun _ _ _ _ h => by simpa only [source_point] using congrArg source h
  · intro a ha
    exact ⟨source a,Finset.mem_image_of_mem source ha,point_source (hc _ ha).2⟩

end LPP.ReportLaw

