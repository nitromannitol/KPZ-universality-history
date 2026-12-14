module

public import LPP.Finer.Height
public import LPP.Tubes.Grid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Fixed input and output prices when only one tube is fresh -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer
open BlockDensity BoundaryData InnerBox Priced LocalKernel Layer
open ReportMarks (Data row)
open Walk (Trace vertex)

/-- All columns of the output band with a continuation to terminal zero. -/
def exits (v c W r : ℝ) (t : ℤ) :=
  (band v c W r t).filter fun i => site i t ≤ site 0 0

def offer (z : Data) (t₀ s t : ℤ) (v c W r d q : ℝ)
    (hi : (band v c W r s).Nonempty) (hj : (exits v c W r t).Nonempty) : Prices where
  input := band v c W r s
  output := exits v c W r t
  input_ne := hi
  output_ne := hj
  P := fun i => row t₀ s z i - d*i
  Q := fun j => (if h : site j t ≤ site 0 0 then arrival z.2 h else 0) +
    d*j + q*((t:ℝ)-s)

variable {v c W r d q R : ℝ} {s t₀ t i j S T : ℤ} {z y : Data} {k : ℕ}
    {hi : (band v c W r s).Nonempty} {hj : (exits v c W r t).Nonempty}

theorem offer_window (z : Data) (t₀ : ℤ) (d q : ℝ) (hW : 0 < W)
    (hi : (band v c W r s).Nonempty) (hj : (exits v c W r t).Nonempty)
    (hr : r ≤ R) (hs : S ≤ s) (ht : t ≤ S+T) (hst : s ≤ t) :
    (offer z t₀ s t v c W r d q hi hj).InWindow v c W R S T s t := by
  constructor
  · intro i ha
    have he : |x v c W (site i s)| ≤ r := (mem_band hW).mp ha
    exact ⟨by rwa [layer_site],by rw [layer_site]; omega,he.trans hr⟩
  intro j ha
  have he : |x v c W (site j t)| ≤ r := (mem_band hW).mp (Finset.mem_filter.mp ha).1
  exact ⟨by rw [layer_site]; omega,by rwa [layer_site],he.trans hr⟩

theorem offer_price (h : Same (tube v c W r) s t z y) (hl : t₀ ≤ s)
    (h₀ : site j t ≤ site 0 0) (π : Path (site i s) (site j t)) (d q : ℝ) :
    let X := offer z t₀ s t v c W r d q hi hj
    X.P i + π.centeredArrival y.2 d q + X.Q j =
      row t₀ s y i + π.arrival y.2 + arrival y.2 h₀ := by
  simp only [offer,dite_eq_left h₀,h.before hl,h.suffix h₀,Path.centeredArrival,layer_site]
  simp only [site]
  ring

theorem offer_ne (hW : 0 < W) (hl : t₀ ≤ s) (hst : s ≤ t) (ht : t ≤ 0)
    (ha : Within (x v c W) s t r (chosen t₀ 0 y)) :
    (band v c W r s).Nonempty ∧ (exits v c W r t).Nonempty := by
  obtain ⟨he,_⟩ := tight_suffix y 0 (hl.trans hst) ht
  exact ⟨⟨_,(mem_band hW).mpr (ha s (left_mem_Icc.mpr hst))⟩,
    ⟨_,Finset.mem_filter.mpr ⟨(mem_band hW).mpr (ha t (right_mem_Icc.mpr hst)),he⟩⟩⟩

theorem offer_hit (d q : ℝ) (hW : 0 < W) (hr : 0 < r)
    (hi : (band v c W r s).Nonempty) (hj : (exits v c W r t).Nonempty)
    (hs : Same (tube v c W r) s t z y) (hl : t₀ ≤ s) (hst : s ≤ t) (ht : t ≤ 0)
    (ha : Within (x v c W) s t (r/2) (chosen t₀ 0 y))
    {E : Set ℝ} (hE : row t₀ 0 y 0 ∈ E) :
    y.2 ∈ InnerHit (offer z t₀ s t v c W r d q hi hj) s t (tube v c W r)
      (tube v c W (r-r/2)) d q E := by
  let π := chosen t₀ 0 y
  obtain ⟨α,hα,he⟩ := tight_segment y 0 hl hst ht
  obtain ⟨h₀,he'⟩ := tight_suffix y 0 (hl.trans hst) ht
  have hp : Stays (tube v c W r ∩ tube v c W (r-r/2)) α := by
    intro a hv
    have ht' : layer a ∈ Icc s t := by
      simpa only [mem_Icc,layer_site] using Alternation.visit_layer hv
    have hx := ha _ ht'
    rw [vertex,← hα ht',station_eq_of_visits hv,site_layer] at hx
    exact ⟨hx.trans (by linarith only [hr]),hx.trans (by linarith)⟩
  have hm := hp.mono inter_subset_left
  have hg := offer_price (hi:=hi) (hj:=hj) hs hl h₀ α d q
  dsimp only at hg
  rw [he,he'] at hg
  refine innerHit_iff.mpr ⟨π s,(mem_band hW).mpr (hm α.visits_start),π t,
    Finset.mem_filter.mpr ⟨(mem_band hW).mpr (hm α.visits_end),h₀⟩,α,hp,hg.symm ▸ hE,?_⟩
  intro i _ j hj' β _
  have hb : site j t ≤ site 0 0 := (Finset.mem_filter.mp hj').2
  rw [offer_price (hi:=hi) (hj:=hj) hs hl hb β d q,hg]
  exact (add_le_add (segment_le y hl β) le_rfl).trans (suffix_le y (hl.trans hst) hb)

end LPP.Finer

