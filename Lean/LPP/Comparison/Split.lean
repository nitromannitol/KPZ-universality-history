module

public import LPP.Comparison.Splice
import Mathlib.Tactic.Linarith

/-! # A maximizing path gives a priced inner optimizer on a marked interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Comparison
open Layer Priced BlockDensity LocalKernel Alternation

variable {X : Prices} {s t u w : ℤ} {d q : ℝ} {S U V : Set Site}
  {I J : Finset ℤ} {ω η : ArrayEnv} {E : Set ℝ}

def over (u w : ℤ) (V : Set Site) : Set Site :=
  {z | layer z ∈ Icc u w → z ∈ V}

/-- The middle prices depend only on the exposed array ω. We do not
need to choose the outside maximizers measurably. -/
theorem split (hu : s ≤ u) (huw : u ≤ w) (hw : w ≤ t)
    (hI : ∀ l, site l u ∈ V → l ∈ I) (hJ : ∀ r, site r w ∈ V → r ∈ J)
    (hV : V ⊆ U) (hS : U ∩ layers u w ⊆ S)
    (hh : splice (U ∩ layers u w) (ω,η) ∈ InnerHit X s t S (over u w V) d q E) :
    ∃ (hi : (first X s u S I).Nonempty) (hj : (last X w t S J).Nonempty),
      η ∈ InnerHit (middle d q ω hi hj) u w U V d q E := by
  obtain ⟨hE,i,hx,j,hy,π,hπ,he⟩ := hh
  let l := station π u
  have hl : π.Visits (site l u) :=
    visits_station π (by simpa using hu) (by simpa using huw.trans hw)
  have hl' := hI l ((hπ hl).2 (by rw [layer_site]; exact ⟨le_rfl,huw⟩))
  obtain ⟨α,τ,hα⟩ := hl
  rw [hα] at hπ he
  obtain ⟨ha,hτ⟩ := stays_append.mp hπ
  let r := station τ w
  have hr : τ.Visits (site r w) :=
    visits_station τ (by simpa using huw) (by simpa using hw)
  have hr' := hJ r ((hτ hr).2 (by rw [layer_site]; exact ⟨huw,le_rfl⟩))
  obtain ⟨γ,β,hβ⟩ := hr
  rw [hβ] at hτ he
  obtain ⟨hc,hb⟩ := stays_append.mp hτ
  have h₁ := ha.mono inter_subset_left
  have h₂ := hb.mono inter_subset_left
  have h₃ : Stays V γ := by
    intro z hz
    exact (hc hz).2 (by simpa only [layer_site,mem_Icc] using visit_layer hz)
  have hγ := h₃.mono hV
  have hi : l ∈ first X s u S I := Finset.mem_filter.mpr
    ⟨hl',i,hx,l,Finset.mem_singleton_self l,α,h₁⟩
  have hj : r ∈ last X w t S J := Finset.mem_filter.mpr
    ⟨hr',r,Finset.mem_singleton_self r,j,hy,β,h₂⟩
  let hi' : (first X s u S I).Nonempty := ⟨l,hi⟩
  let hj' : (last X w t S J).Nonempty := ⟨r,hj⟩
  let Y := middle d q ω hi' hj'
  let Z := value X s t S d q (splice (U ∩ layers u w) (ω,η))
  have hle : Z ≤ Y.P l + γ.centeredArrival η d q + Y.Q r := by
    rw [Path.centeredArrival_append,Path.centeredArrival_append,left_score,right_score,
      inner_score d q ω η hγ] at he
    change Z ≤ value (toCut X l) s u S d q ω + γ.centeredArrival η d q +
      value (fromCut X r) w t S d q ω
    unfold Z
    linarith only [he,prefix_le d q ω hx h₁,suffix_le d q ω hy h₂]
  have heq := le_antisymm hle (middle_score_le d q ω η hS hi' hj' hi hj γ hγ)
  refine ⟨hi',hj',innerHit_iff.mpr ⟨l,hi,r,hj,γ,fun z hz => ⟨hγ hz,h₃ hz⟩,?_,?_⟩⟩
  · exact heq ▸ hE
  · intro i' hi'' j' hj'' τ hτ
    exact (middle_score_le d q ω η hS hi' hj' hi'' hj'' τ hτ).trans hle

end LPP.Comparison
