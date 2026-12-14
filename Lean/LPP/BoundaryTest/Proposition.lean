module

public import LPP.BoundaryTest.Failure
public import LPP.BoundaryTest.Tail
import Mathlib.Tactic.Linarith

/-! # Most reports admit an old realization with (10.2) and strict cut slack -/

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

open Directional
variable {p₀ p₁ U K : ℝ}

/-- Uniform over the bands, radii, plane coefficients and parameters
of (10.1). There is one discarded set shared by the two bands. -/
theorem boundary_test (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hU : 0 < U) (hK : 4 < K) :
    ∃ θ η M : ℝ, θ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < η ∧ 0 < M ∧
      ∀ {α γ ε : ℝ}, α ∈ Ioo (0:ℝ) 1 → γ ∈ Ioo (0:ℝ) θ →
        0 < ε →
      ∃ L : ℝ, 0 < L ∧ ∀ P : ℝ, 10+20*(K+5) < P*(η/(1+η)) →
      ∀ {ζ : ℝ}, ζ ∈ Ioo (0:ℝ) (γ/16) → ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      MaxBound μ p ν U → ∀ {v : ℝ}, v ∈ Ioo (0:ℝ) 1 → DirectionalLimit ν v →
      ∀ k : ℕ, n ≤ k → k ≤ n^2 → ∀ {h : ℕ} {X Y : Finset ℕ},
      Bands μ p α γ ζ (Nat.log 2 n) h X Y → ∀ {u : Grid}, u.Valid → 16*u.T ≤ n →
      ∀ (d b b₀ : ℝ) {γ₀ C : ℝ}, 0 ≤ γ₀ → 0 ≤ C →
      ∀ (J l : ℕ → ℕ) (R : ℕ → ℝ),
      let ℓ := (n:ℝ)^(-P)
      (ν : Measure State).real {σ | ¬ Ordinary μ p n k K ε L ℓ d b b₀ γ₀ C J l R
        (X ∪ Y) u σ} ≤ M*(n:ℝ)^(-(10:ℝ)) ∧
      (truncated μ ν u n k K).real {a | ¬ Shifted μ p n k K ε L ℓ d b b₀ γ₀ C J l R
        (X ∪ Y) a} ≤ M*(n:ℝ)^(-(10:ℝ)) := by
  obtain ⟨θ,hθ,hd⟩ := Deviation.lemma_9_1 hμ hp₀ hI
  obtain ⟨η,M,hη,hM,hcut⟩ := StrictCut.strict_cut hμ hp₀ hI hU hK
    (show (1/2:ℝ) ∈ Ico (0:ℝ) 1 by constructor <;> norm_num)
  refine ⟨θ,η,2060+M,hθ,hη,by positivity,?_⟩
  intro α γ ε hα hγ hε
  have hk₀ : 1 ≤ K := by linarith
  have hg : γ ∈ Ioc (0:ℝ) 1 := ⟨hγ.1,by linarith only [hθ.2,hγ.2]⟩
  obtain ⟨L,hL,hdev⟩ := hd hα (by linarith : 1 ≤ K+1) hγ hε
    (by norm_num : 0 < (10:ℝ)) hU
  obtain ⟨B,hB,hprice⟩ := SeparationLaw.controlled_tail hμ hp₀ hI hU
    (by linarith : 0 ≤ K+2) (by linarith : 0 < 10+2*(K+1))
  refine ⟨L,hL,?_⟩
  intro P hP ζ hζ
  filter_upwards [eventually_ge_atTop (2^8:ℕ),hdev,hcut P hP,band_cost hμ hp₀ hI hα hγ.1 hζ hB]
    with n hn h₁ h₂ h₃
  intro p hp ν hν hs hm v hv hlim k hk hk' h X Y hb u hu ht d b b₀ γ₀ C hγ₀ hC J l R ℓ
  have hn₁ : 1 ≤ (n:ℝ) := by exact_mod_cast (by omega : 1 ≤ n)
  have hlog := Real.log_nonneg hn₁
  have he := inputs_le hn₁ (by linarith : 0 ≤ K+1)
    (h₁ p hp hν hs hm k hk) (h₂ p hp hν hs hm hv hlim k hk hk') (hprice p hp hm hn₁ k)
  exact failure hμ (hp₀.trans_le hp.1) hν hv hlim hn hk hk₀ hg hζ hb hu ht
    (by positivity : 0 ≤ B*(1+Real.log n)) (h₃ p hp hb) hC hγ₀
    (by unfold ℓ; positivity) he

end LPP.BoundaryTest
