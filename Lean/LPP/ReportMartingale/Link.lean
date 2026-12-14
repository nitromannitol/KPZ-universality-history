module

public import LPP.ReportMartingale.Earlier
import Mathlib.Tactic.Linarith

/-! # Building the finer-report test from the actual array -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p D R θ K ℓ L γ₀ C B A β U ε : ℝ}
  {P Q : Finset ℕ} {n k J l j i m : ℕ} {d : Controls}
  {f : Frame} {H : ℕ → Cell → Set ArrayEnv} {E : Set Data}

theorem box_ordered (hμ : ConditionB μ) (hp : (∫ x,x ∂μ) < p)
    (hh : Hierarchy μ p P Q J l j D R θ) (hi : i+m < P.card) (hj : 0 < j)
    (hm : 0 < m) (hr : i ∉ discarded (W μ p ∘ level P) j D P.card)
    (hB : 4*(2:ℝ)^l+10 ≤ B) (hs : 0 ≤ BoundaryData.bound C γ₀ (oldRadius l L))
    (hcost : F μ p (level P (i-j)) / F μ p (level P i) ≤
      A * (radius (W μ p ∘ level P) j D i)^β)
    (hf : f.Good) (hd : d.Fits f (level P i)) :
    let G := ordered μ p P J l j D R (velocity μ p)
    let Z := grids μ p P J l j D R (velocity μ p)
    let X := oldTest μ p K ℓ L γ₀ C J l B n k
    Finer.Match μ p Z (level P i) f →
    2*(G (i+m)).T ≤ f.a → (G (i+m)).D*(G (i+m)).W ≤ ((G i).W:ℝ)/2 →
    Finer.Output μ (-startAge n K) k f ((BoundaryData.bound C γ₀ (oldRadius l L)*A)*(G i).D^β)
      ε U (H (level P i) f.c) E →
    BoxTest μ (G 0) (G i) (G (i+m)) n k K ℓ U f.c
      (eligible (G 0) n k K P j X (current Z k Finset.univ (d.events μ p Z H)) i) E := by
  intro G Z X hfit ht hw ho
  have hi' : i < P.card := by omega
  have hg : f.g = G i := hfit.grid
  have hn := hh.nested_at (velocity μ p) hi (show i < i+m by omega)
  have hn' : (G (i+m)).Nested f.g := hg.symm ▸ hn
  rw [← hg] at hw ho ⊢
  refine BoxTest.of_output hf (hh.valid_at _ hi) hn' ht hw ho ?_
  intro σ hσ hcell
  obtain ⟨hnf,hold,hcur⟩ := hσ
  rw [seen_cell hnf] at hcell
  have hcell' : (Z (level P i)).locate (chosen k σ) = f.c := hfit.grid ▸ hcell
  obtain ⟨h₁,h₂,h₃⟩ := d.apply_current hf hfit hd hcell' hcur
  have hprev := previous_valid hh (level_mem (show i-j < P.card by omega)) hB
  have hnest := previous_nested hh hi' hj hr hB
  change (G i).Nested _ at hnest
  rw [← hg] at hnest
  refine ⟨source_previous hμ hp hf hprev hnest hcell hfit.slope hfit.price
    (hold (retained hi' hr).1) (by rw [hfit.cost]; exact F_pos hμ hp _) hs ?_ h₁ h₂,h₃⟩
  rw [hfit.cost,hg]
  change _ ≤ A*(radii (W μ p) P j D R (level P i))^β
  rw [radii_level hi']
  exact hcost

end LPP.ReportMartingale
