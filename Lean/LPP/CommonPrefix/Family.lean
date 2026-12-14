module

public import LPP.CommonPrefix.Matched
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transport from common matrices to the last comparison -/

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

open Refinements (View)
variable {p' : Plan} {w : Site} {z' : Data} {o' : Option Site}
    {P₀' δ q : ℝ} {V : View} {Z : ArrayEnv → Data} {t₀' : ℤ}

/-- Prefix assumptions in the exterior used for the reference statistics. -/
structure Family (p : Plan) (μ : Measure ℝ) (z : Data) (t₀ : ℤ) (P₀ : ℝ) : Prop where
  ready : ∀ o, Candidate p.f.g p.f.c o → p.Ready μ o z t₀ P₀
  first : ∃ A B, p.Matrix μ z.2 p.t₂ p.s₀ 0 A B
  last : p.LastFlat μ z.2
  space : 2*p.C+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)
  sides : 2*p.α < p.z₀

theorem Family.ordinary (h : p.Family μ z t₀ P₀) :
    p.Ready μ none z t₀ P₀ :=
  h.ready none (by simp [Candidate])

theorem Same.sub (h : p.Same w ω ξ s t) (hu : s ≤ u) (hv : v ≤ t) :
    p.Same w ω ξ u v :=
  fun x h₁ h₂ => h x (hu.trans_lt h₁) (h₂.trans hv)

theorem Ready.relocate_last (h : p.Ready μ o z t₀ P₀) (h' : p'.Ready μ o' z' t₀' P₀')
    (ha : p.Aligned p' w) (hω : p.Same w z.2 z'.2 p.t₃ p.s₁)
    (hl : p.LastFlat μ z.2) :
    p'.LastFlat μ z'.2 := by
  intro i
  obtain ⟨A,B,hm⟩ := hl i
  have h₁ := h.tested.size
  have hs := h₁.times
  rw [ha.sides]
  exact ⟨_,_,hm.relocate h₁ h'.tested.size ha ha.t₃ ha.s₁ hω h.tested.last h'.tested.last
    (by simpa using h.room) (by simpa using h'.room) (h₁.side_le i) (by omega)
    (fun _ _ hi hj => h.links.last i _ _ (layer_site ..) (layer_site ..) hi hj)⟩

theorem Family.compare {c : Cell} (h : p.Family μ z t₀ P₀)
    (h' : ∀ o, Candidate p.f.g p.f.c o →
      (p.move c).Ready μ (moved (p.offset c) o) z' V.t₀ P₀')
    (hω : p.Same (p.offset c) z.2 z'.2 p.t₂ p.s₁)
    (hu : UniqueData μ V.t₀ z') (ht : (p.move c).s₁ ≤ 0)
    (hd : ∀ o, Candidate p.f.g p.f.c o →
      (p.move c).Decision μ (moved (p.offset c) o) z' V P₀' δ q) :
    p.Compared (p.move c) μ (p.offset c) z z' t₀ V P₀ P₀' δ q := by
  have ha := p.aligned c
  have ht' := h.ordinary.tested.size.times
  have hh := h' none (by simp [Candidate])
  have hl := h.ordinary.relocate_last hh ha (hω.sub (by omega) le_rfl) h.last
  refine ⟨hu,hl,ht,h.sides,?_,hd⟩
  intro o ho
  obtain ⟨A,B,hm⟩ := h.first
  exact ⟨h.ready o ho,h' o ho,ha,rfl,hω.sub (by omega) le_rfl,
    (h.ready o ho).initial (h' o ho) ha (hω.sub le_rfl (by omega)) rfl h.space h.space hm⟩

end Plan
end LPP.CommonPrefix
