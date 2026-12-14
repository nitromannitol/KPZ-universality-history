module

public import LPP.CommonPrefix.Couple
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

theorem Coupled.transfer (h : p.Coupled q μ w o o' z z' t₀ t₀' P₀ P₀')
    (hπ : Tight μ o z t₀ t₀ p.s₁ π)
    (hw : p.cut p.s₁ (p.side i) (π p.s₁))
    (hn : p.cut p.s₀ 0 n) :
    p.height μ o z t₀ P₀ (vertex π p.s₁)-p.height μ o z t₀ P₀ (site n p.s₀) =
    q.height μ o' z' t₀' P₀' (site (π p.s₁+w.1) q.s₁)-
      q.height μ o' z' t₀' P₀' (site (n+w.1) q.s₀) ∧
    Tight μ o' z' t₀' q.s₀ q.s₁ (shifted w π) := by
  have h₁ := h.gain hπ hw
  have hh := h.right.tested.size.times
  have ht := h.right.input.before
  obtain ⟨τ,hτ,hτ'⟩ := exists_tight (o := o') (μ := μ) (z := z') (le_refl t₀')
    (by omega : t₀' ≤ q.s₁) (π p.s₁+w.1)
  have hv : q.cut q.s₁ (q.side i) (τ q.s₁) := by
    rw [hτ',h.align.s₁,h.align.sides,h.align.cut]
    exact hw
  have h₂ := (h.symm.gain hτ hv).1
  have h₃ := (h.left.last hπ hw).1
  have h₄ := (h.right.last hτ hv).1
  have h₅ : p.cut p.s₀ 0 (τ q.s₀+(-w).1) := by
    rw [h.align.symm.s₀,h.align.symm.cut]
    exact h₄
  have ha := h.initial _ _ h₃ h₅
  have hb := h.initial _ _ h₃ hn
  have he₁ : shifted w π q.s₁ = π p.s₁+w.1 := by rw [h.align.s₁,shifted_eval]
  have he₂ : shifted w π q.s₀ = π p.s₀+w.1 := by rw [h.align.s₀,shifted_eval]
  have he₃ : shifted (-w) τ p.s₁ = π p.s₁ := by
    have he : shifted (-w) τ p.s₁ = τ q.s₁+(-w).1 := by rw [h.align.symm.s₁,shifted_eval]
    rw [he,hτ']; simp
  have he₄ : shifted (-w) τ p.s₀ = τ q.s₀+(-w).1 := by rw [h.align.symm.s₀,shifted_eval]
  simp only [vertex,he₁,he₂] at h₁
  simp only [vertex,he₃,he₄,hτ'] at h₂
  rw [show τ q.s₀+(-w).1+w.1 = τ q.s₀ by simp] at ha
  constructor
  · unfold vertex
    linarith only [h₁.1,h₂,ha,hb]
  apply h₁.2
  linarith only [h₁.1,h₂,ha]

end Plan
end LPP.CommonPrefix
