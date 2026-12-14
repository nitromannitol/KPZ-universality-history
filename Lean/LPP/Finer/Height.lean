module

public import LPP.Finer.Basic
public import LPP.LocalKernel.Corollary
import Mathlib.Tactic.Linarith

/-! # Terminal heights with a single tube left fresh -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer
open BlockDensity BoundaryData ReportGrid InnerBox Priced LocalKernel Layer
open ReportMarks (Data row)
open Walk (Trace vertex)

/-- Equality of input rows and of the array outside the counted sites. -/
structure Same (U : Set Site) (s t : ℤ) (z y : Data) : Prop where
  input : z.1 = y.1
  exterior : ∀ a : Site, a ∉ U ∩ layers s t → z.2 a = y.2 a

def Avoid (U : Set Site) (s t : ℤ) (π : Trace) : Prop :=
  ∀ j ∈ Ioc s t, vertex π j ∉ U

variable {U : Set Site} {z y : Data} {s t t₀ i j : ℤ} {k : ℕ}

theorem Same.symm (h : Same U s t z y) : Same U s t y z :=
  ⟨h.input.symm,fun a ha => (h.exterior a ha).symm⟩

theorem Same.before (h : Same U s t z y) (hl : t₀ ≤ s) :
    row t₀ s z = row t₀ s y := by
  funext i
  refine (Profile.Qs_ancestor_congr (s:=(s-t₀).toNat) (i:=i) ?_
    (fun j _ => congrFun h.input j)).1
  intro n hn a _
  apply h.exterior
  intro ha
  have hb := ha.2.1
  rw [layer_site] at hb
  omega

theorem Same.after (h : Same U s t z y) (π : Path (site i t) (site j 0)) :
    π.arrival z.2 = π.arrival y.2 := by
  rw [arrival_sum,arrival_sum,layer_site,layer_site]
  refine Finset.sum_congr rfl fun u hu => h.exterior _ ?_
  intro ha
  have hb := ha.2.2
  rw [layer_site] at hb
  exact (Finset.mem_Ioc.mp hu).1.not_ge hb

theorem Same.suffix (h : Same U s t z y) (he : site i t ≤ site j 0) :
    arrival z.2 he = arrival y.2 he := by
  unfold arrival
  exact iSup_congr h.after

theorem Same.avoid_le (h : Same U s t z y) (hl : t₀ ≤ 0)
    (ha : Avoid U s t (chosen t₀ i z)) : row t₀ 0 z i ≤ row t₀ 0 y i := by
  let π := chosen t₀ i z
  have he : Walk.arrival 0 none z.2 t₀ 0 π = Walk.arrival 0 none y.2 t₀ 0 π := by
    refine Finset.sum_congr rfl fun j _ => h.exterior (vertex π j) ?_
    rintro ⟨h₁,h₂⟩
    change layer (vertex π j) ∈ Ioc s t at h₂
    rw [Walk.layer_vertex] at h₂
    exact ha _ h₂ h₁
  have h₁ := (chosen_tight 0 z i (le_refl t₀) (le_refl 0)).arrival hl
  have h₂ := BoundaryData.arrival_le 0 y (le_refl t₀) hl (chosen_valid (le_refl t₀)
    (le_refl 0) i z)
  change Walk.arrival 0 none z.2 t₀ 0 π + row t₀ t₀ z _ = row t₀ 0 z _ at h₁
  change Walk.arrival 0 none y.2 t₀ 0 π + row t₀ t₀ y _ ≤ row t₀ 0 y _ at h₂
  simp only [row,sub_self,Int.toNat_zero,Profile.Qs,chosen_zero,h.input,he] at h₁ h₂
  simpa only [row,h.input] using h₁.ge.trans h₂

theorem Same.avoid_eq (h : Same U s t z y) (hl : t₀ ≤ 0)
    (ha : Avoid U s t (chosen t₀ i z)) (hb : Avoid U s t (chosen t₀ i y)) :
    row t₀ 0 z i = row t₀ 0 y i :=
  le_antisymm (h.avoid_le hl ha) (h.symm.avoid_le hl hb)

theorem segment_le (z : Data) (hl : t₀ ≤ s) (π : Path (site i s) (site j t)) :
    row t₀ s z i + π.arrival z.2 ≤ row t₀ t z j := by
  have hv := Walk.station_valid π
  have ht := layer_mono π.le
  rw [layer_site,layer_site] at hv ht
  have he := BoundaryData.arrival_le 0 z hl ht hv
  have h₁ : Walk.arrival 0 none z.2 s t (station π) = π.arrival z.2 := by
    rw [arrival_sum,layer_site,layer_site]
    rfl
  have hi : station π s = i := station_first _ (layer_site ..).ge
  have hj : station π t = j := station_last _ (layer_site ..).le
  rw [h₁,hi,hj,add_comm] at he
  exact he

theorem suffix_le (z : Data) (hl : t₀ ≤ t) (he : site i t ≤ site j 0) :
    row t₀ t z i + arrival z.2 he ≤ row t₀ 0 z j := by
  obtain ⟨π,hπ⟩ := exists_arrival_geodesic z.2 he
  rw [← hπ]
  exact segment_le z hl π

theorem tight_segment (z : Data) (i : ℤ) (hl : t₀ ≤ s) (hs : s ≤ t) (ht : t ≤ 0) :
    let π := chosen t₀ i z
    ∃ a : Path (site (π s) s) (site (π t) t), EqOn (station a) π (Icc s t) ∧
      row t₀ s z (π s)+a.arrival z.2 = row t₀ t z (π t) := by
  intro π
  have h := chosen_tight 0 z i hl ht
  obtain ⟨a,ha⟩ := h.1.path hs
  have he := h.arrival hs
  rw [← path_score 0 z.2 a ha,add_comm] at he
  exact ⟨a,ha,he⟩

theorem tight_suffix (z : Data) (i : ℤ) (hl : t₀ ≤ t) (ht : t ≤ 0) :
    let π := chosen t₀ i z
    ∃ he : site (π t) t ≤ site i 0, row t₀ t z (π t)+arrival z.2 he = row t₀ 0 z i := by
  intro π
  obtain ⟨a,_,he⟩ := tight_segment z i hl ht le_rfl
  have hv : ∃ h : site (π t) t ≤ site (π 0) 0,
      row t₀ t z (π t) + arrival z.2 h = row t₀ 0 z (π 0) :=
    ⟨a.le,le_antisymm (suffix_le z hl a.le)
      (he.ge.trans (add_le_add le_rfl (a.arrival_le _)))⟩
  have hπ : π 0 = i := chosen_zero ..
  rwa [hπ] at hv

end LPP.Finer

