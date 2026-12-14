module

public import LPP.CommonPrefix.Unique
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Relative heights in the three output windows -/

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

variable {τ : Trace} {A B : ℤ → ℝ} {m n : ℤ}

/-- Deterministic hypotheses for one option and one fresh realization.
The two additive rectangles are separate, since their output functions
must also be compared across realizations. -/
structure Ready (p : Plan) (μ : Measure ℝ) (o : Option Site) (z : Data)
    (t₀ : ℤ) (P₀ : ℝ) : Prop where
  input : p.Input μ o z t₀ P₀
  tested : p.Tested μ o z.2
  links : p.Links μ z.2
  opposite : p.Opposite μ z.2
  room : 2+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)

theorem Ready.first (h : p.Ready μ o z t₀ P₀)
    (hπ : Tight μ o z t₀ t₀ p.s₀ π) (hw : p.cut p.s₀ 0 (π p.s₀)) :
    p.cut p.t₂ 0 (π p.t₂) :=
  h.input.force_window h.tested h.links hπ hw

theorem Ready.last (h : p.Ready μ o z t₀ P₀)
    (hπ : Tight μ o z t₀ t₀ p.s₁ π) (hw : p.cut p.s₁ (p.side i) (π p.s₁)) :
    p.cut p.s₀ 0 (π p.s₀) ∧ p.cut p.t₃ (p.side i) (π p.t₃) ∧
      Within p.f.X p.s₀ p.s₁ p.f.g.D π :=
  h.input.visible h.tested h.links h.opposite h.room hπ hw

theorem Ready.first_difference (h : p.Ready μ o z t₀ P₀)
    (ha : p.Matrix μ z.2 p.t₂ p.s₀ 0 A B) (hm : p.cut p.s₀ 0 m) (hn : p.cut p.s₀ 0 n) :
    p.height μ o z t₀ P₀ (site m p.s₀) - p.height μ o z t₀ P₀ (site n p.s₀) = B m-B n := by
  have ht := h.tested.size.times
  have hb := h.input.before
  obtain ⟨π,hπ,rfl⟩ := exists_tight (o := o) (μ := μ) (z := z)
    (le_refl t₀) (by omega : t₀ ≤ p.s₀) m
  obtain ⟨τ,hτ,rfl⟩ := exists_tight (o := o) (μ := μ) (z := z)
    (le_refl t₀) (by omega : t₀ ≤ p.s₀) n
  have hl : t₀ ≤ p.t₂ := by omega
  exact (ha.outputs h.tested.size h.tested.candidate (Or.inl (by omega)) hl (by omega)
    (hπ.sub hl le_rfl) (h.first hπ hm) hm (hτ.sub hl le_rfl) (h.first hτ hn) hn P₀).1

theorem Ready.last_difference (h : p.Ready μ o z t₀ P₀)
    (ha : p.Matrix μ z.2 p.t₃ p.s₁ (p.side i) A B)
    (hm : p.cut p.s₁ (p.side i) m) (hn : p.cut p.s₁ (p.side i) n) :
    p.height μ o z t₀ P₀ (site m p.s₁) - p.height μ o z t₀ P₀ (site n p.s₁) = B m-B n := by
  have ht := h.tested.size.times
  have hb := h.input.before
  obtain ⟨π,hπ,rfl⟩ := exists_tight (o := o) (μ := μ) (z := z)
    (le_refl t₀) (by omega : t₀ ≤ p.s₁) m
  obtain ⟨τ,hτ,rfl⟩ := exists_tight (o := o) (μ := μ) (z := z)
    (le_refl t₀) (by omega : t₀ ≤ p.s₁) n
  have hl : t₀ ≤ p.t₃ := by omega
  exact (ha.outputs h.tested.size h.tested.candidate (Or.inr (by omega)) hl (by omega)
    (hπ.sub hl le_rfl) (h.last hπ hm).2.1 hm (hτ.sub hl le_rfl) (h.last hτ hn).2.1 hn P₀).1

theorem Ready.ancestor (h : p.Ready μ o z t₀ P₀)
    (ha : p.Matrix μ z.2 p.t₃ p.s₁ (p.side i) A B)
    (hu : Unique μ o z t₀) (ht' : p.s₁ ≤ 0)
    (hπ : Tight μ o z t₀ t₀ p.s₁ π) (hw : p.cut p.s₁ (p.side i) (π p.s₁))
    (hτ : Tight μ o z t₀ t₀ p.s₁ τ) (hw' : p.cut p.s₁ (p.side i) (τ p.s₁)) :
    EqOn π τ (Icc t₀ p.t₃) := by
  have ht := h.tested.size.times
  have hb := h.input.before
  have hl : t₀ ≤ p.t₃ := by omega
  have he := ha.same_input h.tested.size h.tested.candidate (Or.inr (by omega)) hl (by omega)
    ht' hu (hπ.sub hl le_rfl) (h.last hπ hw).2.1 hw (hτ.sub hl le_rfl) (h.last hτ hw').2.1 hw'
  exact hu.eqOn (hπ.sub le_rfl (by omega)) (hτ.sub le_rfl (by omega)) (by omega) le_rfl he

theorem Ready.close (h : p.Ready μ o z t₀ P₀) (hm : p.cut p.s₁ (p.side i) m) :
    |p.height μ o z t₀ P₀ (site m p.s₁) - p.total μ o z.2| ≤ p.B := by
  have ht := h.tested.size.times
  have hb := h.input.before
  obtain ⟨π,hπ,rfl⟩ := exists_tight (o := o) (μ := μ) (z := z)
    (le_refl t₀) (by omega : t₀ ≤ p.s₁) m
  exact (h.input.force_all h.tested h.links hπ hm).1

theorem Ready.close_pair {j : Bool} (h : p.Ready μ o z t₀ P₀)
    (hm : p.cut p.s₁ (p.side i) m) (hn : p.cut p.s₁ (p.side j) n) :
    |p.height μ o z t₀ P₀ (site m p.s₁)-p.height μ o z t₀ P₀ (site n p.s₁)| ≤ 2*p.B := by
  rw [two_mul]
  exact (abs_sub_le _ (p.total μ o z.2) _).trans
    (add_le_add (h.close hm) ((abs_sub_comm ..).trans_le (h.close hn)))

end Plan
end LPP.CommonPrefix
