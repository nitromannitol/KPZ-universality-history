module

public import LPP.BoundaryData.Good
public import LPP.StrictCut.Exterior

/-! # Countable trace tests and measurability of (10.2) -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

abbrev Code (p q : Site) := (Set.Icc (layer p) (layer q)) → ℤ

def extend (a : Code p q) : Trace := fun i =>
  if h : i ∈ Icc (layer p) (layer q) then a ⟨i,h⟩ else 0

theorem Connects.encode (h : Connects o p q π) :
    ∃ a : Code p q, Connects o p q (extend a) ∧ EqOn π (extend a) (Icc (layer p) (layer q)) := by
  let a : Code p q := fun i => π i
  have he : EqOn π (extend a) (Icc (layer p) (layer q)) := by
    intro i hi
    simp [extend,hi,a]
  exact ⟨a,⟨h.time,h.valid.congr he,(he (left_mem_Icc.mpr h.time)).symm.trans h.first,
    (he (right_mem_Icc.mpr h.time)).symm.trans h.last⟩,he⟩

theorem R_congr (μ : Measure ℝ) (o : Option Site) (z : Data)
    (d b A P₀ ZY : ℝ) (hs : s ≤ t) (he : EqOn π τ (Icc s t)) :
    R μ o z d b A P₀ ZY s t π = R μ o z d b A P₀ ZY s t τ := by
  rw [R,R,Walk.energy_congr μ o z.2 d b A hs he]

theorem bounds_iff {g : Grid} {c : Cell} {d b A P₀ ZY B : ℝ} {Y : Site} :
    Bounds μ o z t₀ g c d b A P₀ ZY B Y ↔
    (∀ p, Window g c p → |P μ o z t₀ d b A P₀ p| ≤ B) ∧
    (∀ p, Window g c p → ∀ a : Code p Y, Connects o p Y (extend a) →
      R μ o z d b A P₀ ZY (layer p) (layer Y) (extend a) ≤ B) ∧
    (∀ p, Window g c p → ∃ a : Code p Y, Connects o p Y (extend a) ∧
      -B ≤ R μ o z d b A P₀ ZY (layer p) (layer Y) (extend a)) ∧
    |Z μ o z t₀ d b Y - ZY| ≤ A := by
  constructor
  · intro h
    refine ⟨h.heights,fun p hp a => h.continuations p hp (extend a),?_,h.terminal⟩
    intro p hp
    obtain ⟨π,hπ,he⟩ := h.reaches p hp
    obtain ⟨a,ha,hc⟩ := hπ.encode
    exact ⟨a,ha,he.trans_eq (R_congr μ o z d b A P₀ ZY hπ.time hc)⟩
  rintro ⟨h₁,h₂,h₃,h₄⟩
  refine ⟨h₁,?_,?_,h₄⟩
  · intro p hp π hπ
    obtain ⟨a,ha,hc⟩ := hπ.encode
    exact (R_congr μ o z d b A P₀ ZY hπ.time hc).trans_le (h₂ p hp a ha)
  intro p hp
  obtain ⟨a,ha,hb⟩ := h₃ p hp
  exact ⟨_,ha,hb⟩

@[fun_prop] theorem measurable_Z (μ : Measure ℝ) (o : Option Site) (t₀ : ℤ)
    (d b : ℝ) (a : Site) : Measurable (fun z => Z μ o z t₀ d b a) :=
  (((measurable_pi_apply a.1).comp (measurable_profile μ o t₀ (layer a))).sub
    measurable_const).sub measurable_const

@[fun_prop] theorem measurable_energy (μ : Measure ℝ) (o : Option Site) (d b A : ℝ)
    (s t : ℤ) (π : Trace) : Measurable (fun z : Data => energy μ o z.2 d b A s t π) := by
  have hv (a : Site) : Measurable (fun z : Data => Walk.value μ o z.2 a) := by
    cases o with
    | none => exact (measurable_pi_apply _).comp measurable_snd
    | some a' =>
      simp only [Walk.value]
      split_ifs
      · exact (monotone_cdf μ).measurable.comp ((measurable_pi_apply _).comp measurable_snd)
      exact (measurable_pi_apply _).comp measurable_snd
  have hr : Measurable (fun z : Data => Walk.arrival μ o z.2 s t π) :=
    Finset.measurable_fun_sum _ fun _ _ => hv _
  exact ((hr.sub measurable_const).sub measurable_const).div_const _

theorem measurableSet_bounds (μ : Measure ℝ) (o : Option Site) (t₀ : ℤ) (g : Grid)
    (c : Cell) (d b A B : ℝ) (Y : Site) {P₀ ZY : Data → ℝ}
    (hp : Measurable P₀) (hy : Measurable ZY) :
    MeasurableSet {z | Bounds μ o z t₀ g c d b A (P₀ z) (ZY z) B Y} := by
  have hc (P : Prop) : MeasurableSet {_z : Data | P} := by by_cases h : P <;> simp [h]
  simp only [bounds_iff,ofPred_and,ofPred_forall,ofPred_exists]
  refine MeasurableSet.inter ?_ (MeasurableSet.inter ?_ (MeasurableSet.inter ?_ ?_))
  · refine MeasurableSet.iInter fun p => MeasurableSet.iInter fun _ => ?_
    unfold P
    exact measurableSet_le (by fun_prop) measurable_const
  · refine MeasurableSet.iInter fun p => MeasurableSet.iInter fun _ =>
      MeasurableSet.iInter fun a => MeasurableSet.iInter fun _ => ?_
    unfold R
    exact measurableSet_le (by fun_prop) measurable_const
  · refine MeasurableSet.iInter fun p => MeasurableSet.iInter fun _ =>
      MeasurableSet.iUnion fun a => (hc _).inter ?_
    unfold R
    exact measurableSet_le measurable_const (by fun_prop)
  exact measurableSet_le (by fun_prop) measurable_const

end LPP.BoundaryData
