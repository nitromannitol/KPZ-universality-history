module

public import LPP.TightGrid.Moving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Moving the initial time cut -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b R θ ψ c B Y U δ η r : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a z a' z' k : Site} {t : ℤ}

namespace Moving
variable (h : Moving N v α β d b R θ ψ c B Y δ r η ω)
include h

theorem start (ha : Inside N v β R a) (hz : Inside N v β (R+1) z)
    (ht : |(t:ℝ)| ≤ R*N) (hs : layer a ≤ t)
    (hgap : (N:ℝ)/(2*R) ≤ (layer z:ℝ)-t) (hH : (t:ℝ)-layer a ≤ η*N) :
    ∃ a', layer a' = t ∧ Inside N v β (R+1) a' ∧ |pos N v β a'-pos N v β a| ≤ r ∧
      |value N α d b ω a z - value N α d b ω a' z| ≤ 2*(δ/10) := by
  have hr := h.budgets.radius
  have hd := h.budgets.tolerance
  have ha₁ := ha.enlarge (le_add_of_nonneg_right zero_le_one)
  rcases hs.eq_or_lt with he|hs
  · exact ⟨a,he,ha₁,by simpa using hr.1.le,by simp; positivity⟩
  have hs' : (layer a:ℝ) < t := by exact_mod_cast hs
  have hu := h.inside ha₁
  have hv := h.inside hz
  have ht' : |(t:ℝ)| ≤ 2*R*N :=
    ht.trans (mul_le_mul_of_nonneg_right (by linarith only [h.Rpos]) (Nat.cast_nonneg _))
  have hold : (N:ℝ)/(2*R) ≤ (layer z:ℝ)-layer a := by linarith only [hgap,hs']
  obtain ⟨a',he,haa',ha',hl⟩ := h.link.forward hu ht' hs
  have hc := h.connection (sub_pos.mpr hs') hH hl
  have hi : |pos N v β a'-pos N v β a| ≤ r :=
    ha'.trans (h.rounding.trans h.budgets.step.2)
  have hm := ha.move (k:=a') (by rwa [he]) hi (show R+r ≤ R+1 by linarith [hr.2])
  refine ⟨a',he,hm,hi,?_⟩
  have hnew : (N:ℝ)/(2*R) ≤ (layer z:ℝ)-layer a' := by rwa [he]
  have hn := h.positive_gap hnew
  have ht₀ : t < layer z := he ▸ hn
  have hl' := value_super h.hn h.ha d b ω haa' (h.fixed.le (h.inside hm) hv hnew)
    (by rwa [he]) hn
  obtain ⟨k,hk,hak,hkz,hval⟩ :=
    cut_value N α d b ω (h.fixed.le hu hv hold) hs ht₀
  have hk₁ : layer a < layer k := by rwa [hk]
  have hk₂ : layer k < layer z := by rwa [hk]
  have hkt : |(layer k:ℝ)| ≤ 2*R*N := by rwa [hk]
  have h₁ := Short.global h.short h.hn h.budgets.penalty h.budgets.fixed h.budgets.short_exp
    hkt hv.1 hk₂ (.inr hv.2) hkz
  have h₀ := (abs_le.mp (h.fixed.score hu hv hold)).1
  obtain ⟨hv₁,hp⟩ := h.removed hu.1 hkt hk₁ (.inl hu.2) hak (by rwa [hk])
    (by linarith only [hval,h₁,h₀])
  rw [abs_sub_comm] at hp
  have hg := h.nearby ha₁ (k:=k) (by rwa [hk]) hp
  have hd' := (abs_sub_le (pos N v β k) (pos N v β a) (pos N v β a')).trans
    (add_le_add hp (by rw [abs_sub_comm]; exact hi : |pos N v β a-pos N v β a'| ≤ r))
  have hsp := h.spatial hg hv (h.inside hm) hv (hk.trans he.symm) rfl (by rwa [hk]) (by
    rw [sub_self,abs_zero]
    linarith only [hd',hr.1])
  rw [abs_le]
  exact ⟨by linarith only [hc,hl',hd],by linarith only [hv₁,abs_le.mp hsp,hval]⟩

end Moving
end LPP.TightGrid
