module

public import LPP.CommonPrefix.Sample
public import LPP.CommonPrefix.Lists
public import LPP.TerminalRoute.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Inserting a new descendant before or after translating the prefix -/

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

open Refinements (View Reference)
open ReportMarks (resample measurable_resample)
open TerminalRoute (fresh freshQ Refill)
variable {zₘ z' : Data} {V : View} {g : Grid} {d : Cell}
    {P₀' z₀ ℓ : ℝ} {r : Targets.Frame} {η : ArrayEnv}

theorem Sized.hidden_time (h : p.Sized) (hx : x ∈ p.f.small) : layer x ≤ p.t₃ := by
  have h₁ := (h.good.small_large hx).1.2
  have ht := h.times
  have hh := h.good.margin
  unfold Frame.hi at h₁
  omega

theorem Sized.shifted_subset (h : p.Sized) (hp : p.f.g.Principal)
    (hg : g.Valid) (hn : g.Nested p.f.g) (hd : g.ancestor p.f.g d = p.f.c)
    (c : Cell) :
    g.box (d+g.locate (p.offset c)) ⊆ p.f.g.box c := by
  have hv := h.good.grid
  have hw := hp.period hv p.f.c c
  have hi := hn.box_subset hg hv (d+g.locate (p.offset c))
  rw [Plan.offset,hn.toRefines.ancestor_add hg hv hw,hd,hp.shift hv] at hi
  exact hi

theorem Sized.splice_sample (h : p.Sized) (hp : p.f.g.Principal)
    (hg : g.Valid) (hn : g.Nested p.f.g) (hd : g.ancestor p.f.g d = p.f.c)
    (hs : g.box d ⊆ p.f.small) (V : View) (ω η ξ : ArrayEnv) :
    resample (g.box (d+g.locate (p.offset V.c))) (p.sample V ω η)
      (translate (-(p.offset V.c)) ξ) =
      p.sample V (splice (g.box d) (ω,ξ)) η := by
  have hw := hn.toRefines.period (hp.period h.good.grid p.f.c V.c)
  have ht := h.times
  rw [sample,sample,Reports.resample_nested (h.shifted_subset hp hg hn hd V.c)]
  apply congrArg
  funext a
  obtain ⟨b,rfl⟩ : ∃ b, a = b + p.offset V.c := ⟨a-p.offset V.c,(sub_add_cancel ..).symm⟩
  by_cases hx : b ∈ g.box d
  · have hx' : b+p.offset V.c ∈ g.box (d+g.locate (p.offset V.c)) := (hw.box hg _ _).mpr hx
    have hh : b+p.offset V.c ∉ fresh (p.move V.c) := by
      intro ha
      have he := ha.2.1
      have he' := h.hidden_time (hs hx)
      rw [(p.aligned V.c).s₁,Grid.layer_shift] at he
      omega
    simp [Reference.assemble,splice,translate,hx',hh,hx]
  have hx' : b+p.offset V.c ∉ g.box (d+g.locate (p.offset V.c)) :=
    mt (hw.box hg _ _).mp hx
  simp [Reference.assemble,splice,translate,hx',hx]

end Plan
end LPP.CommonPrefix
