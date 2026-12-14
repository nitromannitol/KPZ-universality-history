module

public import LPP.Growth.Decompose
public import LPP.Growth.WeightedBasic

/-! # Computing products of successive exponential block maxima -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Growth
open LowerTail

variable {m n : ℤ} {w : ℕ} {ξ : ℝ}

theorem block_congr_rows (hm : 0 < m) (w : ℕ) (j : ℤ) (p q ξ : ℝ) (l : ℤ)
    {ω η : Site → ℝ} (he : ∀ v : Site, 0 ≤ v.2 → v.2 < m → ω v = η v) :
    block hm w j p q ξ l ω = block hm w j p q ξ l η := by
  unfold block
  simp_rw [endpointValue_congr_rows (ω := ω) (η := η) p q hm _ he]

theorem block_join_le (hm : 0 < m) (hn : 0 < n) (hw : 0 < w)
    (j k : ℤ) (p q : ℝ) (hξ : 0 ≤ ξ) (l : ℤ) (ω η : Site → ℝ) :
    block (add_pos hm hn) w (j+k) p q ξ l (joinRows m (ω,η)) ≤
      ⨆ i : ℤ, block hm w j p q ξ i ω *
        block hn w k p q ξ (l-i) (translate (j+i*w,m) η) := by
  apply (block_le hm hn hw j k p q hξ l _).trans
  refine iSup_mono fun i => le_of_eq (congrArg₂ (· * ·) ?_ ?_)
  · apply block_congr_rows
    exact fun _ _ hv => ite_eq_left hv
  · apply block_congr_rows
    intro v hv _
    unfold translate joinRows
    exact ite_eq_right (by simp only [Prod.snd_add]; omega)

def twoBlocks (hm : 0 < m) (hn : 0 < n) (w : ℕ) (j k : ℤ) (p q ξ : ℝ) (l i : ℤ)
    (z : (Site → ℝ) × (Site → ℝ)) : ℝ≥0∞ :=
  block hm w j p q ξ i z.1 * block hn w k p q ξ (l-i) (translate (j+i*w,m) z.2)

theorem measurable_twoBlocks (hm : 0 < m) (hn : 0 < n) (w : ℕ) (j k : ℤ)
    (p q ξ : ℝ) (l i : ℤ) : Measurable (twoBlocks hm hn w j k p q ξ l i) := by
  have ht : Measurable (translate (j+i*w,m)) := by unfold translate; fun_prop
  exact ((measurable_block hm w j p q ξ i).comp measurable_fst).mul
    ((measurable_block hn w k p q ξ (l-i)).comp (ht.comp measurable_snd))

theorem lintegral_twoBlocks (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hm : 0 < m) (hn : 0 < n) (w : ℕ) (j k : ℤ) (p q ξ : ℝ) (l i : ℤ) :
    (∫⁻ z, twoBlocks hm hn w j k p q ξ l i z ∂(iid μ).prod (iid μ)) =
      blockMass μ hm w j p q ξ i * blockMass μ hn w k p q ξ (l-i) := by
  have h := iid_translate μ (j+i*w,m)
  have hu := measurable_block hn w k p q ξ (l-i)
  have he := lintegral_map (μ := iid μ) hu h.measurable
  rw [h.map_eq] at he
  unfold twoBlocks blockMass
  rw [lintegral_prod_mul (f := block hm w j p q ξ i)
    (g := fun η => block hn w k p q ξ (l-i) (translate (j+i*w,m) η))
    (measurable_block ..).aemeasurable (hu.comp h.measurable).aemeasurable,← he]

theorem blockMass_add_le (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hm : 0 < m) (hn : 0 < n) (hw : 0 < w)
    (j k : ℤ) (p q : ℝ) (hξ : 0 ≤ ξ) (l : ℤ) :
    blockMass μ (add_pos hm hn) w (j+k) p q ξ l ≤
      ∑' i : ℤ, blockMass μ hm w j p q ξ i * blockMass μ hn w k p q ξ (l-i) := by
  let P := (iid μ).prod (iid μ)
  have h := joinRows_preserving μ m
  have he := lintegral_map (μ := P)
    (measurable_block (add_pos hm hn) w (j+k) p q ξ l) h.measurable
  rw [h.map_eq] at he
  refine he.le.trans (le_trans (b := ∫⁻ z, ∑' i : ℤ, twoBlocks hm hn w j k p q ξ l i z ∂P) ?_ ?_)
  · refine lintegral_mono fun z => (block_join_le hm hn hw j k p q hξ l z.1 z.2).trans ?_
    exact iSup_le fun i => le_tsum (fun b => twoBlocks hm hn w j k p q ξ l b z) i
  · rw [lintegral_tsum (fun i => (measurable_twoBlocks hm hn w j k p q ξ l i).aemeasurable)]
    exact le_of_eq (tsum_congr fun i => lintegral_twoBlocks μ hm hn w j k p q ξ l i)

end LPP.Growth
