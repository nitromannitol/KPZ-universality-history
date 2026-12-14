module

public import LPP.TightGrid.Moving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Moving the final time cut -/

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

theorem finish (ha : Inside N v β (R+1) a) (hz : Inside N v β R z)
    (ht : |(t:ℝ)| ≤ R*N) (hs : t ≤ layer z)
    (hgap : (N:ℝ)/(2*R) ≤ (t:ℝ)-layer a) (hH : (layer z:ℝ)-t ≤ η*N) :
    ∃ z', layer z' = t ∧ Inside N v β (R+1) z' ∧ |pos N v β z'-pos N v β z| ≤ r ∧
      |value N α d b ω a z - value N α d b ω a z'| ≤ 2*(δ/10) := by
  have hr := h.budgets.radius
  have hd := h.budgets.tolerance
  have hz₁ := hz.enlarge (le_add_of_nonneg_right zero_le_one)
  rcases hs.eq_or_lt with he|hs
  · exact ⟨z,he.symm,hz₁,by simpa using hr.1.le,by simp; positivity⟩
  have hs' : (t:ℝ) < layer z := by exact_mod_cast hs
  have hu := h.inside ha
  have hv := h.inside hz₁
  have ht' : |(t:ℝ)| ≤ 2*R*N :=
    ht.trans (mul_le_mul_of_nonneg_right (by linarith only [h.Rpos]) (Nat.cast_nonneg _))
  have hold : (N:ℝ)/(2*R) ≤ (layer z:ℝ)-layer a := by linarith only [hgap,hs']
  obtain ⟨z',he,hz'z,hz',hl⟩ := h.link.backward hv ht' hs
  have hc := h.connection (sub_pos.mpr hs') hH hl
  have hi : |pos N v β z'-pos N v β z| ≤ r := by
    rw [abs_sub_comm]
    exact hz'.trans (h.rounding.trans h.budgets.step.2)
  have hm := hz.move (k:=z') (by rwa [he]) hi (show R+r ≤ R+1 by linarith [hr.2])
  refine ⟨z',he,hm,hi,?_⟩
  have hnew : (N:ℝ)/(2*R) ≤ (layer z':ℝ)-layer a := by rwa [he]
  have hn := h.positive_gap hnew
  have ht₀ : layer a < t := he ▸ hn
  have hl' := value_super h.hn h.ha d b ω (h.fixed.le hu (h.inside hm) hnew) hz'z
    hn (by rwa [he])
  obtain ⟨k,hk,hak,hkz,hval⟩ :=
    cut_value N α d b ω (h.fixed.le hu hv hold) ht₀ hs
  have hk₁ : layer a < layer k := by rwa [hk]
  have hk₂ : layer k < layer z := by rwa [hk]
  have hkt : |(layer k:ℝ)| ≤ 2*R*N := by rwa [hk]
  have h₁ := Short.global h.short h.hn h.budgets.penalty h.budgets.fixed h.budgets.short_exp
    hu.1 hkt hk₁ (.inl hu.2) hak
  have h₀ := (abs_le.mp (h.fixed.score hu hv hold)).1
  obtain ⟨hv₁,hp⟩ := h.removed hkt hv.1 hk₂ (.inr hv.2) hkz (by rwa [hk])
    (by linarith only [hval,h₁,h₀])
  have hg := h.nearby hz₁ (k:=k) (by rwa [hk]) hp
  have hd' := (abs_sub_le (pos N v β k) (pos N v β z) (pos N v β z')).trans
    (add_le_add hp (by rw [abs_sub_comm]; exact hi : |pos N v β z-pos N v β z'| ≤ r))
  have hsp := h.spatial hu hg hu (h.inside hm) rfl (hk.trans he.symm) (by rwa [hk]) (by
    rw [sub_self,abs_zero]
    linarith only [hd',hr.1])
  rw [abs_le]
  exact ⟨by linarith only [hc,hl',hd],by linarith only [hv₁,abs_le.mp hsp,hval]⟩

end Moving
end LPP.TightGrid
