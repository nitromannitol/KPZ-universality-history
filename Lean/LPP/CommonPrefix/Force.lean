module

public import LPP.CommonPrefix.Lower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Forcing the three rewards and the final side -/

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

def Opposite (p : Plan) (μ : Measure ℝ) (ω : ArrayEnv) : Prop :=
  ∀ i j : Bool, i ≠ j → ∀ π : Trace, Valid none p.t₃ p.s₁ π →
    p.Window (p.side j) (vertex π p.t₃) → p.Window (p.side i) (vertex π p.s₁) →
    p.f.score μ none ω p.t₃ p.s₁ π < -200*p.B

theorem Input.force_first (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hl : p.Links μ z.2) (hπ : Tight μ o z t₀ t₀ p.s₀ π)
    (hw : p.Window 0 (vertex π p.s₀)) :
    ∃ u, p.Portion o π u p.s₀ ∧ p.First π u p.s₀ := by
  have hg := ht.size
  have hm := hg.times
  obtain ⟨u,hp,he⟩ := hi.upper ht hπ (by omega) (Or.inl rfl) (hg.near (by norm_num) hw)
  refine ⟨u,hp,?_⟩
  by_contra h
  have h₁ := hi.first_lower ht hl (Walk.layer_vertex ..) hw
  have h₂ := ht.first_loss hp h
  linarith only [he,h₁,h₂,hg.room.2,hg.constant,hg.gain,ht.lower₀,hg.B_pos]

theorem Input.force_window (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hl : p.Links μ z.2) (hπ : Tight μ o z t₀ t₀ p.s₀ π)
    (hw : p.Window 0 (vertex π p.s₀)) :
    p.Window 0 (vertex π p.t₂) := by
  obtain ⟨u,_,h⟩ := hi.force_first ht hl hπ hw
  exact ht.size.tube_window (h.2.2.2 p.t₂ ⟨ht.size.times.2.1.le,le_rfl⟩)

theorem Input.force_all (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hl : p.Links μ z.2) (hπ : Tight μ o z t₀ t₀ p.s₁ π)
    (hw : p.Window (p.side i) (vertex π p.s₁)) :
    |p.height μ o z t₀ P₀ (vertex π p.s₁) - p.total μ o z.2| ≤ p.B ∧
    ∃ u, p.Portion o π u p.s₁ ∧ p.Complete π u p.s₁ ∧
      p.height μ o z t₀ P₀ (vertex π p.s₁) ≤ p.B₀+p.f.score μ o z.2 u p.s₁ π := by
  have hg := ht.size
  have hm := hg.times
  obtain ⟨u,hp,he⟩ := hi.upper ht hπ (by omega) (Or.inr rfl) (hg.near (hg.side_le i) hw)
  have h₁ := hi.last_lower ht hl (Walk.layer_vertex ..) hw
  have h₂ := ht.upper hp
  have h₃ := hg.penalty_nonneg π u p.s₁
  by_cases h : p.Complete π u p.s₁
  · rw [ite_eq_left h] at h₂
    exact ⟨abs_le.mpr (by constructor <;> linarith only [he,h₁,h₂,h₃,hg.room.2]),u,hp,h,he⟩
  rw [ite_eq_right h] at h₂
  linarith only [he,h₁,h₂,h₃,hg.room.2,hg.gain,hg.B_pos]

theorem Input.force_side (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hl : p.Links μ z.2) (hop : p.Opposite μ z.2) (hπ : Tight μ o z t₀ t₀ p.s₁ π)
    (hw : p.Window (p.side i) (vertex π p.s₁)) :
    ∃ u, p.First π u p.s₁ ∧ p.Second π u p.s₁ ∧ p.Third π u p.s₁ i := by
  obtain ⟨hh,u,hp,⟨h₁,h₂,⟨j,h₃⟩⟩,he⟩ := hi.force_all ht hl hπ hw
  have hg := ht.size
  have hm := hg.times
  have hu : u ≤ p.t₃ := h₃.1.trans (by omega)
  refine ⟨u,h₁,h₂,?_⟩
  by_cases h : i = j
  · exact h.symm ▸ h₃
  have hc := clean hg.good ht.candidate (Or.inr (by omega) : p.s₁ ≤ p.f.l ∨ p.f.r ≤ p.t₃)
  have ht₃ : p.t₃ ≤ p.s₁ := by omega
  have hr : p.f.score μ o z.2 p.t₃ p.s₁ π < -200*p.B := by
    rw [Frame.score,hc.energy]
    exact hop i j h π (hc.valid.mp (hp.path.sub hu le_rfl))
      (hg.tube_window (h₃.2.2.2 _ ⟨by omega,le_rfl⟩)) hw
  have hu' := ht.upper (hp.shorten hu hg)
  have he' : p.f.score μ o z.2 u p.s₁ π = p.f.score μ o z.2 u p.t₃ π +
      p.f.score μ o z.2 p.t₃ p.s₁ π := Walk.energy_add _ _ _ _ _ _ π hu ht₃
  have hq := hg.penalty_nonneg π u p.t₃
  split at hu' <;>
    linarith only [he,he',hr,(abs_le.mp hh).1,hu',hq,hg.B_pos,hg.F_pos]

end Plan
end LPP.CommonPrefix
