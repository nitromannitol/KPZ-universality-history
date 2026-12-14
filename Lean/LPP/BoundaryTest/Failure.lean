module

public import LPP.BoundaryTest.Sample

/-! # Exceptional mass of the ordinary and the truncated displaced reports -/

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

variable {J l : ℕ → ℕ} {R : ℕ → ℝ} {u : Grid} {M : ℝ}

theorem failure (hμ : ConditionB μ) (hp : (∫ x,x ∂μ) < p)
    (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hn : 2^8 ≤ n) (hk : n ≤ k) (hK : 1 ≤ K) (hγ : γ ∈ Ioc (0:ℝ) 1)
    (hζ : ζ ∈ Ioo (0:ℝ) (γ/16)) (hb : Bands μ p α γ ζ (Nat.log 2 n) h X Y)
    (hu : u.Valid) (ht : 16*u.T ≤ n) (hB : 0 ≤ B)
    (hA : ∀ r ∈ X ∪ Y, 2*(1+B) ≤ F μ p r)
    (hC : 0 ≤ C) (hγ₀ : 0 ≤ γ₀) (hℓ : 0 < ℓ)
    (he : (ν : Measure State).real {s | ¬ Inputs μ p α γ L ε K B ℓ n k s} ≤ M ∧
      (SeparationLaw.displaced μ ν k).real {r | (r.1.1:ℝ) ≤ (n:ℝ)^(K+1) ∧
        ¬ Inputs μ p α γ L ε K B ℓ n k r.2} ≤ M) :
    (ν : Measure State).real {σ | ¬ Ordinary μ p n k K ε L ℓ d b b₀ γ₀ C J l R
      (X ∪ Y) u σ} ≤ M ∧
    (truncated μ ν u n k K).real {a | ¬ Shifted μ p n k K ε L ℓ d b b₀ γ₀ C J l R
      (X ∪ Y) a} ≤ M := by
  obtain ⟨ho,hs⟩ := sample (d := d) (b := b) (b₀ := b₀) (J := J) (l := l)
    (R := R) (L := L) (ε := ε) hμ hp hν hv hlim hn hk hK hγ hζ hb hu ht hB hA hC hγ₀ hℓ
  constructor
  · refine le_trans ?_ he.1
    exact ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae
      (ho.mono fun _ hh => mt hh))
  rw [truncated,measureReal_restrict_apply' (measurableSet_accepted ..)]
  refine le_trans ?_ he.2
  refine ENNReal.toReal_mono (StrictCut.displaced_age_finite μ ν k
    (by positivity : 0 ≤ (n:ℝ)^(K+1)) {s | ¬ Inputs μ p α γ L ε K B ℓ n k s}) (measure_mono_ae ?_)
  filter_upwards [hs] with a ha hh
  exact ⟨kept_age (by omega) hK hu ht hh.2,mt (ha hh.2) hh.1⟩

end LPP.BoundaryTest
