module

public import LPP.ReportMartingale.Refill
public import LPP.Finer.Output

/-! # Using the finer-report geometric tests in the probability estimate -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportMarks ReportAges InnerBox

/-- Per-cell data for the ordinary estimate. T may impose extra tests and
may even be empty for a discarded level. -/
structure BoxTest (μ : Measure ℝ) [IsProbabilityMeasure μ] (p g g' : Grid)
    (n k : ℕ) (K ℓ C : ℝ) (c : Cell) (T : Set State) (E : Set Data) : Prop where
  fresh : ∀ j, FreshBound μ (-startAge n K) g c (ENNReal.ofReal C * ENNReal.ofReal ℓ)
    (inBin (-startAge n K) k ℓ E j)
  transfer : ∀ σ ∈ T, (seen p g n k K ℓ σ).1.2.1 = c →
    ∀ d, g'.ancestor g d = c → ∀ a ∈ g'.cell d, ∀ y z : Data, Same (-startAge n K) y z →
    EqOn (actual (-startAge n K) σ).2 y.2 (g'.box d)ᶜ →
    meeting (-startAge n K) k a y → z ∈ E

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {K ℓ C : ℝ} {p g g' : Grid}
  {n k : ℕ} {T : Set State} {E : Set Data}

theorem BoxTest.empty (μ : Measure ℝ) [IsProbabilityMeasure μ] (p g g' : Grid)
    (n k : ℕ) (K ℓ C : ℝ) (c : Cell) : BoxTest μ p g g' n k K ℓ C c ∅ ∅ where
  fresh j := by
    simp only [inBin,empty_inter]
    exact ⟨MeasurableSet.empty,fun _ _ _ _ => Iff.rfl,fun z => by simp⟩
  transfer _ h := h.elim

theorem BoxTest.of_output {f : Frame} {B ε : ℝ} {H : Set BlockDensity.ArrayEnv}
    (hf : f.Good) (hg' : g'.Valid) (hn : g'.Nested f.g)
    (ht : 2*g'.T ≤ f.a) (hw : g'.D*g'.W ≤ (f.g.W:ℝ)/2)
    (ho : Finer.Output μ (-startAge n K) k f B ε C H E)
    (hs : ∀ σ ∈ T, (seen p f.g n k K ℓ σ).1.2.1 = f.c →
      Finer.Source μ (actual (-startAge n K) σ) (-startAge n K) k f B ∧
        (actual (-startAge n K) σ).2 ∈ H) :
    BoxTest μ p f.g g' n k K ℓ C f.c T E where
  fresh := ho.fresh ℓ
  transfer := by
    intro σ hσ hsc d hd a ha y z hsame he hm
    obtain ⟨hb,hc⟩ := Finer.nested_small hf hg' hn hd ht hw
    obtain ⟨h₁,h₂⟩ := hs σ hσ hsc
    exact (ho.reads _ _ hsame).mp (ho.transfer _ _ h₁ h₂
      (he.mono (compl_subset_compl.mpr hb)) _ (hc ha) hm)

end LPP.ReportMartingale
