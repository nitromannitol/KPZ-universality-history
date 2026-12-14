module

public import LPP.LocalKernel.Prices
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Replacing a successful block by the full priced kernel, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity
open scoped Classical


variable {X : Prices} {s t u w i j l r : ℤ} {U V : Set Site} {d q : ℝ}
  {ω η : ArrayEnv} {I J : Finset ℤ} {E : Set ℝ}

def Good (U : Set Site) (u w : ℤ) (I J : Finset ℤ) (η : ArrayEnv) : Prop :=
  ∀ l ∈ I, ∀ r ∈ J, ∀ π : Path (site l u) (site r w), π.IsGeodesic η → Stays U π

theorem middle_le_local (hgood : Good U u w I J η)
    (hi : (first X s u U I).Nonempty) (hj : (last X w t U J).Nonempty)
    (hf : (middle d q ω hi hj).Feasible u w) :
    (middle d q ω hi hj).Vreal u w d q η ≤
      value X s t U d q (splice (layers u w) (ω,η)) := by
  apply Prices.Vreal_le d q η hf
  intro l hl r hr h
  obtain ⟨hl,h₁⟩ := Finset.mem_filter.mp (show l ∈ first X s u U I from hl)
  obtain ⟨hr,h₂⟩ := Finset.mem_filter.mp (show r ∈ last X w t U J from hr)
  obtain ⟨i,hx,α,ha,he⟩ := prefix_attained h₁ d q ω
  obtain ⟨j,hy,β,hb,he'⟩ := suffix_attained h₂ d q ω
  obtain ⟨π,hπ⟩ := exists_geodesic η h
  have hs := hgood l hl r hr π hπ
  have hst : Stays U (α.append (π.append β)) :=
    stays_append.mpr ⟨ha,stays_append.mpr ⟨hs,hb⟩⟩
  have hle := le_value d q (splice (layers u w) (ω,η)) hx hy hst
  rw [Path.centeredArrival_append,Path.centeredArrival_append,prefix_splice,
    suffix_splice,middle_splice] at hle
  change value (toCut X l) s u U d q ω + K η d q h +
    value (fromCut X r) w t U d q ω ≤ _
  rw [he,he',K_eq_geodesic_score _ _ _ h hπ]
  linarith only [hle]

/-- On an inner optimum, both cut lists are nonempty. Its score cannot
exceed the unrestricted problem between the two cuts. -/
theorem local_le_middle (hu : s ≤ u) (huw : u ≤ w) (hw : w ≤ t)
    (hI : ∀ l, site l u ∈ V → l ∈ I) (hJ : ∀ r, site r w ∈ V → r ∈ J)
    (hh : splice (layers u w) (ω,η) ∈ InnerHit X s t U V d q E) :
    ∃ (hi : (first X s u U I).Nonempty) (hj : (last X w t U J).Nonempty),
      (middle d q ω hi hj).Feasible u w ∧
      value X s t U d q (splice (layers u w) (ω,η)) ≤ (middle d q ω hi hj).Vreal u w d q η := by
  obtain ⟨i,hx,j,hy,π,hπ,he⟩ := hh.2
  let l := station π u
  have hl : π.Visits (site l u) :=
    visits_station π (by simpa using hu) (by simpa using huw.trans hw)
  have hl' := hI l (hπ hl).2
  obtain ⟨α,τ,hα⟩ := hl
  rw [hα] at hπ he
  obtain ⟨ha,hτ⟩ := stays_append.mp hπ
  let r := station τ w
  have hr : τ.Visits (site r w) :=
    visits_station τ (by simpa using huw) (by simpa using hw)
  have hr' := hJ r (hτ hr).2
  obtain ⟨γ,β,hβ⟩ := hr
  rw [hβ] at hτ he
  obtain ⟨hc,hb⟩ := stays_append.mp hτ
  have h₁ := ha.mono inter_subset_left
  have h₂ := hb.mono inter_subset_left
  have hi : l ∈ first X s u U I := Finset.mem_filter.mpr
    ⟨hl',i,hx,l,Finset.mem_singleton_self l,α,h₁⟩
  have hj : r ∈ last X w t U J := Finset.mem_filter.mpr
    ⟨hr',r,Finset.mem_singleton_self r,j,hy,β,h₂⟩
  let L := middle d q ω (show (first X s u U I).Nonempty from ⟨l,hi⟩)
    (show (last X w t U J).Nonempty from ⟨r,hj⟩)
  refine ⟨⟨_,hi⟩,⟨_,hj⟩,Prices.feasible_iff.mpr ⟨l,hi,r,hj,γ.le⟩,?_⟩
  rw [Path.centeredArrival_append,Path.centeredArrival_append,prefix_splice,suffix_splice,
    middle_splice] at he
  refine le_trans ?_ (Prices.entry_le_Vreal (D:=L) d q η hi hj γ.le)
  change _ ≤ value (toCut X l) s u U d q ω + K η d q γ.le +
    value (fromCut X r) w t U d q ω
  linarith only [he,prefix_le d q ω hx h₁,suffix_le d q ω hy h₂,
    centeredArrival_le_K η d q γ]

end LPP.LocalKernel
