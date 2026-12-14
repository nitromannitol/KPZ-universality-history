module

public import LPP.BoundaryTest.Basic

/-! # Passing the old test on actual samples, without loss at random bins -/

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

open ReportMarks (represents_actual)
variable {p : Grid} {K : ℝ} {n : ℕ}

/-- The condition before hiding the box. -/
def actualGood (μ : Measure ℝ) (t₀ : ℤ) (k : ℕ) (g : Grid) (d b A L D ℓ : ℝ)
    (x : Experiment) (o : Source) (σ : State) :=
  let sel := selected x (point o)
  let z := actual t₀ σ
  let j := index ℓ (response μ sel z t₀ k)
  Good μ sel z t₀ k g (g.locate (point o)) d b A L D (j*ℓ) ℓ

theorem inside (hg : g.Valid) (hl : t₀ < g.bottom c) (hu : g.top c < 0) :
    Inside t₀ g c := by
  intro o ho
  have hm := hg.mem_sites.mp ho
  exact ⟨hl.trans (hg.cell_after_bottom hm),((hg.cell_before_top hm).trans hu).le⟩

theorem ordinary (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hg : g.Valid) (hℓ : 0 < ℓ)
    (t₀ : ℤ) (p : Grid) (n k : ℕ) (K d b A L D : ℝ) :
    ∀ᵐ σ ∂(ν : Measure State), ∀ o : Source, SeparationLaw.meeting k o σ → kept p n K o →
      t₀ < g.bottom (g.locate (point o)) → g.top (g.locate (point o)) < 0 →
      actualGood μ t₀ k g d b A L D ℓ .ordinary o σ →
      observe t₀ g (usual t₀ p n k K ℓ σ) ∈ test μ t₀ k g d b A L D ℓ := by
  refine ae_all_iff.mpr fun o => ?_
  by_cases hl : t₀ < g.bottom (g.locate (point o))
  case neg => exact Eventually.of_forall fun _ _ _ h => (hl h).elim
  by_cases hu : g.top (g.locate (point o)) < 0
  case neg => exact Eventually.of_forall fun _ _ _ _ h => (hu h).elim
  have hc := inside hg hl hu
  have ho := hg.mem_sites.mpr (g.mem_locate (point o))
  have ht : t₀ ≤ 0 := (hc _ ho).1.le.trans (hc _ ho).2
  filter_upwards [hν.localRule,ae_all_iff.mpr fun j : ℤ =>
    Old.ordinary_pass hμ hν hv hlim (measurableSet_bin ℓ j) hc
      (local_conditions hg hl hu μ k j d b A L D ℓ) k] with σ hs h hm hk _ _ ha
  rw [observe_kept hm hk]
  let j := index ℓ (H 0 σ 0-H 0 σ k)
  refine ⟨rfl,hg,hl,hu,h j o ho hm ((mem_bin hℓ _).mpr rfl) ?_⟩
  have he : response μ (selected .ordinary (point o)) (actual t₀ σ) t₀ k =
      H 0 σ 0-H 0 σ k := (represents_actual t₀ σ).ordinaryDiff_eq hs ht k
  simpa only [actualGood,he,conditions,mem_ofPred,j] using ha

theorem displaced (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hg : g.Valid) (hℓ : 0 < ℓ) (t₀ : ℤ) (k : ℕ) (d b A L D : ℝ) :
    ∀ᵐ r ∂SeparationLaw.displaced μ ν k,
      t₀ < g.bottom (g.locate (point r.1)) → g.top (g.locate (point r.1)) < 0 →
      actualGood μ t₀ k g d b A L D ℓ .displaced r.1 r.2 →
      observe t₀ g (shifted μ t₀ k ℓ r) ∈ test μ t₀ k g d b A L D ℓ := by
  filter_upwards [SeparationLaw.transfer_ae μ ν k hν.localRule,
    ae_all_iff.mpr fun c : Cell =>
      ae_all_iff.mpr fun hl : t₀ < g.bottom c =>
      ae_all_iff.mpr fun hu : g.top c < 0 =>
      ae_all_iff.mpr fun j : ℤ =>
        Old.displaced_pass hμ hν hv hlim (measurableSet_bin ℓ j) (inside hg hl hu)
          (local_conditions hg hl hu μ k j d b A L D ℓ) k] with r hs h hl hu ha
  rw [observe_shifted]
  let j := index ℓ (SeparationLaw.observed μ r 0-SeparationLaw.observed μ r k)
  have ho := hg.mem_sites.mpr (g.mem_locate (point r.1))
  have ht := (inside hg hl hu _ ho).1
  rw [SeparationLaw.layer_point] at ht
  refine ⟨rfl,hg,hl,hu,h _ hl hu j ho ((mem_bin hℓ _).mpr rfl) ?_⟩
  have he : response μ (selected .displaced (point r.1)) (actual t₀ r.2) t₀ k =
      SeparationLaw.observed μ r 0-SeparationLaw.observed μ r k :=
    (represents_actual t₀ r.2).markedDiff_eq hs μ k ht
  simpa only [actualGood,he,conditions,mem_ofPred,j] using ha

end LPP.BoundaryTest
