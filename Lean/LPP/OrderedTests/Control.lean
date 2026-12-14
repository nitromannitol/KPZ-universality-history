module

public import LPP.OrderedTests.Selected
public import LPP.ReportRatio.Most
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Eligibility and stopped-ratio control before the fine exponent is specialized -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.OrderedTests
open ReportGrid ReportRadius Reports ReportAges ReportRatio Frequency Stationary
open Passing
open SeparationLaw (Sample)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ}
    {P : Finset ℕ} {G : ℕ → Grid} {V : ℕ → Set Report}
    {i k : ℕ} {ε M d U B : ℝ}

open OverlapLemma ReportCoupling Refinements

variable {p C ζ : ℝ} {s : Principal} {f : Fine} {w : Design}
    {n : ℕ} {T : Model μ → ℕ → Set Report}

variable {p₀ : ℝ}

/-- Along the principal sequence, control of mass loss and of the upper
tail is uniform over the terminal separations. -/
structure Controlled (μ : Measure ℝ) [IsProbabilityMeasure μ] (p C : ℝ) (n : ℕ)
    (ε ζ : ℝ) (s : Principal) (f : Fine) (w : Design) (T : Model μ → ℕ → Set Report) :
    Prop extends Tests μ p C n ε s f w T where
  bounds : ∀ {x : Model μ}, Uses x p C n s f w → ∀ i < w.P.card,
    ReportRatio.Bounds x (sequence μ p s f w i) ((n:ℝ)^(6*ζ))
      (s.M*(n:ℝ)^(-(10:ℝ)))

/-- The common terminal age cutoff and conditional error estimates. -/
theorem control (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (s : Principal) (f : Fine) (hz : 0 < ζ) :
    ∃ n₀ : ℕ, ∀ {n : ℕ}, n₀ ≤ n → ∀ {p : ℝ}, p₀ ≤ p →
      ∀ {C ε : ℝ}, ε ≤ 1/8 → ∀ {w : Design}, Selected μ p C n ε ζ s f w →
      ∃ T : Model μ → ℕ → Set Report, Controlled μ p C n (2*ε) ζ s f w T := by
  obtain ⟨n₀,hc⟩ := most_control hμ hp₀ f.lower hz s.l
  refine ⟨n₀,?_⟩
  intro n hn p hp C ε hε w hs
  obtain ⟨T,hT⟩ := selected_tests hs
  refine ⟨T,hT,?_⟩
  intro x hx i hi
  obtain ⟨V,hV,_⟩ := hs.second
  have hv := hV x hx.toApplies
  have hroot := hx.root
  have h₁ := hx.speed
  have h₂ := hx.size
  subst p n
  exact hc x hn hp hs.levels hroot (by linarith only [hε] : ε < 1) hv i hi

theorem control_eighth (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (s : Principal) (f : Fine) (hz : 0 < ζ) :
    ∃ n₀ : ℕ, ∀ {n : ℕ}, n₀ ≤ n → ∀ {p : ℝ}, p₀ ≤ p →
      ∀ {C : ℝ} {w : Design}, Selected μ p C n (1/8) ζ s f w →
      ∃ T : Model μ → ℕ → Set Report, Controlled μ p C n (1/4) ζ s f w T := by
  obtain ⟨n₀,h⟩ := control hμ hp₀ s f hz
  refine ⟨n₀,?_⟩
  intro n hn p hp C w hw
  simpa only [show (2:ℝ)*(1/8) = 1/4 by norm_num] using h hn hp le_rfl hw

end LPP.OrderedTests

