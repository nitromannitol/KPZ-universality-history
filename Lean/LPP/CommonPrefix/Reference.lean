module

public import LPP.CommonPrefix.Relative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # References, output offsets and midpoint displacement -/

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

/-- At a half-integer, line chooses the lower station. -/
def ref (p : Plan) (i : Bool) :=
  line p.f.g.v (origin (p.f.g.intercept p.f.c) p.f.g.W (p.side i)) p.s₁

def U (p : Plan) (μ : Measure ℝ) (o : Option Site) (z : Data)
    (t₀ : ℤ) (P₀ : ℝ) (i : Bool) :=
  p.height μ o z t₀ P₀ (site (p.ref i) p.s₁)

def m (p : Plan) (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ : ℤ) (P₀ : ℝ) :=
  p.U μ o z t₀ P₀ false - p.U μ o z t₀ P₀ true

def rel (p : Plan) (μ : Measure ℝ) (o : Option Site) (z : Data)
    (t₀ : ℤ) (P₀ : ℝ) (i : Bool) (k : ℤ) :=
  p.height μ o z t₀ P₀ (site k p.s₁) - p.U μ o z t₀ P₀ i

theorem Sized.ref_mem (h : p.Sized) (i : Bool) : p.cut p.s₁ (p.side i) (p.ref i) := by
  rw [cut,Window,X_eq,ref]
  exact ((rounded_error _ _ h.good.grid.W_pos p.s₁ _).trans h.rounded).trans
    (by linarith only [h.radius.1])

theorem Ready.abs_m (h : p.Ready μ o z t₀ P₀) :
    |p.m μ o z t₀ P₀| ≤ 2*p.B :=
  h.close_pair (h.tested.size.ref_mem false) (h.tested.size.ref_mem true)

theorem Ready.abs_rel {k : ℤ} (h : p.Ready μ o z t₀ P₀)
    (hk : p.cut p.s₁ (p.side i) k) :
    |p.rel μ o z t₀ P₀ i k| ≤ 2*p.B :=
  h.close_pair hk (h.tested.size.ref_mem i)

theorem Ready.rel_eq {A B : ℤ → ℝ} {k : ℤ} (h : p.Ready μ o z t₀ P₀)
    (ha : p.Matrix μ z.2 p.t₃ p.s₁ (p.side i) A B)
    (hk : p.cut p.s₁ (p.side i) k) :
    p.rel μ o z t₀ P₀ i k = B k - B (p.ref i) :=
  h.last_difference ha hk (h.tested.size.ref_mem i)

theorem Ready.ref_path {A B : ℤ → ℝ} {τ : Trace} (h : p.Ready μ o z t₀ P₀)
    (ha : p.Matrix μ z.2 p.t₃ p.s₁ (p.side i) A B)
    (hu : Unique μ o z t₀) (ht : p.s₁ ≤ 0)
    (hπ : Tight μ o z t₀ t₀ p.s₁ π) (hw : p.cut p.s₁ (p.side i) (π p.s₁))
    (hτ : Tight μ o z t₀ t₀ p.s₁ τ) (he : τ p.s₁ = p.ref i) :
    EqOn π τ (Icc t₀ p.t₃) :=
  h.ancestor ha hu ht hπ hw hτ (he.symm ▸ h.tested.size.ref_mem i)

theorem Ready.distinct {τ : Trace} (h : p.Ready μ o z t₀ P₀)
    (hsep : 2*p.α < p.z₀)
    (hπ : Tight μ o z t₀ t₀ p.s₁ π) (h₁ : p.cut p.s₁ (p.side false) (π p.s₁))
    (hτ : Tight μ o z t₀ t₀ p.s₁ τ) (h₂ : p.cut p.s₁ (p.side true) (τ p.s₁)) :
    π p.t₃ ≠ τ p.t₃ := by
  intro he
  have h₃ := (h.last hπ h₁).2.1
  have h₄ := (h.last hτ h₂).2.1
  rw [he] at h₃
  simp only [cut,Window,side,Bool.false_eq_true,↓reduceIte,abs_le] at h₃ h₄
  linarith only [hsep,h₃.2,h₄.1]

end Plan
end LPP.CommonPrefix
