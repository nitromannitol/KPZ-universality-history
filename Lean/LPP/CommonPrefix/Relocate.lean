module

public import LPP.CommonPrefix.AlignMatrix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Sharing the first and last additive rectangles -/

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

variable {q : Plan} {w : Site} {z' : Data} {o' : Option Site}
    {A B : ℤ → ℝ} {t₀' : ℤ} {P₀' : ℝ}

/-- The normalized heights across J₀ differ by an additive constant. -/
def Initial (p q : Plan) (μ : Measure ℝ) (w : Site) (o o' : Option Site)
    (z z' : Data) (t₀ t₀' : ℤ) (P₀ P₀' : ℝ) :=
  ∀ m n, p.cut p.s₀ 0 m → p.cut p.s₀ 0 n →
    p.height μ o z t₀ P₀ (site m p.s₀)-p.height μ o z t₀ P₀ (site n p.s₀) =
      q.height μ o' z' t₀' P₀' (site (m+w.1) q.s₀)-
      q.height μ o' z' t₀' P₀' (site (n+w.1) q.s₀)

theorem Ready.initial (h : p.Ready μ o z t₀ P₀) (h' : q.Ready μ o' z' t₀' P₀')
    (ha : p.Aligned q w) (hω : p.Same w z.2 z'.2 p.t₂ p.s₀)
    (hc : q.C = p.C)
    (h₁ : 2*p.C+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2))
    (h₂ : 2*q.C+2*q.f.γ ≤ q.f.b₀*(q.f.g.D-2))
    (hm : p.Matrix μ z.2 p.t₂ p.s₀ 0 A B) :
    p.Initial q μ w o o' z z' t₀ t₀' P₀ P₀' := by
  have hh := h'.tested.first
  rw [hc] at hh h₂
  have hm' := hm.relocate h.tested.size h'.tested.size ha ha.t₂ ha.s₀ hω h.tested.first hh
    h₁ h₂ (by norm_num) h.tested.size.times.2.2.1.le
    (fun _ _ hi hj => h.links.first _ _ (layer_site ..) (layer_site ..) hi hj)
  intro m n hu hv
  have he : q.cut q.s₀ 0 (m+w.1) := by rw [ha.s₀,ha.cut]; exact hu
  have hf : q.cut q.s₀ 0 (n+w.1) := by rw [ha.s₀,ha.cut]; exact hv
  rw [h.first_difference hm hu hv,h'.first_difference hm' he hf,
    add_sub_cancel_right,add_sub_cancel_right]

/-- On the last rectangle even the options may differ. -/
theorem Ready.relative (h : p.Ready μ o z t₀ P₀) (h' : q.Ready μ o' z' t₀' P₀')
    (ha : p.Aligned q w) (hω : p.Same w z.2 z'.2 p.t₃ p.s₁)
    (hm : p.Matrix μ z.2 p.t₃ p.s₁ (p.side i) A B)
    {m : ℤ} (hu : p.cut p.s₁ (p.side i) m) :
    p.rel μ o z t₀ P₀ i m = q.rel μ o' z' t₀' P₀' i (m+w.1) := by
  have hm' := hm.relocate h.tested.size h'.tested.size ha ha.t₃ ha.s₁ hω
    h.tested.last h'.tested.last (by simpa using h.room) (by simpa using h'.room)
    (h.tested.size.side_le i) h.tested.size.times.2.2.2.2.2.2.1.le
    (fun _ _ hi hj => h.links.last i _ _ (layer_site ..) (layer_site ..) hi hj)
  rw [← ha.sides] at hm'
  have he : q.cut q.s₁ (q.side i) (m+w.1) := by rw [ha.sides,ha.s₁,ha.cut]; exact hu
  rw [h.rel_eq hm hu,h'.rel_eq hm' he,ha.reference,add_sub_cancel_right,add_sub_cancel_right]

end Plan
end LPP.CommonPrefix
