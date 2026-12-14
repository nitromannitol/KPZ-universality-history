module

public import LPP.Priced.StripBasic
import Mathlib.Tactic.Linarith

/-! # Measurability of the strip maximum and splitting an optimizing path -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity

variable {s m t i j : ℤ} {ω η : ArrayEnv}

theorem K_of_layers (d q : ℝ) (h : site i s ≤ site j t)
    (he : ∀ a ∈ layers s t, ω a = η a) : K ω d q h = K η d q h := by
  apply K_congr h
  intro π
  rw [Path.centeredArrival,Path.centeredArrival,arrival_sum,arrival_sum]
  congr 2
  refine Finset.sum_congr rfl fun a ha => he _ ?_
  simpa only [layers,mem_ofPred_eq,layer_site,mem_Ioc,Finset.mem_Ioc] using ha

namespace Prices

variable (D : Prices) (s m t : ℤ) (S : Finset ℤ) (d q A : ℝ)

theorem measurable_leftValue (y : ℤ) :
    Measurable (fun ω => D.leftValue s m d q ω y) := by
  refine measurable_best (f := fun ω => fun i => if h : site i s ≤ site y m then D.P i + K ω d q h else 0)
    (S := fun _ => D.leftList s m y) measurable_const ?_
  intro i
  by_cases h : site i s ≤ site y m
  · simp only [dite_eq_left h]
    exact measurable_const.add (measurable_K d q h)
  · simp only [dite_eq_right h]
    exact measurable_const

theorem measurable_rightValue (y : ℤ) :
    Measurable (fun ω => D.rightValue m t d q ω y) := by
  refine measurable_best (f := fun ω => fun j => if h : site y m ≤ site j t then K ω d q h + D.Q j else 0)
    (S := fun _ => D.rightList m t y) measurable_const ?_
  intro j
  by_cases h : site y m ≤ site j t
  · simp only [dite_eq_left h]
    exact (measurable_K d q h).add measurable_const
  · simp only [dite_eq_right h]
    exact measurable_const

theorem measurable_stripV : Measurable (D.stripV s m t S d q) :=
  measurable_best (f := fun ω => fun y => D.leftValue s m d q ω y + D.rightValue m t d q ω y)
    (S := fun _ => D.eligible s m t S) measurable_const fun y =>
    (D.measurable_leftValue s m d q y).add (D.measurable_rightValue m t d q y)

theorem measurableSet_stripHit {E : Set ℝ} (hE : MeasurableSet E) :
    MeasurableSet (D.stripHit s m t S d q A E) := by
  have h : Measurable (D.stripYreal s m t S d q A) :=
    ((D.measurable_stripV s m t S d q).sub measurable_const).div_const A
  exact (measurableSet_setOfPred.mpr measurable_const).inter (hE.preimage h)

variable {D s m t S}

theorem left_congr (he : ∀ a ∈ layers s m, ω a = η a) (y : ℤ) :
    D.leftValue s m d q ω y = D.leftValue s m d q η y := by
  unfold leftValue
  congr 1
  ext i
  split
  · rename_i h
    rw [K_of_layers d q h he]
  · rfl

theorem right_congr (he : ∀ a ∈ layers m t, ω a = η a) (y : ℤ) :
    D.rightValue m t d q ω y = D.rightValue m t d q η y := by
  unfold rightValue
  congr 1
  ext j
  split
  · rename_i h
    rw [K_of_layers d q h he]
  · rfl

/-- A geodesic attaining the full maximum crosses some strip.
At that strip the two separate maxima add up to the full value. -/
theorem hit_subset_strips (hs : s ≤ m) (ht : m ≤ t) (S : ℤ → Finset ℤ)
    (hS : ∀ y, ∃ l, y ∈ S l) (E : Set ℝ) :
    D.hit s t d q A E ⊆ ⋃ l, D.stripHit s m t (S l) d q A E := by
  rintro ω ⟨hf,he⟩
  obtain ⟨i,hi,j,hj,π,_,hp⟩ := path_attained d q ω hf
  obtain ⟨l,hl⟩ := hS (station π m)
  obtain ⟨α,β,hπ⟩ := visits_station π (by simpa using hs) (by simpa using ht)
  have hy : station π m ∈ D.eligible s m t (S l) := mem_eligible.mpr
    ⟨hl,⟨i,Finset.mem_filter.mpr ⟨hi,α.le⟩⟩,⟨j,Finset.mem_filter.mpr ⟨hj,β.le⟩⟩⟩
  have hn : (D.eligible s m t (S l)).Nonempty := ⟨_,hy⟩
  have hv : D.stripV s m t (S l) d q ω = D.Vreal s t d q ω := by
    apply le_antisymm (stripV_le d q ω hn)
    rw [hπ,Path.centeredArrival_append] at hp
    linarith only [hp, centeredArrival_le_K ω d q α,centeredArrival_le_K ω d q β,
      left_le d q ω hi α.le,right_le d q ω hj β.le,middle_le d q ω hy]
  refine mem_iUnion.mpr ⟨l,hn,?_⟩
  rw [stripYreal,hv]
  exact he

end Prices
end LPP.Priced
