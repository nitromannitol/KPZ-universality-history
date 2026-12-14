module

public import LPP.PrefixTests.Straight
public import LPP.LastRectangle.Basic
public import LPP.TerminalRoute.Old
public import LPP.CommonPrefix.Family
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # From the four tests to the reference prefix in all options -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

open BoundaryData Walk ReportMarks

variable {μ : Measure ℝ} {z : Data} {t₀ : ℤ} {P₀ C D σ δ : ℝ}
    {p : Plan} {π τ : Trace} {η : ArrayEnv} {w : Cuts} {X : Site → ℝ}

def checks (μ : Measure ℝ) (hp : p.Sized) : Checks p where
  initial := straight μ p p.bottom p.t₁
  first := straight μ p p.t₂ p.s₀ ∩ LastRectangle.firstAdd p
  middle := middle μ p
  last := LastRectangle.last μ p
  left := TestPieces.reads_regular ..
  rect := (TestPieces.reads_regular ..).inter (LastRectangle.reads_firstAdd p)
  inner := reads_middle μ hp
  right := LastRectangle.reads_last ..

theorem links (hp : p.Sized) (h : Qualified (checks μ hp) η) :
    p.Links μ η := by
  obtain ⟨h₁,h₂⟩ := durations hp
  obtain ⟨t₁,_,t₂,-⟩ := hp.times
  have hz : |(0:ℝ)| ≤ 1 := by norm_num
  constructor
  · intro x y hx hy ha hb
    exact straight_leg (p:=p) h.initial h₁ hx hy (ha.trans (by norm_num)) (hp.near hz hb) t₁.le
  · intro x y hx hy ha hb
    exact straight_leg (p:=p) h.first.1 h₂ hx hy (hp.near hz ha) (hp.near hz hb) t₂.le
  exact (LastRectangle.last_of_mem hp h.last).2.1

theorem family (hp : p.Sized) (h : Qualified (checks μ hp) z.2)
    (hi : ∀ o, Candidate p.f.g p.f.c o → p.Input μ o z t₀ P₀)
    (hr : 2*p.C+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)) (hs : 2*p.α < p.z₀) :
    p.Family μ z t₀ P₀ := by
  obtain ⟨h₁,_,h₂,h₃⟩ := LastRectangle.last_of_mem (μ:=μ) hp h.last
  have hl := links hp h
  refine ⟨?_,LastRectangle.first_of_mem hp h.first.2 hl.first,h₃,hr,hs⟩
  intro o ho
  refine ⟨hi o ho,?_,hl,h₂,by linarith only [hr,hp.constant]⟩
  obtain ⟨ξ,hξ,hf⟩ := h.middle
  exact ⟨hp,ho,⟨ξ,hξ o,hf⟩,straight_control h.initial,straight_control h.first.1,
    h₁,h.reward₀,h.reward₁,h.reward₂⟩

theorem from_old {r : Targets.Frame} {sel : Option Site} {k : ℕ} {z₀ ℓ : ℝ} {z' : Data}
    (hp : p.Sized) (h : Qualified (checks μ hp) z'.2)
    (ho : TerminalRoute.Old p r μ sel z t₀ P₀ k z₀ ℓ)
    (he : Replacement p.f.g p.f.c z z')
    (hr : 2*p.C+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)) (hs : 2*p.α < p.z₀) :
    p.Family μ z' t₀ P₀ :=
  family hp h (fun _ hc => ho.input hc he) hr hs

end LPP.PrefixTests
