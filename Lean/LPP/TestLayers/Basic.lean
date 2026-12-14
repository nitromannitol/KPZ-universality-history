module

public import LPP.RewardTrial.Exterior
public import LPP.Reports.Data
public import LPP.Annulus.Worst
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Simultaneous tests on the old and the fresh array, p. 116 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Classical

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial ReportMarks Priced

/-- A failure is charged if it occurs on the original array or if its conditional
probability on the independent interior is above tolerance. -/
def fail (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site) (η : ℝ)
    (E : Set ArrayEnv) : Set ArrayEnv :=
  E ∪ (tolerable μ U η Eᶜ)ᶜ

def bad (S : Finset ℕ) (E : ℕ → Set ArrayEnv) (ω : ArrayEnv) : Finset ℕ :=
  S.filter fun i => ω ∈ E i

def many (S : Finset ℕ) (E : ℕ → Set ArrayEnv) (ξ : ℝ) : Set ArrayEnv :=
  {ω | ξ*S.card < ((bad S E ω).card:ℝ)}

def excess (μ : Measure ℝ) [IsProbabilityMeasure μ] (S : Finset ℕ) (U : ℕ → Set Site)
    (η ξ : ℝ) (E : ℕ → Set ArrayEnv) : Set ArrayEnv :=
  many S (fun i => fail μ (U i) η (E i)) ξ

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {D U : Set Site}
    {E : Set ArrayEnv} {η ξ : ℝ} {ω : ArrayEnv}

theorem reads_compl (he : Reads D E) : Reads D Eᶜ :=
  ⟨he.1.compl,fun _ _ h => not_congr (he.2 _ _ h)⟩

theorem reads_fail (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site)
    (η : ℝ) (he : Reads D E) : Reads D (fail μ U η E) := by
  have h := ((reads_tolerable μ U η (reads_compl he)).mono sdiff_subset)
  exact ⟨he.1.union h.1.compl,fun _ _ hh => or_congr (he.2 _ _ hh) (not_congr (h.2 _ _ hh))⟩

theorem not_fail :
    ω ∉ fail μ U η E ↔ ω ∉ E ∧ (iid μ).real (test U ω E) ≤ η := by
  simp [fail,tolerable]

theorem resample_expose {t₀ : ℤ} (he : Reads (layers t₀ 0) E) (z : Data) :
    test U (Reports.expose t₀ U z).2 E = test U z.2 E := by
  ext α
  exact he.2 _ _ fun a ha => (Reports.same_resample t₀ U z α).2 a ha.1 ha.2

theorem markov (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site)
    (hη : 0 < η) (he : MeasurableSet E) :
    (iid μ).real (fail μ U η E) ≤ (1 + 1/η)*(iid μ).real E := by
  let G := (tolerable μ U η Eᶜ)ᶜ
  have hr : Reads univ E := ⟨he,fun x y hh => by rw [show x = y from funext fun a => hh a trivial]⟩
  have hg : MeasurableSet G := (reads_tolerable μ U η (reads_compl hr)).1.compl
  have hm := splice_preserving μ U
  have h : ENNReal.ofReal η * iid μ G ≤ iid μ E := by
    calc
      _ = ∫⁻ ω, G.indicator (fun _ => ENNReal.ofReal η) ω ∂iid μ := by
        rw [lintegral_indicator hg,setLIntegral_const]
      _ ≤ ∫⁻ ω, iid μ (test U ω E) ∂iid μ := by
        refine lintegral_mono fun ω => ?_
        by_cases hw : ω ∈ G
        · rw [indicator_of_mem hw]
          have hlt : η ≤ (iid μ).real (test U ω E) := by
            simp only [G,tolerable,compl_compl,mem_compl_iff,mem_ofPred_eq] at hw
            exact (lt_of_not_ge hw).le
          exact (ENNReal.ofReal_le_ofReal hlt).trans_eq (ofReal_measureReal (measure_ne_top _ _))
        rw [indicator_of_notMem hw]
        exact bot_le
      _ = (iid μ).prod (iid μ) (splice U ⁻¹' E) :=
        (Measure.prod_apply (he.preimage hm.measurable)).symm
      _ = _ := hm.measure_preimage he.nullMeasurableSet
  have h' := ENNReal.toReal_mono (measure_ne_top _ _) h
  rw [ENNReal.toReal_mul,ENNReal.toReal_ofReal hη.le] at h'
  have hs : (iid μ).real G ≤ (iid μ).real E / η := (le_div_iff₀' hη).mpr h'
  refine (measureReal_union_le E G).trans ((add_le_add le_rfl hs).trans_eq ?_)
  ring

theorem measurableSet_many {S : Finset ℕ} {E : ℕ → Set ArrayEnv}
    (he : ∀ i ∈ S, MeasurableSet (E i)) (ξ : ℝ) : MeasurableSet (many S E ξ) := by
  apply measurableSet_lt measurable_const
  have hh : (fun ω => ((bad S E ω).card:ℝ)) =
      fun ω => ∑ i ∈ S, if ω ∈ E i then (1:ℝ) else 0 := by
    ext ω
    simp [bad]
  rw [hh]
  exact Finset.measurable_fun_sum _ fun i hi =>
    Measurable.ite (he i hi) measurable_const measurable_const

theorem measurableSet_excess {S : Finset ℕ} {E : ℕ → Set ArrayEnv}
    (he : ∀ i ∈ S, MeasurableSet (E i)) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (U : ℕ → Set Site) (η ξ : ℝ) : MeasurableSet (excess μ S U η ξ E) := by
  apply measurableSet_many _ ξ
  exact fun i hi => (reads_fail μ (U i) η
    (show Reads univ (E i) from ⟨he i hi,fun x y hh =>
      by rw [show x = y from funext fun a => hh a trivial]⟩)).1

end LPP.TestLayers
