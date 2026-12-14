module

public import LPP.TightConnections.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Integer shifts along a characteristic -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.TightGrid

open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b v R Y : ℝ}
  {ω : Site → ℝ} {s t : ℤ} {N : ℕ} {a z : Site}

theorem station (hv : v ∈ Ioo (0:ℝ) 1) (ht : s < t) :
    ∃ i : ℤ, 0 ≤ i ∧ i ≤ t-s ∧ |(i:ℝ)-v*((t:ℝ)-s)| ≤ 1 := by
  let y := v*((t:ℝ)-s)
  have h : 0 < (t:ℝ)-s := sub_pos.mpr (Int.cast_lt.mpr ht)
  have hy : 0 ≤ y := (mul_pos hv.1 h).le
  refine ⟨⌊y⌋,Int.floor_nonneg.mpr hy,?_,?_⟩
  · apply Int.cast_le (R:=ℝ) |>.mp
    rw [Int.cast_sub]
    exact (Int.floor_le _).trans (mul_le_of_le_one_left h.le hv.2.le)
  change |(⌊y⌋:ℝ)-y| ≤ 1
  exact abs_le.mpr ⟨by linarith only [Int.lt_floor_add_one y],by linarith only [Int.floor_le y]⟩

theorem near_pos (hN : 0 < N) (hβ : 0 < β)
    (h : |((z.1:ℝ)-a.1) - v*((layer z:ℝ)-layer a)| ≤ 1) :
    |pos N v β z - pos N v β a| ≤ 1/(space N β) := by
  have hs := space_pos hN hβ
  rw [pos,pos,x,x,← sub_div,abs_div,abs_of_pos hs]
  apply div_le_div_of_nonneg_right _ hs.le
  convert h using 2
  ring

theorem Along.connect (h : Along N v α β d b R Y ω)
    (hN : 0 < N) (hβ : 0 < β) (hv : v ∈ Ioo (0:ℝ) 1) :
    Connect N v α β d b R Y ω := by
  constructor
  · intro a t ha ht hlt
    obtain ⟨i,hi,hi',he⟩ := station hv hlt
    let z := site (a.1+i) t
    have hz : layer z = t := layer_site _ _
    have hz' : a ≤ z := by
      have hh : site a.1 (layer a) ≤ site (a.1+i) t :=
        site_le_site_iff.mpr ⟨by omega,by omega⟩
      rwa [site_layer] at hh
    have ha' : |((z.1:ℝ)-a.1) - v*((layer z:ℝ)-layer a)| ≤ 1 := by
      rw [hz,show z.1 = a.1+i from rfl,Int.cast_add,add_sub_cancel_left]
      exact he
    refine ⟨z,hz,hz',near_pos hN hβ ha',?_⟩
    rw [← hz] at hlt ht ⊢
    exact h ha.1 ht (.inl ha.2) hlt hz' ha'
  · intro z t hz ht hlt
    obtain ⟨i,hi,hi',he⟩ := station hv hlt
    let a := site (z.1-i) t
    have ha : layer a = t := layer_site _ _
    have ha' : a ≤ z := by
      have hh : site (z.1-i) t ≤ site z.1 (layer z) :=
        site_le_site_iff.mpr ⟨by omega,by omega⟩
      rwa [site_layer] at hh
    have hz' : |((z.1:ℝ)-a.1) - v*((layer z:ℝ)-layer a)| ≤ 1 := by
      rw [ha,show a.1 = z.1-i from rfl,Int.cast_sub,sub_sub_cancel]
      exact he
    refine ⟨a,ha,ha',near_pos hN hβ hz',?_⟩
    rw [← ha] at hlt ht ⊢
    exact h ht hz.1 (.inr hz.2) hlt ha' hz'

end LPP.TightGrid
