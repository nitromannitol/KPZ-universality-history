module

public import LPP.Old.Positive
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The two restricted densities of §10.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Old
open Profile Stationary ReportGrid ReportLaw ReportAges Ancestors
open Reports ReportMarks
open SeparationLaw (Source Sample point)
open scoped Classical

/-- The conditions may depend on the option and its distinguished site. -/
abbrev Conditions := Experiment → Site → Set Data

structure Local (t₀ : ℤ) (A : Conditions) : Prop where
  measurable : ∀ x o, MeasurableSet (A x o)
  congr : ∀ x o z z', Same t₀ z z' → (z ∈ A x o ↔ z' ∈ A x o)

def term (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (k : ℕ) (I : Set ℝ)
    (A : Conditions) (x : Experiment) (o : Site) :=
  (A x o).indicator (payoff μ t₀ k I x o)

def restricted (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (k : ℕ) (I : Set ℝ)
    (g : Grid) (c : Cell) (A : Conditions) (x : Experiment) (z : Data) :=
  ∑ o ∈ g.sites c, mass μ (g.box c) (term μ t₀ k I A x o) z

def Test (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (k : ℕ) (I : Set ℝ)
    (g : Grid) (c : Cell) (A : Conditions) :=
  {z | 0 < restricted μ t₀ k I g c A .ordinary z ∨ 0 < restricted μ t₀ k I g c A .displaced z}

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {o : Site} {I : Set ℝ} {A : Conditions} {t₀ : ℤ}
    {k : ℕ} {v : ℝ} {x : Experiment} {z : Data}

theorem measurable_term (hμ : ConditionB μ) (hi : MeasurableSet I)
    (ha : Local t₀ A) (k : ℕ) (x : Experiment) (o : Site) :
    Measurable (term μ t₀ k I A x o) :=
  (measurable_payoff hμ hi ..).indicator (ha.measurable ..)

theorem measurable_restricted (hμ : ConditionB μ) (hi : MeasurableSet I)
    (ha : Local t₀ A) (g : Grid) (c : Cell) (k : ℕ) (x : Experiment) :
    Measurable (restricted μ t₀ k I g c A x) :=
  Finset.measurable_fun_sum _ fun _ _ => measurable_mass μ _ (measurable_term hμ hi ha ..)

theorem measurableSet_test (hμ : ConditionB μ) (hi : MeasurableSet I)
    (ha : Local t₀ A) (g : Grid) (c : Cell) (k : ℕ) :
    MeasurableSet (Test μ t₀ k I g c A) :=
  (measurableSet_lt measurable_const (measurable_restricted hμ hi ha g c k .ordinary)).union
    (measurableSet_lt measurable_const (measurable_restricted hμ hi ha g c k .displaced))

theorem term_eq (μ : Measure ℝ) [IsProbabilityMeasure μ] (ha : Local t₀ A)
    (hl : t₀ < layer o ∧ layer o ≤ 0) (k : ℕ) (I : Set ℝ) (x : Experiment)
    (z z' : Data) (hz : Same t₀ z z') :
    term μ t₀ k I A x o z = term μ t₀ k I A x o z' := by
  simp only [term,indicator_apply,ha.congr x o z z' hz]
  cases x
  · simp only [Reports.payoff,indicator,selection,mem_ofPred,hz.meeting,hz.ordinaryDiff]
  simp only [Reports.payoff,hz.sourcePayoff μ hl.1 hl.2 k I]

theorem test_of_term (ho : o ∈ g.sites c)
    (h : 0 < mass μ (g.box c) (term μ t₀ k I A x o) z) :
    z ∈ Test μ t₀ k I g c A := by
  have hx : 0 < restricted μ t₀ k I g c A x z :=
    h.trans_le (Finset.single_le_sum (f:=fun p => mass μ (g.box c) (term μ t₀ k I A x p) z)
      (fun _ _ => bot_le) ho)
  cases x
  · exact Or.inl hx
  exact Or.inr hx

theorem exists_filling (ht : z ∈ Test μ t₀ k I g c A) :
    ∃ x : Experiment, ∃ o ∈ g.sites c, ∃ η : BlockDensity.ArrayEnv,
      ReportMarks.resample (g.box c) z η ∈ A x o ∧
      0 < payoff μ t₀ k I x o (resample (g.box c) z η) := by
  have he : ∃ x, 0 < restricted μ t₀ k I g c A x z :=
    ht.elim (fun h => ⟨.ordinary,h⟩) (fun h => ⟨.displaced,h⟩)
  obtain ⟨x,hx⟩ := he
  refine ⟨x,?_⟩
  by_contra! h
  apply hx.ne'
  refine Finset.sum_eq_zero fun o ho => ?_
  have hz (η : BlockDensity.ArrayEnv) : term μ t₀ k I A x o (resample (g.box c) z η) = 0 := by
    simp only [term,indicator_apply]
    split_ifs <;> try rfl
    exact le_antisymm (h o ho η (by assumption)) bot_le
  simp only [mass,hz,lintegral_zero]

end LPP.Old
