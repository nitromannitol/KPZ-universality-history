module

public import LPP.Growth.BlockLimit
public import LPP.Growth.Convolution
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Tail estimates for a split at a prescribed intermediate block -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Growth
open Contradiction LowerTail

variable (μ : Measure ℝ) [IsProbabilityMeasure μ]
  {m n : ℤ} {w : ℕ} {ξ δ : ℝ}

def pairTail (hm : 0 < m) (hn : 0 < n) (w : ℕ) (j k : ℤ)
    (p q ξ u : ℝ) (l i : ℤ) : ℝ≥0∞ :=
  (iid μ).prod (iid μ) {z | mass u < twoBlocks hm hn w j k p q ξ l i z}

theorem pairTail_le (hm : 0 < m) (hn : 0 < n) (w : ℕ) (j k : ℤ)
    (p q ξ u v : ℝ) (l i : ℤ) :
    pairTail μ hm hn w j k p q ξ (u+v) l i ≤
      iid μ {ω | mass u < block hm w j p q ξ i ω} +
      iid μ {ω | mass v < block hn w k p q ξ (l-i) ω} := by
  let A := {ω | mass u < block hm w j p q ξ i ω}
  let B := {ω | mass v < block hn w k p q ξ (l-i) ω}
  let f := translate (j+i*w,m)
  have ht := iid_translate μ (j+i*w,m)
  have hB : MeasurableSet B := measurableSet_lt measurable_const (measurable_block ..)
  have he : iid μ (f ⁻¹' B) = iid μ B := ht.measure_preimage hB.nullMeasurableSet
  unfold pairTail
  refine le_trans (measure_mono (t := (A ×ˢ univ) ∪ (univ ×ˢ (f ⁻¹' B))) ?_)
    ((measure_union_le _ _).trans ?_)
  · intro z hz
    change mass (u+v) < twoBlocks hm hn w j k p q ξ l i z at hz
    rw [mass_add] at hz
    by_contra h
    have ha : z.1 ∉ A := fun h' => h (Or.inl ⟨h',mem_univ _⟩)
    have hb : f z.2 ∉ B := fun h' => h (Or.inr ⟨mem_univ _,h'⟩)
    exact hz.not_ge (mul_le_mul' (not_lt.mp ha) (not_lt.mp hb))
  · rw [Measure.prod_prod,Measure.prod_prod,measure_univ,he,mul_one,one_mul]

theorem weighted_term (hm : 0 < m) (w : ℕ) (j : ℤ) (p q ξ δ : ℝ) (i : ℤ) :
    mass (δ*|(i:ℝ)|) * blockMass μ hm w j p q ξ i ≤ weightedMass μ hm w j p q ξ δ :=
  le_tsum (fun a : ℤ => mass (δ*|(a:ℝ)|) * blockMass μ hm w j p q ξ a) i

theorem pairTail_weighted (hm : 0 < m) (hn : 0 < n) (w : ℕ) (j k : ℤ)
    (p q ξ u : ℝ) (hδ : 0 ≤ δ) (l i : ℤ) :
    mass (2*u + δ*|(i:ℝ)|) * pairTail μ hm hn w j k p q ξ u l i ≤
      weightedMass μ hm w j p q (2*ξ) δ * weightedMass μ hn w k p q (2*ξ) δ := by
  have hp := block_markov (P := (iid μ).prod (iid μ))
    (measurable_twoBlocks hm hn w j k p q ξ l i) u
  have he (z) : (twoBlocks hm hn w j k p q ξ l i z)^2 =
      twoBlocks hm hn w j k p q (2*ξ) l i z := by
    simp only [twoBlocks,mul_pow,block_sq]
  simp_rw [he] at hp
  rw [lintegral_twoBlocks] at hp
  rw [add_comm (2*u),mass_add,mul_assoc]
  refine (mul_le_mul' le_rfl hp).trans ?_
  rw [← mul_assoc]
  refine mul_le_mul' (weighted_term ..) (le_trans ?_ (weighted_term μ hn w k p q (2*ξ) δ (l-i)))
  have hh := mass_mono (show 0 ≤ δ*|((l-i:ℤ):ℝ)| by positivity)
  simp only [mass,Real.exp_zero,ENNReal.ofReal_one] at hh
  exact le_mul_of_one_le_left zero_le hh

theorem block_tail_add (hm : 0 < m) (hn : 0 < n) (hw : 0 < w) (j k : ℤ)
    (p q : ℝ) (hξ : 0 ≤ ξ) (u : ℝ) (l : ℤ) :
    iid μ {ω | mass u < block (add_pos hm hn) w (j+k) p q ξ l ω} ≤
      ∑' i, pairTail μ hm hn w j k p q ξ u l i := by
  let A := {ω | mass u < block (add_pos hm hn) w (j+k) p q ξ l ω}
  have hA : MeasurableSet A := measurableSet_lt measurable_const (measurable_block ..)
  let E (i : ℤ) := {z | mass u < twoBlocks hm hn w j k p q ξ l i z}
  have hs : joinRows m ⁻¹' A ⊆ ⋃ i : ℤ, E i := by
    intro z hz
    exact mem_iUnion.mpr (lt_iSup_iff.mp (lt_of_lt_of_le hz
      (block_join_le hm hn hw j k p q hξ l z.1 z.2)))
  exact ((joinRows_preserving μ m).measure_preimage hA.nullMeasurableSet).symm.le.trans
    ((measure_mono hs).trans (measure_iUnion_le E))

end LPP.Growth
