module

public import LPP.ReportMartingale.Half
public import LPP.ReportMartingale.Full

/-! # The report-density estimate given the geometric and tube tests, §10.4 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportMarks ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v K ℓ a ξ : ℝ} {n M l : ℕ} {p : Grid} {G : ℕ → Grid}
  {b : ℕ → ℝ≥0∞} {T : ℕ → Set State} {U : ℕ → Cell → ℤ → Set Data}

/-- On levels 0,…,M−1 assume the geometric implication for two ordinary
realizations with the same finer report and the fresh-product estimate in
the current box. Unusable levels can have empty T and U. The count on the
left includes the last l levels. Flags are excluded from the count. -/
theorem ordinary_density_tail (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hp : p.Valid) (ht : 16*p.T ≤ (n:ℤ))
    (hℓ : 0 < ℓ) (k : ℕ)
    (hg : ∀ i < M+l, (G i).Valid)
    (hr : ∀ i < M, (G i).Refines p)
    (hnest : ∀ i < M+l, ∀ j < M+l, i < j → (G j).Nested (G i))
    (htest : ∀ i < M, MeasurableSet (T i))
    (hu : ∀ i < M, ∀ c ∈ (G i).retainedBelow p (region n K), ∀ j,
      FreshBound μ (-startAge n K) (G i) c (b i) (U i c j))
    (hgeom : ∀ᵐ σ ∂(ν : Measure State), ∀ i < M, σ ∈ adverse μ p (G i) n k K ℓ (b i) →
      ∀ σ' ∈ T i, seen p (G (i+l)) n k K ℓ σ' = seen p (G (i+l)) n k K ℓ σ →
        σ ∈ occupied p (G i) n k K ℓ (U i))
    (hl : 0 < l) (hξ : 0 < ξ) (ha : 0 < a) (hm : a*(Nat.log 2 n:ℝ) ≤ M)
    (hl' : (l:ℝ) ≤ ξ*M/2) :
    (ν : Measure State).real {σ | ξ*((M+l:ℕ):ℝ) <
      count (M+l) (fun i => adverse μ p (G i) n k K ℓ (b i)) σ} ≤
      (ν : Measure State).real {σ | ξ*M/12 < count M (fun i => (T i)ᶜ) σ} +
      l * (n:ℝ)^(-exponent (ξ/2) a l) := by
  obtain ⟨E,h,h'⟩ := projected_trials (P := (ν : Measure State))
    (measurable_usual (-startAge n K) p n k K ℓ) hg hnest
    (fun i _ => observable_adverse hμ p (G i) n k K ℓ (b i)) htest
    (U := fun i => occupied p (G i) n k K ℓ (U i)) hgeom
    (fun i hi _ hf => half_bound hμ hν hv hlim hn hK hp (hg i (by omega)) (hr i hi) ht hℓ k
      (hu i hi) hf)
  exact h.full hl h' hn hξ ha hm hl'

end LPP.ReportMartingale
