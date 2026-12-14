module

public import LPP.TestPieces.Basic

/-! # Reducing tests of traces to countably many finite restrictions -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.TestPieces
open BlockDensity Walk RewardTubes Priced TestLayers

variable {D : Set Site} {s t l r : ℤ} {μ : Measure ℝ} {o : Option Site} {d b A : ℝ}

theorem reads_all {α : Type*} [Countable α] {P : ArrayEnv → α → Prop}
    (h : ∀ a, Reads D {ω | P ω a}) : Reads D {ω | ∀ a, P ω a} := by
  simpa only [ofPred_forall] using (Reads.iInter h)

theorem reads_const (p : Prop) (D : Set Site) : Reads D {_ω : ArrayEnv | p} := by
  by_cases hp : p
  · exact ⟨by simp [hp],fun _ _ _ => Iff.rfl⟩
  exact ⟨by simp [hp],fun _ _ _ => Iff.rfl⟩

theorem reads_imp {p : Prop} {P : ArrayEnv → Prop} (h : p → Reads D {ω | P ω}) :
    Reads D {ω | p → P ω} := by
  by_cases hp : p
  · simpa [hp] using h hp
  simpa [hp] using reads_const True D

theorem reads_pair {p : Prop} {P : ArrayEnv → Prop} (h : Reads D {ω | P ω}) :
    Reads D {ω | p ∧ P ω} := (reads_const p D).inter h

def clip (s t : ℤ) (f : Finset.Icc s t → ℤ) : Trace :=
  fun i => if hi : i ∈ Finset.Icc s t then f ⟨i,hi⟩ else 0

theorem reads_exists_trace {P : ArrayEnv → Trace → Prop}
    (h : ∀ π, Reads D {ω | P ω π})
    (he : ∀ ω π τ, EqOn π τ (Icc s t) → (P ω π ↔ P ω τ)) :
    Reads D {ω | ∃ π, P ω π} := by
  have hh : {ω | ∃ π, P ω π} =
      ⋃ f : Finset.Icc s t → ℤ, {ω | P ω (clip s t f)} := by
    ext ω
    simp only [mem_ofPred_eq,mem_iUnion]
    constructor
    · rintro ⟨π,hπ⟩
      refine ⟨fun i => π i, (he ω π _ ?_).mp hπ⟩
      intro i hi
      simp [clip,Finset.mem_Icc.mpr hi]
    exact fun ⟨f,hf⟩ => ⟨_,hf⟩
  exact ⟨hh.symm ▸ (MeasurableSet.iUnion fun f => (h (clip s t f)).1),
    fun _ _ hx => exists_congr fun π => (h π).2 _ _ hx⟩

theorem reads_all_trace {P : ArrayEnv → Trace → Prop}
    (h : ∀ π, Reads D {ω | P ω π})
    (he : ∀ ω π τ, EqOn π τ (Icc s t) → (P ω π ↔ P ω τ)) :
    Reads D {ω | ∀ π, P ω π} := by
  have hh := reads_exists_trace (P := fun ω π => ¬ P ω π)
    (fun π => reads_compl (h π)) (fun ω π τ heq => not_congr (he ω π τ heq))
  convert reads_compl hh using 1
  ext ω
  simp

theorem measurable_value (μ : Measure ℝ) (o : Option Site) (z : Site) :
    Measurable (fun ω => value μ o ω z) := by
  cases o with
  | none => exact measurable_pi_apply _
  | some a =>
    simp only [value]
    by_cases h : z = a ∨ z = ReportMarks.right a
    · simp only [h,ite_true]
      exact (ProbabilityTheory.monotone_cdf μ).measurable.comp (measurable_pi_apply z)
    simp only [h,ite_false]
    exact measurable_pi_apply _

theorem reads_energy (hl : l ≤ s) (hr : t ≤ r)
    (μ : Measure ℝ) (o : Option Site) (d b A : ℝ) (π : Trace) {E : Set ℝ} (he : MeasurableSet E) :
    Reads (layers l r) {ω | energy μ o ω d b A s t π ∈ E} := by
  have hm : Measurable (fun ω => energy μ o ω d b A s t π) := by
    unfold energy Walk.arrival
    exact (((Finset.measurable_fun_sum _ fun _ _ => measurable_value ..).sub
      measurable_const).sub measurable_const).div_const _
  refine ⟨he.preimage hm,?_⟩
  intro ω η h
  have ha : Walk.arrival μ o ω s t π = Walk.arrival μ o η s t π := by
    refine Finset.sum_congr rfl fun i hi => ?_
    obtain ⟨h₁,h₂⟩ := Finset.mem_Ioc.mp hi
    have heq := h (vertex π i) (by
      rw [layers,mem_ofPred_eq,layer_vertex]
      exact ⟨hl.trans_lt h₁,h₂.trans hr⟩)
    cases o <;> simp only [value,heq]
  simp only [mem_ofPred_eq,energy,ha]

end LPP.TestPieces
