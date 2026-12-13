module

public import LPP.Tube.FactorList
public import LPP.Tube.FactorPiece

/-!
# Expectation inequality for disjoint factors, p. 47

Strict superlevel events give the hypotheses of the factor construction.
For a list of families use `FactorFamily.mean_list_le`. The two-family
form below takes ordinary indexed collections as inputs.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set LPP.Disjoint
open scoped ENNReal

namespace LPP.Tube

/-- It suffices to check monotonicity, measurability and finite witnesses
for strict superlevels. -/
def Factor.ofSuperlevels (S : Finset Site) (f : (Site → ℝ) → ℝ≥0∞)
    (hu : ∀ x, IsUpperSet {ω | x < f ω})
    (hm : ∀ x, MeasurableSet {ω | x < f ω})
    (hw : ∀ x ω, x < f ω → Witness {η | x < f η} ω S) : Factor where
  sites := S
  value := f
  measurable := measurable_of_Ioi hm
  mono := by
    intro ω η h
    exact le_of_not_gt fun ht => (lt_irrefl (f η)) (hu (f η) h ht)
  congr := by
    intro ω η h
    exact le_antisymm (le_of_not_gt fun ht =>
      (lt_irrefl (f η)) (hw _ ω ht η (fun i hi => (h i hi).symm)))
      (le_of_not_gt fun ht => (lt_irrefl (f ω)) (hw _ η ht ω h))

variable {ι κ : Type*} [Countable ι] [Countable κ]

theorem FactorFamily.peak_ofIndexed (A : ι → Factor) (ω : Site → ℝ) :
    (ofIndexed A).peak ω = ⨆ i, (A i).value ω := by
  apply le_antisymm
  · refine peak_le ?_
    rintro _ ⟨i,rfl⟩
    exact le_iSup (fun j => (A j).value ω) i
  · exact iSup_le fun i => value_le_peak (A := ofIndexed A) (a := A i) ⟨i,rfl⟩ ω

theorem mean_sup_disjoint_le (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (A : ι → Factor) (B : κ → Factor) :
    (∫⁻ ω, ⨆ t : {ij : ι × κ // Disjoint (A ij.1).sites (B ij.2).sites},
      (A t.val.1).value ω * (B t.val.2).value ω ∂iid μ) ≤
    (∫⁻ ω, ⨆ i, (A i).value ω ∂iid μ) * (∫⁻ ω, ⨆ j, (B j).value ω ∂iid μ) := by
  simp_rw [← FactorFamily.peak_ofIndexed]
  refine le_trans ?_ (FactorFamily.mean_pair_le μ (.ofIndexed A) (.ofIndexed B))
  refine lintegral_mono fun ω => iSup_le fun t => ?_
  exact FactorFamily.value_le_peak (A := (.pair (.ofIndexed A) (.ofIndexed B)))
    (a := (A t.val.1).combine (B t.val.2))
    ⟨A t.val.1, ⟨_,rfl⟩, B t.val.2, ⟨_,rfl⟩, t.property, rfl⟩ ω

end LPP.Tube
