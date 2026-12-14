module

public import LPP.TerminalRoute.Proposition
public import LPP.BoundaryTest.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Applying the old report test and passing the exterior test to exposed data -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

open ReportMarks (Data)

variable {t₀ i l : ℤ} {P₀ ZY : ℝ} {z z' : Data} {e : Bool} {a' b' : Site}

variable {L : Bool → ℤ → ℝ}

open Priced ReportLaw Reports
open ReportMarks (resample)
open Refinements

variable [IsProbabilityMeasure μ] {ℓ L₀ ε a₀ : ℝ} {n : ℤ}

theorem response_mem_of_payoff {x : Experiment} {a : Site} {I : Set ℝ}
    (h : 0 < payoff μ t₀ k I x a z) :
    response μ (BoundaryTest.selected x a) z t₀ k ∈ I := by
  cases x
  · by_contra hb
    have he : z ∉ selection t₀ k a I := fun hx => hb hx.2
    rw [payoff,indicator_of_notMem he] at h
    exact lt_irrefl _ h
  by_contra hb
  have he : z ∉ {y | ReportMarks.success μ t₀ k a y ∧ ReportMarks.markedDiff μ t₀ k a y ∈ I} :=
    fun hx => hb hx.2
  rw [payoff,ReportMarks.sourcePayoff,indicator_of_notMem he] at h
  exact lt_irrefl _ h

theorem of_test (hs : Sized p r) (hl : L₀+1 ≤ r.p.z₂)
    (h : ((false,p.f.c,n),z) ∈ BoundaryTest.test μ t₀ k p.f.g p.f.d p.f.b p.f.A L₀ p.B₀ ℓ) :
    ∃ (sel : Option Site) (zₘ : Data) (P₀ : ℝ),
      Old p r μ sel zₘ t₀ P₀ k (n*ℓ) ℓ ∧ Replacement p.f.g p.f.c z zₘ ∧
      response μ sel zₘ t₀ k ∈ Ico ((n:ℝ)*ℓ) (n*ℓ+ℓ) := by
  obtain ⟨x,a,_,zₘ,ho,hpay,hr⟩ := BoundaryTest.exists_old h
  obtain ⟨P₀,h₀⟩ := exists_old hs ho hl h.2.2.2.1 h.2.2.1
  refine ⟨_,zₘ,P₀,h₀,⟨(hr 0).input.symm,?_⟩,response_mem_of_payoff hpay⟩
  intro b hb
  simpa only [resample,splice,hb,↓reduceIte] using ((hr 0).outside b hb).symm

/-- Proposition 8.2 supplies a test on layers strictly above the last
prefix cut and outside the reporting box. No information in the box is needed. -/
theorem Sized.exterior (h : Sized p r) {E : Set ArrayEnv}
    (he : Reads (layers r.p.t₀ (r.p.t₀+r.p.total) \ fresh p) E) :
    Reads (layers p.s₁ (top p) \ p.f.g.box p.f.c) E := by
  rw [h.stop,h.start] at he
  refine he.mono ?_
  exact fun _ hx => ⟨hx.1,fun hy => hx.2 ⟨hy,hx.1⟩⟩

theorem Sized.exposed (h : Sized p r) (hl : t₀ < p.bottom) (hu : top p ≤ 0)
    {E : Set ArrayEnv} (he : Reads (layers r.p.t₀ (r.p.t₀+r.p.total) \ fresh p) E)
    (z : Data) :
    (expose t₀ (p.f.g.box p.f.c) z).2 ∈ E ↔ z.2 ∈ E := by
  apply (h.exterior he).2
  intro a ha
  have ht : t₀ ≤ p.s₁ := by have := h.early.times; omega
  have hm : a ∈ layers t₀ 0 \ p.f.g.box p.f.c :=
    ⟨⟨ht.trans_lt ha.1.1,ha.1.2.trans hu⟩,ha.2⟩
  simp [expose,splice,hm]

end LPP.TerminalRoute
