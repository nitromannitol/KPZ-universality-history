module

public import LPP.ReportMartingale.Input

/-! # Density cutoff on actual unflagged reports -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportMarks ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v K ℓ : ℝ} {n k : ℕ} {p g : Grid} {b : ℝ≥0∞}

/-- The ordinary report at g with the common truncation decided at p. -/
def seen (p g : Grid) (n k : ℕ) (K ℓ : ℝ) : State → Report :=
  observe (-startAge n K) g ∘ usual (-startAge n K) p n k K ℓ

def dense (μ : Measure ℝ) [IsProbabilityMeasure μ] (g : Grid)
    (n k : ℕ) (K ℓ : ℝ) (b : ℝ≥0∞) : Set Report :=
  {z | z.1.1 = false ∧ 2*b <
    Reports.score μ (-startAge n K) k (bin ℓ z.1.2.2) .ordinary g z.1.2.1 z.2}

def adverse (μ : Measure ℝ) [IsProbabilityMeasure μ] (p g : Grid)
    (n k : ℕ) (K ℓ : ℝ) (b : ℝ≥0∞) : Set State :=
  seen p g n k K ℓ ⁻¹' dense μ g n k K ℓ b

def occupied (p g : Grid) (n k : ℕ) (K ℓ : ℝ) (U : Cell → ℤ → Set Data) : Set State :=
  {σ | actual (-startAge n K) σ ∈ U (seen p g n k K ℓ σ).1.2.1 (seen p g n k K ℓ σ).1.2.2}

theorem measurable_dense (hμ : ConditionB μ) (g : Grid)
    (n k : ℕ) (K ℓ : ℝ) (b : ℝ≥0∞) : MeasurableSet (dense μ g n k K ℓ b) := by
  have hm : Measurable (fun z : Report =>
      Reports.score μ (-startAge n K) k (bin ℓ z.1.2.2) .ordinary g z.1.2.1 z.2) := by
    apply measurable_from_prod_countable_right
    rintro ⟨_,c,j⟩
    exact measurable_score hμ (measurableSet_bin ℓ j) (-startAge n K) k .ordinary g c
  have hf : MeasurableSet {z : Report | z.1.1 = false} :=
    measurableSet_eq_fun (measurable_fst.comp measurable_fst) measurable_const
  exact hf.inter
    (measurableSet_lt measurable_const hm)

theorem observable_adverse (hμ : ConditionB μ) (p g : Grid)
    (n k : ℕ) (K ℓ : ℝ) (b : ℝ≥0∞) :
    MeasurableSet[information (-startAge n K) (usual (-startAge n K) p n k K ℓ) g]
      (adverse μ p g n k K ℓ b) :=
  ⟨_,measurable_dense hμ g n k K ℓ b,rfl⟩

theorem seen_unflagged {σ : State} {A : Set Report}
    (ha : ∀ z ∈ A, z.1.1 = false) (hs : seen p g n k K ℓ σ ∈ A) :
    σ ∈ (flag p n k K)ᶜ := by
  intro hf
  have h := ha _ hs
  rw [seen,Function.comp_apply,observe_flag hf] at h
  contradiction

theorem seen_kept (hp : p.Valid) (hg : g.Valid) (hr : g.Refines p)
    {σ : State} {A : Set Report} (ha : ∀ z ∈ A, z.1.1 = false)
    (hs : seen p g n k K ℓ σ ∈ A) :
    ∃ c ∈ g.retainedBelow p (region n K), ∃ j : ℤ,
      seen p g n k K ℓ σ = ((false,c,j),report (-startAge n K) g c σ) := by
  have hh := seen_unflagged ha hs
  simp only [mem_compl_iff,flag,mem_ofPred,not_not] at hh
  obtain ⟨o,hm,ho⟩ := hh
  exact ⟨_,(kept_iff_descendant hr hg hp).mp ho,_,observe_kept hm ho _ _ _⟩

theorem seen_mass (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hp : p.Valid) (hg : g.Valid)
    (hr : g.Refines p) (ht : 16*p.T ≤ (n:ℤ)) (hℓ : 0 < ℓ)
    {A : Set Report} (ha : MeasurableSet A) (hh : ∀ z ∈ A, z.1.1 = false) :
    (ν : Measure State) (seen p g n k K ℓ ⁻¹' A) =
      counted μ ν p g n k K ℓ .ordinary (A.indicator (fun _ => 1)) := by
  rw [← usual_law hμ hν hv hlim hn hK hp hg hr ht hℓ (measurable_const.indicator ha)]
  have hm : Measurable (seen p g n k K ℓ) := (measurable_observe ..).comp (measurable_usual ..)
  have hs : seen p g n k K ℓ ⁻¹' A ⊆ (flag p n k K)ᶜ := fun _ => seen_unflagged hh
  change _ = ∫⁻ σ in (flag p n k K)ᶜ,
    (seen p g n k K ℓ ⁻¹' A).indicator (fun _ => (1:ℝ≥0∞)) σ ∂(ν : Measure State)
  rw [lintegral_indicator (ha.preimage hm),setLIntegral_const,one_mul,
    Measure.restrict_apply (ha.preimage hm),inter_eq_left.mpr hs]

end LPP.ReportMartingale
