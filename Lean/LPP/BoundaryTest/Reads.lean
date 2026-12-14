module

public import LPP.BoundaryTest.Band

/-! # Simultaneous reading on the original and displaced spaces -/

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
open Frequency Directional
variable {p α γ ζ K L₀ ε B γ₀ b₀ C : ℝ} {n h : ℕ} {X Y : Finset ℕ}
    {O : Source} {σ : State} {x : Experiment} {w : Raw}

variable {J l : ℕ → ℕ} {R : ℕ → ℝ} {u : Grid}

theorem ordinary_reads (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (hℓ : 0 < ℓ) :
    ∀ᵐ σ ∂(ν : Measure State), ∀ o : Source, SeparationLaw.meeting k o σ → kept u n K o →
      Reads μ p n k K L ℓ d b γ₀ C J l R .ordinary o σ (usual (-startAge n K) u n k K ℓ σ) := by
  filter_upwards [ae_all_iff.mpr fun r : ℕ =>
    ae_all_iff.mpr fun hg : (grid μ p J l R r).Valid =>
      ordinary hμ hν hv hlim hg hℓ (-startAge n K) u n k K d b (Frequency.F μ p r)
        (radius (grid μ p J l R r) L) (bound C γ₀ (radius (grid μ p J l R r) L))]
    with σ hr o hm hk r
  exact fun hg => hr r hg o hm hk

theorem displaced_reads (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (hℓ : 0 < ℓ) :
    ∀ᵐ a ∂SeparationLaw.displaced μ ν k,
      Reads μ p n k K L ℓ d b γ₀ C J l R .displaced a.1 a.2
        (shifted μ (-startAge n K) k ℓ a) := by
  filter_upwards [ae_all_iff.mpr fun r : ℕ =>
    ae_all_iff.mpr fun hg : (grid μ p J l R r).Valid =>
      displaced hμ hν hv hlim hg hℓ (-startAge n K) k d b (Frequency.F μ p r)
        (radius (grid μ p J l R r) L) (bound C γ₀ (radius (grid μ p J l R r) L))]
    with a hr r
  exact fun hg => hr r hg

/-- The exceptional events all refer to the original state. -/
structure Inputs (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p α γ L ε K B ℓ : ℝ) (n k : ℕ) (σ : State) : Prop where
  deviation : Deviation.Simultaneous μ p α γ L ε (K+1) n k σ
  cuts : StrictCut.AllCuts μ k n (K+1) (1/2) ℓ σ
  prices : SeparationLaw.Controlled k ((n:ℝ)^(K+2)) B σ

end LPP.BoundaryTest
