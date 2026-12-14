module

public import LPP.ReportMartingale.Box

/-! # The upper-density estimate given the failure probability of the original tests, §10.4 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportMarks ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v K ℓ a ξ : ℝ} {n M l : ℕ} {p : Grid} {G : ℕ → Grid}
  {C : ℕ → ℝ} {T : ℕ → Set State}

/-- Combining the per-cell tests yields a polynomial error for the ordinary
density cutoff. The tests run over the first M levels and the count
also includes the final l levels, which have no descendant at lag l. -/
theorem upper_density (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hp : p.Valid) (ht : 16*p.T ≤ (n:ℤ))
    (hℓ : 0 < ℓ) (k : ℕ)
    (hg : ∀ i < M+l, (G i).Valid)
    (hr : ∀ i < M, (G i).Refines p)
    (hnest : ∀ i < M+l, ∀ j < M+l, i < j → (G j).Nested (G i))
    (htest : ∀ i < M, MeasurableSet (T i))
    (hbox : ∀ i < M, ∀ c ∈ (G i).retainedBelow p (region n K), ∃ E : Set Data,
      BoxTest μ p (G i) (G (i+l)) n k K ℓ (C i) c (T i) E)
    (hl : 0 < l) (hξ : 0 < ξ) (ha : 0 < a) (hm : a*(Nat.log 2 n:ℝ) ≤ M)
    (hl' : (l:ℝ) ≤ ξ*M/2) :
    (ν : Measure State).real {σ | ξ*((M+l:ℕ):ℝ) <
      count (M+l) (fun i => adverse μ p (G i) n k K ℓ (ENNReal.ofReal (C i)*ENNReal.ofReal ℓ)) σ} ≤
      (ν : Measure State).real {σ | ξ*M/12 < count M (fun i => (T i)ᶜ) σ} +
      l * (n:ℝ)^(-exponent (ξ/2) a l) := by
  choose! E he using hbox
  refine ordinary_density_tail hμ hν hv hlim hn hK hp ht hℓ k hg hr hnest htest
    (U := fun i c => inBin (-startAge n K) k ℓ (E i c))
    (fun i hi c hc => (he i hi c hc).fresh) ?_ hl hξ ha hm hl'
  filter_upwards [hν.localRule] with σ hs i hi ha σ' hσ' hseen
  have h₁ : i < M+l := by omega
  have h₂ : i+l < M+l := by omega
  exact occupied_of_force hp (hg i h₁) (hg (i+l) h₂) (hr i hi) (hnest _ h₁ _ h₂ (by omega))
    hn hK ht hℓ hs ha hseen fun c hc hsc d hd a ha y hy hfill hm =>
      (he i hi c hc).transfer σ' hσ' hsc d hd a ha y _ hy hfill hm

end LPP.ReportMartingale
