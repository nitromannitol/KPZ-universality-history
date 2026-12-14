module

public import LPP.CommonPrefix.Rectangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Common height differences and a common maximizing station -/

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

variable {w : ℝ} {A B : ℤ → ℝ} {m n : ℤ} {τ : Trace}

/-- Tightness and the energy identity are equivalent also at a marked cut. -/
theorem tight_iff_gain (hg : p.Sized) (hs : t₀ ≤ s) (ht : s ≤ t) (hv : Valid o s t π) :
    Tight μ o z t₀ s t π ↔ p.f.score μ o z.2 s t π =
      p.height μ o z t₀ P₀ (vertex π t) - p.height μ o z t₀ P₀ (vertex π s) := by
  rw [tight_iff hs ht hv]
  simp only [Frame.score,energy,height,P,BoundaryData.Z,Walk.layer_vertex,Walk.fst_vertex,
    ← sub_div,div_left_inj₀ hg.cost.ne']
  constructor <;> intro h <;> linarith only [h]

theorem gain_le (hg : p.Sized) (hs : t₀ ≤ s) (ht : s ≤ t)
    (hv : Valid o s t π) (z : Data) (P₀ : ℝ) :
    p.f.score μ o z.2 s t π ≤
      p.height μ o z t₀ P₀ (vertex π t) - p.height μ o z t₀ P₀ (vertex π s) := by
  unfold height P
  exact (energy_le μ z p.f.d p.f.b hg.cost hs ht hv).trans_eq (by ring)

theorem Matrix.output_le (h : p.Matrix μ z.2 s t w A B) (hg : p.Sized)
    (ho : Candidate p.f.g p.f.c o) (hfree : t ≤ p.f.l ∨ p.f.r ≤ s)
    (hs : t₀ ≤ s) (ht : s ≤ t)
    (hπ : Tight μ o z t₀ s t π) (h₁ : p.cut s w (π s)) (h₂ : p.cut t w (π t))
    (hn : p.cut t w n) (P₀ : ℝ) :
    p.height μ o z t₀ P₀ (vertex π t) - p.height μ o z t₀ P₀ (site n t) ≤ B (π t)-B n ∧
    (p.height μ o z t₀ P₀ (vertex π t) - p.height μ o z t₀ P₀ (site n t) = B (π t)-B n →
      ∃ τ : Trace, Tight μ o z t₀ s t τ ∧ τ s = π s ∧ τ t = n) := by
  have he := (h.option hg ho hfree h₁ h₂).2 π hπ.1 rfl rfl
  obtain ⟨χ,hχ,hx,hy,hg'⟩ := (h.option hg ho hfree h₁ hn).1
  have ha := (tight_iff_gain (P₀ := P₀) hg hs ht hπ.1).mp hπ
  have hb := gain_le (μ := μ) hg hs ht hχ z P₀
  have h₃ : vertex χ s = vertex π s := by rw [vertex,hx]; rfl
  have h₄ : vertex χ t = site n t := by rw [vertex,hy]
  rw [h₃,h₄] at hb
  refine ⟨by linarith only [he,hg',ha,hb],?_⟩
  intro hq
  refine ⟨χ,(tight_iff_gain (P₀ := P₀) hg hs ht hχ).mpr ?_,hx,hy⟩
  rw [h₃,h₄]
  linarith only [he,hg',ha,hb,hq]

theorem Matrix.outputs (h : p.Matrix μ z.2 s t w A B) (hg : p.Sized)
    (ho : Candidate p.f.g p.f.c o) (hfree : t ≤ p.f.l ∨ p.f.r ≤ s)
    (hs : t₀ ≤ s) (ht : s ≤ t)
    (hπ : Tight μ o z t₀ s t π) (h₁ : p.cut s w (π s)) (h₂ : p.cut t w (π t))
    (hτ : Tight μ o z t₀ s t τ) (h₃ : p.cut s w (τ s)) (h₄ : p.cut t w (τ t))
    (P₀ : ℝ) :
    p.height μ o z t₀ P₀ (vertex π t) - p.height μ o z t₀ P₀ (vertex τ t) =
      B (π t)-B (τ t) ∧
    ∃ χ : Trace, Tight μ o z t₀ s t χ ∧ χ s = π s ∧ χ t = τ t := by
  obtain ⟨h₅,h₆⟩ := h.output_le hg ho hfree hs ht hπ h₁ h₂ h₄ P₀
  have h₇ := (h.output_le hg ho hfree hs ht hτ h₃ h₄ h₂ P₀).1
  have he := le_antisymm h₅ (by
    unfold vertex at h₇ ⊢
    linarith only [h₇])
  exact ⟨he,h₆ he⟩

end Plan
end LPP.CommonPrefix
