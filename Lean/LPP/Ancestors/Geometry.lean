module

public import LPP.Ancestors.Count
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Extreme output stations control all the backward paths -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail

variable {I : Finset ℤ} {r T : ℤ} {v c W B z : ℝ} {s : State}

theorem card_le (hi : I.Nonempty) (hw : 0 < W)
    (h : ∀ i ∈ I, |x v c W (site i T)| ≤ B) :
    (I.card:ℝ) ≤ 2*B*W + 1 := by
  let a := I.min' hi
  let b := I.max' hi
  have hab : a ≤ b := I.min'_le _ (I.max'_mem hi)
  have hh : I ⊆ Finset.Icc a b := fun i hi' =>
    Finset.mem_Icc.mpr ⟨I.min'_le i hi',I.le_max' i hi'⟩
  have hb (i : ℤ) (h' : i ∈ I) : |(i:ℝ) - v*T-c| ≤ B*W := by
    have h'' := h i h'
    rw [x,layer_site,abs_div,abs_of_pos hw,div_le_iff₀ hw] at h''
    exact h''
  refine (Nat.cast_le.mpr (Finset.card_le_card hh)).trans ?_
  rw [Int.card_Icc,← Int.cast_natCast,Int.toNat_of_nonneg (by omega),
    Int.cast_sub,Int.cast_add,Int.cast_one]
  linarith only [(abs_le.mp (hb a (I.min'_mem hi))).1,(abs_le.mp (hb b (I.max'_mem hi))).2]

theorem track_bound {b : Site} (hw : 0 < W)
    (h : Tracks s b T v (z*W)) (hx : |x v c W b| ≤ B)
    (t : ℤ) (ht : t ≤ layer b) (ht' : layer b-t ≤ T) :
    |x v c W (back s b t)| ≤ B+z := by
  have he := h t ht ht'
  have hd : |x v c W (back s b t)-x v c W b| ≤ z := by
    rw [x,x,layer_back s ht,← sub_div,abs_div,abs_of_pos hw,div_le_iff₀ hw]
    convert he using 2
    ring
  exact (abs_le.mpr (by
    constructor <;> linarith only [(abs_le.mp hd).1,(abs_le.mp hd).2,
      (abs_le.mp hx).1,(abs_le.mp hx).2]))

theorem track_extremes (hi : I.Nonempty) (hw : 0 < W)
    (h : ∀ i ∈ I, |x v c W (site i (r+T))| ≤ B)
    (h₁ : Tracks s (site (I.min' hi) (r+T)) T v (z*W))
    (h₂ : Tracks s (site (I.max' hi) (r+T)) T v (z*W)) :
    ∀ i ∈ I, ∀ t : ℤ, r ≤ t → t ≤ r+T →
      |x v c W (back s (site i (r+T)) t)| ≤ B+z := by
  intro i hi' t ht hu
  have hl (j : ℤ) : t ≤ layer (site j (r+T)) := by rwa [layer_site]
  have hh (j : ℤ) : layer (site j (r+T))-t ≤ T := by rw [layer_site]; omega
  have hs (i j : ℤ) (hij : i ≤ j) :
      x v c W (back s (site i (r+T)) t) ≤ x v c W (back s (site j (r+T)) t) := by
    have hb := back_order (a := site i (r+T)) (b := site j (r+T)) s
      (by rw [layer_site,layer_site]) hij t
    rw [x,x,layer_back s (hl i),layer_back s (hl j)]
    exact div_le_div_of_nonneg_right
      (sub_le_sub (sub_le_sub (Int.cast_le.mpr hb) le_rfl) le_rfl) hw.le
  have hleft := track_bound hw h₁ (h _ (I.min'_mem hi)) t (hl _) (hh _)
  have hright := track_bound hw h₂ (h _ (I.max'_mem hi)) t (hl _) (hh _)
  exact abs_le.mpr ⟨(abs_le.mp hleft).1.trans (hs _ _ (I.min'_le i hi')),
    (hs _ _ (I.le_max' i hi')).trans (abs_le.mp hright).2⟩

end LPP.Ancestors
