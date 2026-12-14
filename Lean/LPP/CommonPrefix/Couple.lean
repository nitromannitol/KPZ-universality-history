module

public import LPP.CommonPrefix.Relocate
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


structure Coupled (p q : Plan) (μ : Measure ℝ) (w : Site) (o o' : Option Site)
    (z z' : Data) (t₀ t₀' : ℤ) (P₀ P₀' : ℝ) : Prop where
  left : p.Ready μ o z t₀ P₀
  right : q.Ready μ o' z' t₀' P₀'
  align : p.Aligned q w
  option : o' = moved w o
  shared : p.Same w z.2 z'.2 p.s₀ p.s₁
  initial : p.Initial q μ w o o' z z' t₀ t₀' P₀ P₀'

theorem Coupled.symm (h : p.Coupled q μ w o o' z z' t₀ t₀' P₀ P₀') :
    q.Coupled p μ (-w) o' o z' z t₀' t₀ P₀' P₀ := by
  refine ⟨h.right,h.left,h.align.symm,by simp [h.option],?_,?_⟩
  · rw [h.align.s₀,h.align.s₁]
    exact h.shared.symm h.align
  intro m n hm hn
  have h₁ : p.cut p.s₀ 0 (m+(-w).1) := by
    rw [h.align.symm.s₀,h.align.symm.cut]; exact hm
  have h₂ : p.cut p.s₀ 0 (n+(-w).1) := by
    rw [h.align.symm.s₀,h.align.symm.cut]; exact hn
  simpa using (h.initial _ _ h₁ h₂).symm

theorem Coupled.gain (h : p.Coupled q μ w o o' z z' t₀ t₀' P₀ P₀')
    (hπ : Tight μ o z t₀ t₀ p.s₁ π)
    (hw : p.cut p.s₁ (p.side i) (π p.s₁)) :
    let G := p.height μ o z t₀ P₀ (vertex π p.s₁)-p.height μ o z t₀ P₀ (vertex π p.s₀)
    let G' := q.height μ o' z' t₀' P₀' (vertex (shifted w π) q.s₁)-
      q.height μ o' z' t₀' P₀' (vertex (shifted w π) q.s₀)
    G ≤ G' ∧ (G = G' → Tight μ o' z' t₀' q.s₀ q.s₁ (shifted w π)) := by
  intro G G'
  have hp := h.left.tested.size
  have hq := h.right.tested.size
  have h₁ := h.left.input.before
  have h₂ := h.right.input.before
  have h₃ := hp.times
  have h₄ := hq.times
  have h₅ : t₀ ≤ p.s₀ := by omega
  have h₆ : t₀' ≤ q.s₀ := by omega
  have h₇ : q.s₀ ≤ q.s₁ := by omega
  have ht := hπ.sub h₅ le_rfl
  have hv : Valid o' q.s₀ q.s₁ (shifted w π) := by
    rw [h.option,h.align.s₀,h.align.s₁]
    exact valid_shifted ht.1 w
  have he : q.f.score μ o' z'.2 q.s₀ q.s₁ (shifted w π) = G := by
    rw [h.option,h.align.s₀,h.align.s₁,
      ← h.shared.score h.align (h.left.last hπ hw).2.2]
    exact (tight_iff_gain hp h₅ (by omega) ht.1).mp ht
  exact ⟨he.ge.trans (gain_le hq h₆ h₇ hv z' P₀'),
    fun eq => (tight_iff_gain (P₀ := P₀') hq h₆ h₇ hv).mpr (he.trans eq)⟩

end Plan
end LPP.CommonPrefix
