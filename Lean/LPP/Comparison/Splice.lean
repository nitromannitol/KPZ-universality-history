module

public import LPP.Comparison.Basic
public import LPP.LocalKernel.Prices
import Mathlib.Tactic.Linarith

/-! # Outside pieces and middle scores with the entrance cut frozen -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Comparison
open Layer Priced BlockDensity LocalKernel Alternation

variable {X : Prices} {s t u w l r i j : ℤ} {d q : ℝ} {S U : Set Site}
  {I J : Finset ℤ} {ω η : ArrayEnv}

theorem stations_same_layer {a b z : Site} {π : Path a b} (h : π.Visits z)
    (he : layer z = layer a) : z = a := by
  have hx := station_eq_of_visits h
  rw [he,station_first _ le_rfl] at hx
  rw [← site_layer z,← hx,he,site_layer]

theorem stays_full {π : Path (site l u) (site r w)}
    (h : Stays U π) (hl : site l u ∈ S) (he : U ∩ layers u w ⊆ S) :
    Stays S π := by
  intro z hz
  have ht := visit_layer hz
  rw [layer_site,layer_site] at ht
  rcases ht.1.eq_or_lt with hh | hh
  · rwa [stations_same_layer hz (by simpa using hh.symm)]
  · exact he ⟨h hz,hh,ht.2⟩

theorem left_score (U : Set Site) (w : ℤ) (d q : ℝ) (ω η : ArrayEnv)
    (π : Path (site i s) (site l u)) :
    π.centeredArrival (splice (U ∩ layers u w) (ω,η)) d q = π.centeredArrival ω d q := by
  have h : Stays univ π := fun _ _ => trivial
  exact h.score d q fun z _ hz => ite_eq_right fun hx => hz.2.not_gt hx.2.1

theorem right_score (U : Set Site) (u : ℤ) (d q : ℝ) (ω η : ArrayEnv)
    (π : Path (site r w) (site j t)) :
    π.centeredArrival (splice (U ∩ layers u w) (ω,η)) d q = π.centeredArrival ω d q := by
  have h : Stays univ π := fun _ _ => trivial
  exact h.score d q fun z _ hz => ite_eq_right fun hx => hx.2.2.not_gt hz.1

theorem inner_score (d q : ℝ) (ω η : ArrayEnv) {π : Path (site l u) (site r w)}
    (h : Stays U π) :
    π.centeredArrival (splice (U ∩ layers u w) (ω,η)) d q = π.centeredArrival η d q :=
  h.score d q fun _ hu hl => ite_eq_left ⟨hu,hl⟩

/-- Every path across the entire second tube can be joined to optimal
outer pieces. Only the entrance station needs a separate check. -/
theorem middle_score_le (d q : ℝ) (ω η : ArrayEnv) (he : U ∩ layers u w ⊆ S)
    (hi : (first X s u S I).Nonempty) (hj : (last X w t S J).Nonempty)
    (hl : l ∈ (middle d q ω hi hj).input) (hr : r ∈ (middle d q ω hi hj).output)
    (π : Path (site l u) (site r w)) (hπ : Stays U π) :
    (middle d q ω hi hj).P l + π.centeredArrival η d q + (middle d q ω hi hj).Q r ≤
      value X s t S d q (splice (U ∩ layers u w) (ω,η)) := by
  have h₁ := (Finset.mem_filter.mp (show l ∈ first X s u S I from hl)).2
  have h₂ := (Finset.mem_filter.mp (show r ∈ last X w t S J from hr)).2
  obtain ⟨i,hx,α,ha,ha'⟩ := prefix_attained h₁ d q ω
  obtain ⟨j,hy,β,hb,hb'⟩ := suffix_attained h₂ d q ω
  have hc := stays_full hπ (ha α.visits_end) he
  have ht : Stays S (α.append (π.append β)) :=
    stays_append.mpr ⟨ha,stays_append.mpr ⟨hc,hb⟩⟩
  have hle := le_value d q (splice (U ∩ layers u w) (ω,η)) hx hy ht
  rw [Path.centeredArrival_append,Path.centeredArrival_append,left_score,
    right_score,inner_score d q ω η hπ] at hle
  change value (toCut X l) s u S d q ω + π.centeredArrival η d q +
    value (fromCut X r) w t S d q ω ≤ _
  linarith only [ha',hb',hle]

end LPP.Comparison
