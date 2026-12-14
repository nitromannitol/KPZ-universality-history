module

public import LPP.ReportMartingale.Proposition
import Mathlib.Tactic.Ring

/-! # Reading the estimate by dyadic exponent instead of by rank -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p K ξ ℓ U : ℝ}
  {P : Finset ℕ} {G : ℕ → Grid} {n k : ℕ} {σ : State}

theorem measurable_highDensity (hμ : ConditionB μ) :
    MeasurableSet (highDensity μ p P G n k K ℓ U ξ) := by
  let B := fun i => adverse μ (G 0) (G i) n k K ℓ
    (ENNReal.ofReal (U/F μ p (level P i))*ENNReal.ofReal ℓ)
  have hm (i : ℕ) : MeasurableSet (B i) :=
    (measurable_dense hμ ..).preimage
      ((measurable_observe ..).comp (measurable_usual ..))
  have hc : Measurable (count P.card B) := by
    rw [show count P.card B = fun s => ∑ i ∈ Finset.range P.card,
      if s ∈ B i then (1:ℝ) else 0 from funext (count_eq _ _)]
    exact Finset.measurable_fun_sum _ fun i _ =>
      Measurable.ite (hm i) measurable_const measurable_const
  exact measurableSet_lt measurable_const hc

theorem by_level (hμ : ConditionB μ) (hp : (∫ x,x ∂μ) < p) (hU : 0 < U)
    (hf : σ ∉ flag (G (level P 0)) n k K)
    (hh : σ ∉ highDensity μ p P (G ∘ level P) n k K ℓ U ξ) :
    ∃ S : Finset ℕ, (S.card:ℝ) ≤ ξ*P.card ∧ ∀ r ∈ P, r ∉ S →
      let z := seen (G (level P 0)) (G r) n k K ℓ σ
      Reports.score μ (-startAge n K) k (bin ℓ z.1.2.2)
        .ordinary (G r) z.1.2.1 z.2 ≤ ENNReal.ofReal (2*U*ℓ/F μ p r) := by
  let B := fun i => adverse μ (G (level P 0)) (G (level P i)) n k K ℓ
    (ENNReal.ofReal (U/F μ p (level P i))*ENNReal.ofReal ℓ)
  let A := (Finset.range P.card).filter fun i => σ ∈ B i
  have h : (A.card:ℝ) ≤ ξ*P.card := le_of_not_gt hh
  refine ⟨A.image (level P),(Nat.cast_le.mpr Finset.card_image_le).trans h,?_⟩
  intro r hr hs z
  have he : 2*U*ℓ/F μ p r = 2*((U/F μ p r)*ℓ) := by ring
  have ht := F_pos hμ hp r
  rw [he,ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 2),ENNReal.ofReal_mul
    (by positivity : 0 ≤ U/F μ p r)]
  norm_num
  by_contra! hn
  apply hs
  refine Finset.mem_image.mpr ⟨rank P r,Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (rank_lt hr),?_⟩,level_rank hr⟩
  unfold B
  rw [level_rank hr]
  exact ⟨by simp [seen,observe,usual,hf],hn⟩

end LPP.ReportMartingale
