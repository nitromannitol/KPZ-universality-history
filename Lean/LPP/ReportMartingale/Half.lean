module

public import LPP.ReportMartingale.Dense

/-! # The conditional half test from product estimates in the boxes -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportMarks ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v K ℓ : ℝ} {n k : ℕ} {p g : Grid} {b : ℝ≥0∞}
  {U : Cell → ℤ → Set Data}

theorem occupied_le (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hp : p.Valid) (hg : g.Valid)
    (hr : g.Refines p) (ht : 16*p.T ≤ (n:ℤ)) (hℓ : 0 < ℓ) (k : ℕ)
    (hu : ∀ c ∈ g.retainedBelow p (region n K), ∀ j, FreshBound μ (-startAge n K) g c b (U c j))
    {A : Set Report} (ha : MeasurableSet A) (hh : A ⊆ dense μ g n k K ℓ b) :
    2*(ν : Measure State) (seen p g n k K ℓ ⁻¹' A ∩ occupied p g n k K ℓ U) ≤
      (ν : Measure State) (seen p g n k K ℓ ⁻¹' A) := by
  let C := g.retainedBelow p (region n K)
  let R (c : Cell) (j : ℤ) := {y : Data | ((false,c,j),y) ∈ A}
  let V (c : Cell) (j : ℤ) := {σ | report (-startAge n K) g c σ ∈ R c j ∧
    actual (-startAge n K) σ ∈ U c j}
  have he : ∀ z ∈ A, z.1.1 = false := fun _ h => (hh h).1
  have hs : seen p g n k K ℓ ⁻¹' A ∩ occupied p g n k K ℓ U ⊆ ⋃ c ∈ C, ⋃ j, V c j := by
    rintro σ ⟨hσ,hσ'⟩
    change seen p g n k K ℓ σ ∈ A at hσ
    obtain ⟨c,hc,j,h⟩ := seen_kept hp hg hr he hσ
    rw [h] at hσ
    simp only [occupied,mem_ofPred,h] at hσ'
    exact mem_iUnion₂.mpr ⟨c,hc,mem_iUnion.mpr ⟨j,hσ,hσ'⟩⟩
  rw [seen_mass hμ hν hv hlim hn hK hp hg hr ht hℓ ha he,counted]
  refine le_trans (mul_le_mul_right ((measure_mono hs).trans
    (measure_biUnion_finset_le C (fun c => ⋃ j, V c j))) _) ?_
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro c hc
  refine le_trans (mul_le_mul_right (measure_iUnion_le (V c)) _) ?_
  rw [← ENNReal.tsum_mul_left]
  apply tsum_le_tsum
  intro j
  have hm : MeasurableSet (R c j) := ha.preimage (measurable_const.prodMk measurable_id)
  exact (hu c hc j).report_le hν hv hlim hm
    (measurable_score hμ (measurableSet_bin ℓ j) (-startAge n K) k .ordinary g c)
    (fun y hy => (hh hy).2.le)

theorem half_bound (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hp : p.Valid) (hg : g.Valid)
    (hr : g.Refines p) (ht : 16*p.T ≤ (n:ℤ)) (hℓ : 0 < ℓ) (k : ℕ)
    (hu : ∀ c ∈ g.retainedBelow p (region n K), ∀ j, FreshBound μ (-startAge n K) g c b (U c j))
    {F : Set State} (hf : MeasurableSet[information (-startAge n K)
      (usual (-startAge n K) p n k K ℓ) g] F) :
    2*(ν : Measure State).real (F ∩ adverse μ p g n k K ℓ b ∩ occupied p g n k K ℓ U) ≤
      (ν : Measure State).real (F ∩ adverse μ p g n k K ℓ b) := by
  obtain ⟨A,ha,rfl⟩ := hf
  have hl := occupied_le hμ hν hv hlim hn hK hp hg hr ht hℓ k hu
    (ha.inter (measurable_dense hμ g n k K ℓ b)) inter_subset_right
  have h := ENNReal.toReal_mono (measure_ne_top _ _) hl
  rw [ENNReal.toReal_mul,ENNReal.toReal_ofNat] at h
  exact h

end LPP.ReportMartingale
