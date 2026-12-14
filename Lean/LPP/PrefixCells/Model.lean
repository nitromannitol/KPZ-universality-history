module

public import LPP.PrefixCells.Overlap
public import LPP.PrefixCells.Typical
public import LPP.ReportRatio.Basic
import Mathlib.Tactic.Linarith

/-! # Report-level forms of the cell tests -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical ENNReal

namespace LPP.PrefixCells
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open PrefixTests PrefixFrequency
open TerminalRoute (top fresh)
open Refinements (View)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {r : Targets.Frame}
    {ρ m L σ a C ℓ : ℝ} {G₀ G₁ G₂ : Set ArrayEnv}
    {E : Cell → Set ArrayEnv} {c : Cell} {V W : View} {j k : ℤ} {g : Grid}

open Reports ReportLaw ReportRatio RewardTrial

variable {x : Model μ} {y y' : Report}

theorem typical_model (x : Model μ) (g : Grid) :
    (∀ᵐ y ∂x.P g, y ∈ typicalReport μ x.t₀ g) ∧
    (∀ᵐ y ∂x.Q g, y ∈ typicalReport μ x.t₀ g) := by
  obtain ⟨h₁,h₂⟩ := typical_both x.hμ x.r.law x.r.interior x.r.limit x.t₀
    (fun _ => g) x.root x.n x.k x.K x.ℓ
  have hm := measurableSet_typicalReport μ x.t₀ g
  exact ⟨(ae_map_iff (x.measurable_obs g).aemeasurable hm).mpr (h₁.mono fun _ ha => ha 0),
    (ae_map_iff (x.measurable_alt g).aemeasurable hm).mpr (h₂.mono fun _ ha => ha 0)⟩

/-- All four tests are read from a single observation at this grid. -/
def goodReport (x : Model μ) (p : Plan) (L : ℝ) (E : Cell → Set ArrayEnv) : Set Report :=
  BoundaryTest.test μ x.t₀ x.k p.f.g p.f.d p.f.b p.f.A L p.B₀ x.ℓ ∩
    {y | y.2.2 ∈ E y.1.2.1} ∩ {y | y.2.2 ∈ central μ (p.move y.1.2.1)} ∩
      typicalReport μ x.t₀ p.f.g

theorem report_passed (h : y ∈ goodReport x p L E) :
    Passed μ p L x.ℓ E (x.view y) y.1.2.2 := by
  obtain ⟨⟨⟨hb,he⟩,hc⟩,ht⟩ := h
  have hf := hb.1
  refine ⟨rfl,?_,he,hc,ht hf⟩
  rcases y with ⟨⟨b,c,j⟩,z⟩
  change b = false at hf
  subst b
  exact hb

theorem measurableSet_central (μ : Measure ℝ) [IsProbabilityMeasure μ] (hp : p.Sized) :
    MeasurableSet (central μ p) := by
  have hh (s t : ℤ) : Reads (layers s t) (straight μ p s t) := TestPieces.reads_regular ..
  exact ((reads_tolerable μ _ _ (hh _ _)).1.inter
    (reads_tolerable μ _ _ (hh _ _)).1).inter (reads_tolerable μ _ _ (reads_middle μ hp)).1

theorem measurableSet_goodReport (h : ∀ c, Offer μ (p.move c) L ρ m a (E c)) (x : Model μ) :
    MeasurableSet (goodReport x p L E) := by
  have hm (G : Cell → Set ArrayEnv) (hG : ∀ c, MeasurableSet (G c)) :
      MeasurableSet {y : Report | y.2.2 ∈ G y.1.2.1} := by
    rw [measurableSet_setOfPred]
    apply measurable_from_prod_countable_right
    rintro ⟨_,c,_⟩
    exact measurableSet_setOfPred.mp ((hG c).preimage measurable_snd)
  exact (((BoundaryTest.measurableSet_test x.hμ ..).inter
    (hm E (fun c => (h c).reads.1))).inter
    (hm (fun c => central μ (p.move c)) (fun c => measurableSet_central μ (h c).size))).inter
    (measurableSet_typicalReport ..)

theorem Coherent.measurableSet_goodReport (h : Coherent μ p L ρ m a E) (x : Model μ) :
    MeasurableSet (goodReport x p L E) :=
  PrefixCells.measurableSet_goodReport h.offer x

end LPP.PrefixCells
