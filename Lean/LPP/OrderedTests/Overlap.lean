module

public import LPP.OrderedTests.Eligible
public import LPP.ReportCoupling.Step
public import LPP.PlanChoice.Levels
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Common ordinary transition mass at a fixed principal lag -/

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

open ReportCoupling Refinements
open PlanChoice

variable {p η : ℝ} {T : Model μ → ℕ → Set Report}

/-- On eligible reports the common measure for the two density pairs is
dominated by both ordinary kernel pushforwards, with no exceptional set. -/
theorem overlap (h : Shared μ p G P T η d) (hd : 0 < d) (hp : x.r.p = p)
    (hp' : x'.r.p = p) (hx : Most x G P (T x) ε M d)
    (hx' : Most x' G P (T x') ε M d) (he : x'.ℓ = x.ℓ)
    (hi : i < P.card) (hℓ : x.ℓ ≤ F μ p (level P i))
    (h₀ : (reindex P G i).Valid) (h₁ : (reindex P G k).Valid)
    (hn : (reindex P G k).Nested (reindex P G i))
    (ht : 2*(reindex P G k).T ≤ ⌊η/2*(reindex P G i).T⌋)
    (hw : (reindex P G k).D*(reindex P G k).W ≤ ((reindex P G i).W:ℝ)/2)
    {y y' : Report} (hy : y ∈ eligible x G P (T x) U i)
    (hy' : y' ∈ eligible x' G P (T x') U i) :
    ∃ π : Measure Pair,
      π ≤ (step x (reindex P G i) (reindex P G k) y).map (x.pair (reindex P G k)) ∧
      π ≤ (step x' (reindex P G i) (reindex P G k) y').map (x'.pair (reindex P G k)) ∧
      ENNReal.ofReal d / ENNReal.ofReal U ≤ π univ := by
  rw [step_map_pair x h₀ h₁ hn hy.1.2.1 hy.2 (eligible_positive hx hd hi hy),
    step_map_pair x' h₀ h₁ hn hy'.1.2.1 hy'.2 (eligible_positive hx' hd hi hy')]
  have hb := hy.1.2.2
  have hb' := hy'.1.2.2
  rw [hp] at hb
  rw [hp',he] at hb'
  exact h _ (level_mem hi) _ h₁ hn ht hw x x' he hℓ y hy.1.1 y' hy'.1.1 _
    ENNReal.ofReal_ne_top hb hb'

/-- The cutoff D and the margin η alone determine the lag. In particular
it is independent of the fine band exponent and radius. -/
theorem overlap_lag (D : ℝ) (hη : 0 < η) :
    ∃ r : ℕ, 0 < r ∧ ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ]
      {p : ℝ} {P Q : Finset ℕ} {J l j : ℕ} {R ξ : ℝ},
      Hierarchy μ p P Q J l j D R ξ →
      let G := familyGrid μ p P J l j D R
      ∀ {T : Model μ → ℕ → Set Report} {ε M d : ℝ}, Shared μ p G P T η d → 0 < d →
      ∀ {x x' : Model μ}, x.r.p = p → x'.r.p = p →
      Most x G P (T x) ε M d → Most x' G P (T x') ε M d → x'.ℓ = x.ℓ →
      ∀ i : ℕ, i+r < P.card → x.ℓ ≤ F μ p (level P i) →
      ∀ (U : ℝ) (y y' : Report), y ∈ eligible x G P (T x) U i →
      y' ∈ eligible x' G P (T x') U i →
      let H := reindex P G
      ∃ π : Measure Pair,
        π ≤ (step x (H i) (H (i+r)) y).map (x.pair (H (i+r))) ∧
        π ≤ (step x' (H i) (H (i+r)) y').map (x'.pair (H (i+r))) ∧
        ENNReal.ofReal d / ENNReal.ofReal U ≤ π univ := by
  obtain ⟨r,hr,hstep⟩ := descendant_lag D (half_pos hη)
  refine ⟨r,hr,?_⟩
  intro μ _ p P Q J l j R ξ hg G T ε M d h hd x x' hp hp' hx hx' he i hi hℓ U y y' hy hy'
  have hi' : i < P.card := by omega
  obtain ⟨ht,hw⟩ := hstep hg (Walk.velocity μ p) i hi
  exact overlap (k := i+r) h hd hp hp' hx hx' he hi' hℓ
    (hg.valid_at _ hi') (hg.valid_at _ hi)
    (hg.nested_at _ hi (by omega : i < i+r)) ht hw hy hy'

end LPP.OrderedTests

