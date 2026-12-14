module

public import LPP.Walk.Across
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Long connections in every option via a single stay -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

variable {μ : Measure ℝ} {ω : ArrayEnv} {d b A B M Z : ℝ}
    {s t l r : ℤ} {o : Option Site} {X : Site → ℝ} {a z : Site}

def Hold (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (X : Site → ℝ)
    (d b A : ℝ) (l r : ℤ) :=
  ∀ u i : ℤ, l ≤ u → u+1 ≤ r → Connect μ o ω X d b A u (u+1) (fun _ => i) 1

theorem hold_at (h : Hold μ o ω X d b A l r) {u : ℤ} (hl : l ≤ u) (hr : u+1 ≤ r)
    (i : ℤ) :
    Across μ o ω d b A (site i u) (site i (u+1)) 1 ∧
    |X (site i u)-X (site i (u+1))| ≤ 1 := by
  have he := h u i hl hr
  rw [Across,layer_site,layer_site]
  exact ⟨⟨_,he.1,rfl,rfl,he.2.1⟩,he.2.2 u ⟨le_rfl,by omega⟩ (u+1) ⟨by omega,le_rfl⟩⟩

namespace Bridges
variable (h : Bridges μ ω X d b A B M Z l r)
include h

theorem next (hl : l ≤ layer a) (ht : layer a ≤ t) (hr : t ≤ r) (hx : |X a| ≤ B) :
    ∃ z, layer z = t ∧ |X z| ≤ B+1 ∧ Across μ none ω d b A a z Z := by
  rcases le_total ((t:ℝ)-layer a) M with hm|hm
  · obtain ⟨z,hz,hw,he⟩ := (h.short _ _ hl ht hr hm a (Or.inl rfl) hx).next ht
    exact ⟨z,hz,hw.trans (by linarith),he.mono h.cost⟩
  obtain ⟨z,hz,hw⟩ := h.middle t
  subst t
  exact ⟨z,rfl,by linarith [h.window],h.long a z hl hr hm (by linarith) (by linarith [h.window])⟩

theorem prev (hl : l ≤ s) (ht : s ≤ layer a) (hr : layer a ≤ r) (hx : |X a| ≤ B) :
    ∃ z, layer z = s ∧ |X z| ≤ B+1 ∧ Across μ none ω d b A z a Z := by
  rcases le_total ((layer a:ℝ)-s) M with hm|hm
  · obtain ⟨z,hz,hw,he⟩ := (h.short _ _ hl ht hr hm a (Or.inr rfl) hx).prev ht
    exact ⟨z,hz,hw.trans (by linarith),he.mono h.cost⟩
  obtain ⟨z,hz,hw⟩ := h.middle s
  subst s
  exact ⟨z,rfl,by linarith [h.window],h.long z a hl hr hm (by linarith [h.window]) (by linarith)⟩

theorem option (hu : Hold μ o ω X d b A l r)
    (hl : l ≤ layer a) (hr : layer z ≤ r)
    (ht : 4*M ≤ (layer z:ℝ)-layer a) (ha : |X a| ≤ B) (hz : |X z| ≤ B) :
    Across μ o ω d b A a z (3*Z) := by
  rcases clean_or_split o (layer a) (layer z) with h₀ | ⟨u,hs,ht',h₁,h₂⟩
  · exact ((h.long _ _ hl hr (by linarith [h.time]) (by linarith) (by linarith)).clean h₀).mono
      (by linarith [h.cost])
  rcases le_total M ((u:ℝ)-layer a) with hm|hm
  · obtain ⟨y,hy,hw,he⟩ := h.prev (s:=u+1) (by omega) ht' hr hz
    obtain ⟨hc,hd⟩ := hold_at hu (u:=u) (by omega) (by omega) y.1
    rw [← hy,site_layer] at hc hd
    have hg : |X (site y.1 u)| ≤ B+2 := by linarith only [(abs_sub_abs_le_abs_sub _ _).trans hd,hw]
    have hf := h.long a (site y.1 u) hl (by rw [layer_site]; omega) (by rwa [layer_site])
      (by linarith) hg
    have hp := hf.clean (o:=o) (by rwa [layer_site])
    have hq := he.clean (o:=o) (by rwa [hy])
    exact ((hp.join hc (by rwa [layer_site]) (by rw [layer_site,hy]; omega)).join hq
      (by omega) (by omega)).mono (by linarith [h.cost])
  obtain ⟨y,hy,hw,he⟩ := h.next (t:=u) hl hs (by omega) ha
  obtain ⟨hc,hd⟩ := hold_at hu (u:=u) (by omega) (by omega) y.1
  have hi : site y.1 u = y := by rw [← hy,site_layer]
  rw [hi] at hc hd
  rw [abs_sub_comm] at hd
  have hg : |X (site y.1 (u+1))| ≤ B+2 := by linarith only [(abs_sub_abs_le_abs_sub _ _).trans hd,hw]
  have ht'' : M ≤ (layer z:ℝ)-layer (site y.1 (u+1)) := by
    rw [layer_site]
    push_cast
    linarith only [ht,hm,h.time]
  have hf := h.long (site y.1 (u+1)) z (by rw [layer_site]; omega) hr ht'' hg (by linarith)
  have hp := he.clean (o:=o) (by rwa [hy])
  have hq := hf.clean (o:=o) (by rwa [layer_site])
  exact ((hp.join hc (by omega) (by rw [layer_site]; omega)).join hq
    (by rw [layer_site]; omega) (by rwa [layer_site])).mono (by linarith [h.cost])

end Bridges
end LPP.Walk
