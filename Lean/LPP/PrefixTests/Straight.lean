module

public import LPP.PrefixTests.Stable
public import LPP.Finer.Regular
public import LPP.CommonPrefix.Rectangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The four regularity tests on the prefix, pp. 124–125 and 128–129 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

open TestPieces Walk

variable {p : Plan} {μ : Measure ℝ} {ω : ArrayEnv} {s t : ℤ}

def straight (μ : Measure ℝ) (p : Plan) (s t : ℤ) :=
  {ω | Regular μ none ω p.f.X p.f.d p.f.b p.f.A p.f.b₀ p.f.γ p.C 2 p.f.m s t}

def middle (μ : Measure ℝ) (p : Plan) :=
  {ω | ∀ o, p.f.Completion μ o ω}

theorem reads_middle (μ : Measure ℝ) (hp : p.Sized) :
    Reads (layers p.f.l p.f.r) (middle μ p) := by
  let D := ({p.f.R,-p.f.R,2*p.f.R,-(2*p.f.R)} : Finset ℝ)
  let V := fun u (o : Option Site) =>
    {ω | Regular μ o ω (fun a => p.f.X a-u) p.f.d p.f.b p.f.A p.f.b₀
      p.f.γ p.f.C₀ 3 p.f.m p.f.l p.f.r}
  unfold middle
  apply reads_all
  intro o
  have he : {ω | p.f.Completion μ o ω} =
      {ω | Regular μ o ω p.f.X p.f.d p.f.b p.f.A p.f.b₀ p.f.γ p.f.C₁
        (p.f.R+3) p.f.m p.f.l p.f.r} ∩
      (⋂ u : D, V u o) := by
    ext ξ
    simp only [mem_ofPred_eq, mem_inter_iff,mem_iInter]
    constructor
    · intro h
      refine ⟨h.main,?_⟩
      rintro ⟨u,hu⟩
      have hh : u = p.f.R ∨ u = -p.f.R ∨ u = 2*p.f.R ∨ u = -(2*p.f.R) := by
        simpa [D] using hu
      have hr := hp.good.pos
      apply h.side
      rcases hh with rfl | rfl | rfl | rfl <;>
        simp [abs_of_pos hr,abs_of_pos (show 0 < 2*p.f.R by positivity)]
    rintro ⟨hm,hs⟩
    refine ⟨hm,?_⟩
    intro u hu
    have hh : u ∈ D := by
      simp only [D,Finset.mem_insert,Finset.mem_singleton]
      rcases le_total 0 u with he|he
      · rw [abs_of_nonneg he] at hu
        tauto
      rw [abs_of_nonpos he] at hu
      rcases hu with he|he
      · right; left; linarith
      right; right; right; linarith
    exact hs ⟨u,hh⟩
  rw [he]
  exact (reads_regular ..).inter (Reads.iInter fun _ => reads_regular ..)

theorem straight_control (h : ω ∈ straight μ p s t) :
    p.Control μ ω s t p.C := by
  simp only [straight,mem_ofPred_eq] at h
  exact h.upper

theorem straight_leg (h : ω ∈ straight μ p s t) (ht : p.f.m ≤ (t:ℝ)-s)
    {x y : Site} (hx : layer x = s) (hy : layer y = t)
    (hx' : |p.f.X x| ≤ 2) (hy' : |p.f.X y| ≤ 2) (hs : s ≤ t) :
    p.Leg μ none ω x y (-p.C) := by
  simp only [straight,mem_ofPred_eq] at h
  obtain ⟨π,hπ,h₀,h₁,h₂⟩ := h.lower x y hx.ge hy.le (by rwa [hx,hy]) hx' hy'
  exact ⟨π,⟨by omega,hπ,h₀,h₁⟩,h₂⟩

theorem durations (hp : p.Sized) :
    p.f.m ≤ (p.t₁:ℝ)-p.bottom ∧ p.f.m ≤ (p.s₀:ℝ)-p.t₂ := by
  have h : p.f.a ≤ p.t₁-p.bottom ∧ p.f.a ≤ p.s₀-p.t₂ := by
    have := hp.good.grid.T_eq
    have := hp.good.grid.h_even
    have := hp.short
    have := hp.good.short
    have := hp.good.margin
    unfold Plan.bottom Plan.s₀ Plan.t₁ Plan.t₂ Grid.bottom Frame.l
    omega
  exact ⟨hp.good.gap.trans (by exact_mod_cast h.1), hp.good.gap.trans (by exact_mod_cast h.2)⟩

end LPP.PrefixTests
