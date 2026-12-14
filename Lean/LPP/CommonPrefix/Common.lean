module

public import LPP.CommonPrefix.Transport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transporting a maximizing prefix to the other experiment -/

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



variable {τ : Trace} {n : ℤ}


theorem Sized.reference₀ (h : p.Sized) : ∃ n : ℤ, p.cut p.s₀ 0 n := by
  refine ⟨line p.f.g.v (origin (p.f.g.intercept p.f.c) p.f.g.W 0) p.s₀,?_⟩
  rw [cut,Window,X_eq]
  exact ((rounded_error _ _ h.good.grid.W_pos p.s₀ 0).trans h.rounded).trans
    (by linarith only [h.radius.1])

theorem Coupled.reference (h : p.Coupled q μ w o o' z z' t₀ t₀' P₀ P₀')
    (hn : p.cut p.s₀ 0 n) (i : Bool) :
    p.U μ o z t₀ P₀ i - p.height μ o z t₀ P₀ (site n p.s₀) =
    q.U μ o' z' t₀' P₀' i - q.height μ o' z' t₀' P₀' (site (n+w.1) q.s₀) := by
  have ht := h.left.input.before
  have hh := h.left.tested.size.times
  obtain ⟨π,hπ,hπ'⟩ := exists_tight (o := o) (μ := μ) (z := z) (le_refl t₀)
    (by omega : t₀ ≤ p.s₁) (p.ref i)
  have hw : p.cut p.s₁ (p.side i) (π p.s₁) := hπ'.symm ▸ h.left.tested.size.ref_mem i
  have he := (h.transfer hπ hw hn).1
  rw [vertex,hπ',← h.align.reference] at he
  exact he

theorem Coupled.same_m (h : p.Coupled q μ w o o' z z' t₀ t₀' P₀ P₀') :
    p.m μ o z t₀ P₀ = q.m μ o' z' t₀' P₀' := by
  obtain ⟨n,hn⟩ := h.left.tested.size.reference₀
  unfold Plan.m
  linarith only [h.reference hn false,h.reference hn true]

theorem Coupled.same_path (h : p.Coupled q μ w o o' z z' t₀ t₀' P₀ P₀')
    (hπ : Tight μ o z t₀ t₀ p.s₁ π) (hw : p.cut p.s₁ (p.side i) (π p.s₁))
    (hτ : Tight μ o' z' t₀' t₀' q.s₁ τ) (he : τ q.s₁ = π p.s₁+w.1)
    (hu : Unique μ o' z' t₀') (ht : q.s₁ ≤ 0) :
    EqOn (shifted w π) τ (Icc q.s₀ q.s₁) := by
  have h₁ := h.right.tested.size.times
  have h₂ := h.right.input.before
  have hl : t₀' ≤ q.s₀ := by omega
  obtain ⟨n,hn⟩ := h.left.tested.size.reference₀
  exact hu.eqOn (h.transfer hπ hw hn).2 (hτ.sub hl le_rfl) ht hl
    (by rw [he,h.align.s₁,shifted_eval])

end Plan
end LPP.CommonPrefix
