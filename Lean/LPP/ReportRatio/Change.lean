module

public import LPP.ReportRatio.Stop
import Mathlib.Tactic.Linarith

/-! # Change of measure on the stopping partition, (11.2) -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

namespace Model

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {g p : Grid}
    {A B : Set Report} {y : Report} {M ε : ℝ}
variable {S : Finset ℕ} {F : ℕ → Set Report} {G : ℕ → Grid}
    {i : ℕ} {w : Raw}

theorem restricted_change (hg : x.Ready g) (hA : MeasurableSet A)
    (h : ∀ y ∈ A, 0 < (x.pair g y).1 ∧ x.Y g y ≤ M) :
    (x.Q g).real A ≤ M * (x.P g).real A := by
  have he : A \ x.singular g = A :=
    Subset.antisymm sdiff_subset (fun y hy => ⟨hy,fun hs => (h y hy).1.ne' hs.2⟩)
  have hi := x.integral_Y hg hA
  rw [he] at hi
  rw [← hi]
  calc
    _ ≤ ∫ _ in A, M ∂x.P g := integral_mono_ae (x.integrable_Y hg).integrableOn
      (integrable_const _) ((ae_restrict_mem hA).mono fun y hy => (h y hy).2)
    _ = _ := by rw [setIntegral_const,smul_eq_mul,mul_comm]

theorem P_real (g : Grid) (hA : MeasurableSet A) :
    (x.P g).real A = (x.r.ν : Measure State).real (x.obs g ⁻¹' A) := by
  rw [Measure.real_def,P,Measure.map_apply (x.measurable_obs g) hA]
  rfl

theorem Q_real (g : Grid) (hA : MeasurableSet A) :
    (x.Q g).real A =
      (truncated μ x.r.ν x.root x.n x.k x.K).real (x.alt g ⁻¹' A) := by
  rw [Measure.real_def,Q,Measure.map_apply (x.measurable_alt g) hA]
  rfl

theorem ordinary_stops (hp : p.Valid) (hg : ∀ i ∈ S, (G i).Valid)
    (hn : ∀ i ∈ S, (G i).Nested p)
    (hl : ∀ i ∈ S, ∀ j ∈ S, i < j → (G i).Nested (G j))
    (hF : ∀ i ∈ S, MeasurableSet (F i)) (hA : MeasurableSet A) :
    (∑ i ∈ S, (x.P (G i)).real (x.atStop p G S F A i)) ≤ (x.P p).real A := by
  let B := fun i => x.obs (G i) ⁻¹' x.atStop p G S F A i
  have hd : Set.PairwiseDisjoint (↑S) B := by
    intro i hi j hj hij
    exact disjoint_left.mpr fun _ h h' =>
      hij (x.stopped_unique hp hg hn hl hi hj h h')
  have hm : ∀ i ∈ S, MeasurableSet (B i) := fun i hi =>
    (x.measurable_atStop hA hF hi).preimage (x.measurable_obs (G i))
  rw [x.P_real p hA]
  refine le_trans (le_of_eq (Finset.sum_congr rfl
    (fun i hi => x.P_real (G i) (x.measurable_atStop (p:=p) (G:=G) hA hF hi)))) ?_
  rw [← measureReal_biUnion_finset hd hm]
  refine measureReal_mono ?_ (measure_ne_top _ _)
  intro s hs
  obtain ⟨i,hi,hh⟩ := mem_iUnion₂.mp hs
  exact ((x.atStop_iff hp hg hn hl hi).mp hh).1

theorem control_of_stops (hp : p.Valid) (hg : ∀ i ∈ S, x.Ready (G i))
    (hn : ∀ i ∈ S, (G i).Nested p)
    (hl : ∀ i ∈ S, ∀ j ∈ S, i < j → (G i).Nested (G j))
    (hF : ∀ i ∈ S, MeasurableSet (F i)) (hM : 0 ≤ M)
    (h : ∀ i ∈ S, ∀ y ∈ F i, 0 < (x.pair (G i) y).1 ∧ x.Y (G i) y ≤ M)
    {ξ : ℝ} (hξ : ξ < 1) (hs : S.Nonempty)
    (hf : (truncated μ x.r.ν x.root x.n x.k x.K).real
      {z | shifted μ x.t₀ x.k x.ℓ z ∈ BoxChecks.adverse G x.t₀ F S ξ} ≤ ε) :
    x.Control p M ε := by
  intro A hA
  let := truncated_finite x.hμ x.r x.root x.n x.k x.K
  let B := fun i => x.alt (G i) ⁻¹' x.atStop p G S F A i
  have hv := fun i hi => (hg i hi).1
  have he : x.alt p ⁻¹' A ⊆ (⋃ i ∈ S, B i) ∪
      {z | shifted μ x.t₀ x.k x.ℓ z ∈ BoxChecks.adverse G x.t₀ F S ξ} := by
    intro z hz
    rw [mem_union,or_iff_not_imp_right]
    intro hh
    obtain ⟨i,hi,he⟩ := x.stopped_cover (w:=shifted μ x.t₀ x.k x.ℓ z) hp hv hn hl hz hξ hs hh
    exact mem_iUnion₂.mpr ⟨i,hi,he⟩
  rw [x.Q_real p hA]
  refine (measureReal_mono he).trans ((measureReal_union_le ..).trans (add_le_add
    ((measureReal_biUnion_finset_le S B).trans ?_) hf))
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (x.ordinary_stops hp hv hn hl hF hA) hM)
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i hi => ?_
  have hm := x.measurable_atStop (p:=p) (G:=G) hA hF hi
  refine le_trans (le_of_eq (x.Q_real (G i) hm).symm) ?_
  exact x.restricted_change (hg i hi) hm fun y hy => h i hi y hy.2.1

end Model
end LPP.ReportRatio
