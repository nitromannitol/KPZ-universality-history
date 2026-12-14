module

public import LPP.CommonPrefix.Assembled
public import LPP.CommonPrefix.Lists
public import LPP.TerminalRoute.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The left and right probes of a common filling -/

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

def sample (p : Plan) (V : View) (ω η : ArrayEnv) :=
  resample (p.f.g.box V.c) V.z
    (Reference.assemble (p.offset V.c) (fresh (p.move V.c)) (ω,η))

def source (p : Plan) (z : Data) (ω : ArrayEnv) :=
  resample (p.f.g.box p.f.c) z ω

def Stable (p : Plan) (μ : Measure ℝ) (z : Data) (t₀ : ℤ) (P₀ : ℝ) (ω : ArrayEnv) :=
  ∀ ξ : ArrayEnv, EqOn ω ξ p.f.smallᶜ → p.Family μ (p.source z ξ) t₀ P₀

def Prepared (p : Plan) (μ : Measure ℝ) (V : View) (P₀' : ℝ) (ω : ArrayEnv) :=
  ∀ ξ : ArrayEnv, EqOn ω ξ p.f.smallᶜ → ∀ η : ArrayEnv,
    ∀ o, Candidate p.f.g p.f.c o →
      (p.move V.c).Ready μ (moved (p.offset V.c) o) (p.sample V ξ η) V.t₀ P₀'

def prices (p : Plan) (μ : Measure ℝ) (z : Data) (t₀ : ℤ) (P₀ : ℝ) (V : View)
    (ω : ArrayEnv) := p.lists μ t₀ P₀ (p.offset V.c) (p.source z ω)

theorem Stable.full (h : p.Stable μ z t₀ P₀ ω) :
    p.Family μ (p.source z ω) t₀ P₀ := h _ (fun _ _ => rfl)

theorem Sized.sample_same (h : p.Sized) (hp : p.f.g.Principal) (z : Data) (V : View)
    (ω η : ArrayEnv) :
    p.Same (p.offset V.c) (p.source z ω).2 (p.sample V ω η).2 p.t₂ p.s₁ :=
  h.assembled (D:=fresh (p.move V.c)) (V:=V) hp (fun _ hx => hx.2.1) z ω η

theorem Sized.sample_last (h : p.Sized) (hp : p.f.g.Principal) (z : Data) (V : View)
    (he : EqOn ω ξ p.f.smallᶜ) (η : ArrayEnv) :
    p.Same (p.offset V.c) (p.source z ω).2 (p.sample V ξ η).2 p.t₃ p.s₁ := by
  intro a ha hb hx
  have ht := h.times
  have hn : a ∉ p.f.small := by
    intro hm
    have he' := (h.good.small_large hm).1.2
    have hh := h.good.margin
    unfold Frame.hi at he'
    omega
  have hv := h.sample_same hp z V ξ η a (by omega) hb hx
  simpa only [source,resample,splice,he hn] using hv

theorem Family.prices (h : p.Family μ (p.source z ω) t₀ P₀)
    (hg : p.f.g.Principal) (he : EqOn ω ξ p.f.smallᶜ)
    (h' : (p.move V.c).Ready μ o (p.sample V ξ η) V.t₀ P₀') :
    TerminalRoute.Lists (p.move V.c) μ o (p.sample V ξ η) V.t₀ P₀'
      (p.prices μ z t₀ P₀ V ω) :=
  h.ordinary.lists h' (p.aligned V.c) (h.ordinary.tested.size.sample_last hg z V he η) h.last

theorem Family.prices_le (h : p.Family μ (p.source z ω) t₀ P₀)
    (V : View) (i : Bool) (n : ℤ)
    (hn : (p.move V.c).cut (p.move V.c).s₁ ((p.move V.c).side i) n) :
    |p.prices μ z t₀ P₀ V ω i n| ≤ 2*(p.move V.c).B := by
  have ha := p.aligned V.c
  apply h.ordinary.abs_rel
  rw [← ha.cut,sub_add_cancel,← ha.s₁,← ha.sides]
  exact hn

end Plan
end LPP.CommonPrefix
