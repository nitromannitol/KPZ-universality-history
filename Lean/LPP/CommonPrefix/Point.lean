module

public import LPP.CommonPrefix.Greedy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A measurable ordinary meeting point in the shared interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Layer LocalKernel RewardTubes
namespace Plan
variable {p : Plan}

open ReportMarks (Data)
variable {z : Data} {t₀ : ℤ} {x y : Site} {P₀ : ℝ} {i : Bool}

def Cross (p : Plan) (μ : Measure ℝ) (t₀ : ℤ) (z : Data) (x : Site) : Prop :=
  layer x ∈ Icc p.s₀ p.t₃ ∧ p.Meet (p.paths μ none t₀ z) x

/-- The fallback point is strictly before the shared interval. -/
def point (p : Plan) (μ : Measure ℝ) (t₀ : ℤ) (z : Data) :=
  if h : ∃ x, p.Cross μ t₀ z x then h.choose else site 0 (p.s₀-1)

theorem Cross.unique (hx : p.Cross μ t₀ z x) (hy : p.Cross μ t₀ z y) : x = y := by
  rcases lt_trichotomy (layer x) (layer y) with h|h|h
  · exact False.elim (hx.2.2.2 (layer y) ⟨h,hy.1.2⟩ (hy.2.1.trans hy.2.2.1.symm))
  · have he : x.1 = y.1 := hx.2.1.symm.trans (h.symm ▸ hy.2.1)
    exact (site_layer x).symm.trans ((congrArg₂ site he h).trans (site_layer y))
  exact False.elim (hy.2.2.2 (layer x) ⟨h,hx.1.2⟩ (hx.2.1.trans hx.2.2.1.symm))

theorem point_iff (hx : layer x ∈ Icc p.s₀ p.t₃) :
    p.point μ t₀ z = x ↔ p.Meet (p.paths μ none t₀ z) x := by
  rw [point]
  split
  next h =>
    exact ⟨fun he => he ▸ h.choose_spec.2, fun hm => h.choose_spec.unique ⟨hx,hm⟩⟩
  next h =>
    refine ⟨fun he => ?_,fun hm => False.elim (h ⟨x,hx,hm⟩)⟩
    rw [← he,layer_site,mem_Icc] at hx
    omega

theorem measurableSet_cross (p : Plan) (μ : Measure ℝ) (t₀ : ℤ) (x : Site) :
    MeasurableSet {z | p.Cross μ t₀ z x} := by
  by_cases hx : layer x ∈ Icc p.s₀ p.t₃
  · simp only [Cross,hx,true_and,Meet,ofPred_and]
    refine (measurableSet_eq_fun (p.measurable_paths μ none t₀ false _) measurable_const).inter
      ((measurableSet_eq_fun (p.measurable_paths μ none t₀ true _) measurable_const).inter ?_)
    rw [ofPred_forall]
    refine MeasurableSet.iInter fun t => ?_
    rw [ofPred_forall]
    exact MeasurableSet.iInter fun _ =>
      (measurableSet_eq_fun (p.measurable_paths μ none t₀ false t)
        (p.measurable_paths μ none t₀ true t)).compl
  simp [Cross,hx]

theorem measurable_point (p : Plan) (μ : Measure ℝ) (t₀ : ℤ) :
    Measurable (p.point μ t₀) := by
  apply measurable_to_countable'
  intro x
  change MeasurableSet {z | p.point μ t₀ z = x}
  by_cases hx : layer x ∈ Icc p.s₀ p.t₃
  · simpa only [point_iff hx,Cross,hx,true_and] using p.measurableSet_cross μ t₀ x
  have he (z : Data) :
      p.point μ t₀ z = x ↔ (¬ ∃ y, p.Cross μ t₀ z y) ∧ site 0 (p.s₀-1) = x := by
    rw [point]
    split
    next h =>
      exact ⟨fun h' => False.elim (hx (h' ▸ h.choose_spec.1)),fun h' => False.elim (h'.1 h)⟩
    next h => simp [h]
  simp only [he,ofPred_and]
  refine MeasurableSet.inter ?_ (by by_cases hb : site 0 (p.s₀-1) = x <;> simp [hb])
  change MeasurableSet {z | ∃ y, p.Cross μ t₀ z y}ᶜ
  rw [ofPred_exists]
  exact (MeasurableSet.iUnion (p.measurableSet_cross μ t₀)).compl

end Plan
end LPP.CommonPrefix
