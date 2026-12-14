module

public import LPP.StripLaw.Basic
public import LPP.LocalKernel.BarrierOrder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Confinement between the two extreme starts, p. 149 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.StripGrid
open Landscape TightGrid Contact Shape Layer NeighborWidth LimitCut StripLaw

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R h r y q c C u : ℝ}
    {ω η : Site → ℝ} {N : ℕ} {a i j z w : Site} {S : Set Site}

def Stays (S : Set Site) (ω : Site → ℝ) (a z : Site) : Prop :=
  ∀ (π : Path a z), π.IsGeodesic ω → ∀ w, π.Visits w → w ∈ S

def Unique (ω : Site → ℝ) : Prop :=
  ∀ (x y : Site), x ≤ y → ∃! π : Path x y, π.IsGeodesic ω

theorem arrival_eq (π : Path a z) (he : ∀ w, π.Visits w → ω w = η w) :
    π.arrival ω = π.arrival η := by
  induction π with
  | nil => rfl
  | @cons x u z e π ih =>
    rw [Path.arrival_cons,Path.arrival_cons,he u (π.visits_start.cons e),
      ih (fun w h => he w (h.cons e))]

theorem value_eq_of_stays (ha : a ≤ z) (ht : layer a < layer z) (hω : Stays S ω a z)
    (hη : Stays S η a z) (he : EqOn ω η S) :
    value N α d b ω a z = value N α d b η a z := by
  have le {ω η : Site → ℝ} (h : Stays S ω a z) (he : EqOn ω η S) :
      arrival ω ha ≤ arrival η ha := by
    obtain ⟨π,hπ⟩ := exists_geodesic ω ha
    rw [← (π.isGeodesic_iff_arrival ω).mp hπ,arrival_eq π (fun w hw => he (h π hπ w hw))]
    exact π.arrival_le _
  rw [value_eq _ _ _ _ _ ht ha,value_eq _ _ _ _ _ ht ha,K,K,le_antisymm
    (le hω he) (le hη he.symm)]

theorem ordered_pos (hN : 0 < N) (hβ : 0 < β) (hh : 0 < h)
    (ht : layer a = layer z) (hl : a.1 ≤ z.1) :
    pos N v β a / h^(2/3:ℝ) - y ≤ pos N v β z / h^(2/3:ℝ) - y := by
  refine sub_le_sub (div_le_div_of_nonneg_right ?_ (by positivity)) le_rfl
  unfold pos Layer.x
  rw [ht]
  exact div_le_div_of_nonneg_right (sub_le_sub (sub_le_sub (Int.cast_le.mpr hl) le_rfl)
    le_rfl) (space_pos hN hβ).le

theorem sandwich (hN : 0 < N) (hβ : 0 < β) (hh : 0 < h) (hu : Unique ω)
    (hi : i ≤ z) (hj : j ≤ z) (ht : layer i = layer a) (ht' : layer j = layer a)
    (hl : Northwest i a) (hr : Northwest a j)
    (h₁ : Stays (strip N v β h r y) ω i z)
    (h₂ : Stays (strip N v β h r y) ω j z) :
    Stays (strip N v β h r y) ω a z := by
  intro π hπ w hw
  obtain ⟨τ,hτ⟩ := exists_geodesic ω hi
  obtain ⟨σ,hσ⟩ := exists_geodesic ω hj
  have hv : layer a ≤ layer w ∧ layer w ≤ layer z := by
    obtain ⟨p,q,_⟩ := hw
    exact ⟨layer_mono p.le,layer_mono q.le⟩
  have hτw := visits_station τ (ht.trans_le hv.1) hv.2
  have hσw := visits_station σ (ht'.trans_le hv.1) hv.2
  have hz : Northwest z z := ⟨le_rfl,le_rfl⟩
  have hL := LocalKernel.ordered_geodesics hu (show τ.IsGeodesic ω from hτ) hπ hl hz
    hτw hw (layer_site ..)
  have hR := LocalKernel.ordered_geodesics hu hπ (show σ.IsGeodesic ω from hσ) hr hz
    hw hσw (layer_site ..).symm
  have he₁ := h₁ τ hτ _ hτw
  have he₂ := h₂ σ hσ _ hσw
  simp only [strip,mem_ofPred_eq,abs_le] at he₁ he₂ ⊢
  exact ⟨he₁.1.trans (ordered_pos hN hβ hh (layer_site ..) hL),
    (ordered_pos hN hβ hh (layer_site ..).symm hR).trans he₂.2⟩

end LPP.StripGrid
