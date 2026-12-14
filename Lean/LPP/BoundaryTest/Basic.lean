module

public import LPP.Old.Transfer
public import LPP.Reports.Laws
public import LPP.BoundaryData.Proposition

/-! # The old boundary test on reports -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Classical
namespace LPP.BoundaryTest
open Profile Stationary ReportGrid ReportLaw ReportAges Reports BoundaryData
open SeparationLaw (Source Sample point)
open ReportMarks (Data)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ j : ℤ} {k : ℕ} {v d b A L D ℓ : ℝ}

def selected : Experiment → Site → Option Site
  | .ordinary, _ => none
  | .displaced, o => some o

def conditions (μ : Measure ℝ) (t₀ : ℤ) (k : ℕ) (g : Grid) (c : Cell) (j : ℤ)
    (d b A L D ℓ : ℝ) : Old.Conditions :=
  fun x o => {z | Good μ (selected x o) z t₀ k g c d b A L D (j*ℓ) ℓ}

theorem local_conditions (hg : g.Valid) (hl : t₀ < g.bottom c) (hu : g.top c < 0)
    (μ : Measure ℝ) (k : ℕ) (j : ℤ) (d b A L D ℓ : ℝ) :
    Old.Local t₀ (conditions μ t₀ k g c j d b A L D ℓ) :=
  ⟨fun _ _ => measurableSet_good ..,fun _ _ _ _ h => good_congr hg hl.le hu.le h⟩

/-- The flag, the reported cell and bin, and the exterior suffice. -/
def test (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (k : ℕ)
    (g : Grid) (d b A L D ℓ : ℝ) : Set Report :=
  {y | y.1.1 = false ∧ g.Valid ∧ t₀ < g.bottom y.1.2.1 ∧ g.top y.1.2.1 < 0 ∧
    y.2 ∈ Old.Test μ t₀ k (bin ℓ y.1.2.2) g y.1.2.1
      (conditions μ t₀ k g y.1.2.1 y.1.2.2 d b A L D ℓ)}

theorem measurableSet_test (hμ : ConditionB μ) (t₀ : ℤ) (k : ℕ)
    (g : Grid) (d b A L D ℓ : ℝ) :
    MeasurableSet (test μ t₀ k g d b A L D ℓ) := by
  unfold test
  rw [measurableSet_setOfPred]
  apply measurable_from_prod_countable_right
  rintro ⟨f,c,j⟩
  apply measurableSet_setOfPred.mp
  by_cases hg : g.Valid
  · by_cases hl : t₀ < g.bottom c
    · by_cases hu : g.top c < 0
      · have hm := Old.measurableSet_test hμ (measurableSet_bin ℓ j)
          (local_conditions hg hl hu μ k j d b A L D ℓ) g c k
        cases f
        · simp only [hg,hl,hu,true_and]
          exact hm
        simp
      simp [hu]
    simp [hl]
  simp [hg]

theorem measurableSet_preimage (hμ : ConditionB μ) (t₀ : ℤ) (k : ℕ)
    (g : Grid) (d b A L D ℓ : ℝ) {Ω : Type*} (w : Ω → Raw) :
    MeasurableSet[information t₀ w g]
      ((observe t₀ g ∘ w) ⁻¹' test μ t₀ k g d b A L D ℓ) :=
  ⟨_,measurableSet_test hμ ..,rfl⟩

/-- The old realization may be used existentially with the measured
external data and any fresh filling, without choosing one measurably. -/
theorem exists_old {z : Data}
    (h : ((false,c,j),z) ∈ test μ t₀ k g d b A L D ℓ) :
    ∃ x : Experiment, ∃ o ∈ g.sites c, ∃ w : Data,
      Good μ (selected x o) w t₀ k g c d b A L D (j*ℓ) ℓ ∧
      0 < payoff μ t₀ k (bin ℓ j) x o w ∧
      ∀ η, Replacement g c w (ReportMarks.resample (g.box c) z η) := by
  obtain ⟨x,o,ho,η,hw,hx⟩ := Old.exists_filling h.2.2.2.2
  refine ⟨x,o,ho,_,hw,hx,fun ζ => ⟨rfl,?_⟩⟩
  intro a ha
  simp only [ReportMarks.resample,BlockDensity.splice,ha,↓reduceIte]

end LPP.BoundaryTest
