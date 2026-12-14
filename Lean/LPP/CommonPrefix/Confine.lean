module

public import LPP.CommonPrefix.Force
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Confinement of every maximizing prefix between the two reference cuts -/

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

theorem best (hg : p.Sized) (hπ : Tight μ o z t₀ s t π)
    (hl : t₀ ≤ s) (ht : s ≤ t) : p.f.Best μ o z.2 s t π := by
  intro τ hτ h₁ h₂
  unfold Frame.score
  have he := energy_le μ z p.f.d p.f.b hg.cost hl ht hτ
  rw [vertex,vertex,h₁,h₂] at he
  rw [hπ.energy_eq ht]
  exact he

theorem Control.confined (h : p.Control μ ω s t M) (hg : p.Sized)
    (hr : 2*M+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2)) (hπ : Valid none s t π)
    (hs : s ≤ t) (hx : |p.f.X (vertex π s)| ≤ 2)
    (he : -M ≤ p.f.score μ none ω s t π) : Within p.f.X s t p.f.g.D π := by
  intro i hi
  have hu := h s t le_rfl hs le_rfl π hπ i hi s ⟨le_rfl,hs⟩
  have hh := mul_le_mul_of_nonneg_left hx hg.good.tilt.1
  have hm : |p.f.X (vertex π i)-p.f.X (vertex π s)| ≤ p.f.g.D-2 :=
    le_of_mul_le_mul_left (by linarith only [he,hu,hr,hh]) hg.good.rate
  linarith only [hm,hx,abs_sub_abs_le_abs_sub (p.f.X (vertex π i)) (p.f.X (vertex π s))]

theorem Input.visible (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hl : p.Links μ z.2) (hop : p.Opposite μ z.2)
    (hr : 2+2*p.f.γ ≤ p.f.b₀*(p.f.g.D-2))
    (hπ : Tight μ o z t₀ t₀ p.s₁ π) (hw : p.Window (p.side i) (vertex π p.s₁)) :
    p.Window 0 (vertex π p.s₀) ∧ p.Window (p.side i) (vertex π p.t₃) ∧
      Within p.f.X p.s₀ p.s₁ p.f.g.D π := by
  obtain ⟨u,_,h₂,h₃⟩ := hi.force_side ht hl hop hπ hw
  have hg := ht.size
  have hm := hg.times
  have hh := hi.before
  have h₁ (a : ℤ) (ha : a ∈ Icc p.s₀ p.f.l) : p.Window 0 (vertex π a) :=
    hg.tube_window (h₂.2.2.2 a ha)
  have h₄ (a : ℤ) (ha : a ∈ Icc p.f.r p.t₃) : p.Window (p.side i) (vertex π a) :=
    hg.tube_window (h₃.2.2.2 a ha)
  have h₅ := h₄ p.t₃ ⟨by omega,le_rfl⟩
  refine ⟨h₁ _ ⟨le_rfl,by omega⟩,h₅,?_⟩
  intro j hj
  rw [mem_Icc] at hj
  by_cases hleft : j ≤ p.f.l
  · exact (hg.near (by norm_num) (h₁ _ ⟨hj.1,hleft⟩)).trans (by linarith only [hg.D])
  by_cases hmiddle : j ≤ p.f.r
  · obtain ⟨ξ,hc,hf⟩ := ht.completion
    have ha := hg.near (by norm_num) (h₁ p.f.l ⟨by omega,le_rfl⟩)
    have hb := hg.near (hg.side_le i) (h₄ p.f.r ⟨le_rfl,by omega⟩)
    have hp := hπ.sub (by omega : t₀ ≤ p.f.l) (by omega : p.f.r ≤ p.s₁)
    exact hc.confined hg.good ht.candidate hf hp.1 (best hg hp (by omega) (by omega))
      le_rfl le_rfl (ha.trans (by linarith only [hg.good.twenty]))
      (hb.trans (by linarith only [hg.good.twenty])) j ⟨by omega,hmiddle⟩
  by_cases hright : j ≤ p.t₃
  · exact (hg.near (hg.side_le i) (h₄ _ ⟨by omega,hright⟩)).trans (by linarith only [hg.D])
  have hc := clean hg.good ht.candidate (Or.inr (by omega) : p.s₁ ≤ p.f.l ∨ p.f.r ≤ p.t₃)
  have hp := hπ.sub (by omega : t₀ ≤ p.t₃) le_rfl
  refine ht.last.confined hg (by linarith only [hr]) (hc.valid.mp hp.1)
    (by omega) (hg.near (hg.side_le i) h₅) ?_ j ⟨by omega,hj.2⟩
  obtain ⟨τ,hτ,he⟩ := hl.last i _ _ (Walk.layer_vertex π p.t₃) (Walk.layer_vertex π p.s₁) h₅ hw
  have hv := hτ.valid
  have hfirst := hτ.first
  have hlast := hτ.last
  simp only [Walk.layer_vertex,Walk.fst_vertex] at hv he hfirst hlast
  have hbe := best hg hp (by omega) (by omega) τ (hc.valid.mpr hv) hfirst hlast
  rw [Frame.score,Frame.score,hc.energy,hc.energy] at hbe
  exact he.trans hbe

end Plan
end LPP.CommonPrefix
