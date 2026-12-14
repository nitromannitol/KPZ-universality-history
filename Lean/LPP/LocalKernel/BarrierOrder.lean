module

public import LPP.Layer.SpatialTurn
public import LPP.Layer.Back
public import LPP.Layer.Station
import Mathlib.Tactic.Linarith

/-! # Ordered geodesics and backward stationary barriers, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LocalKernel
open Layer Stationary LowerTail

variable {a b a' b' z w : Site} {ω : Site → ℝ}

/-- If geodesics reverse order at an intermediate cut, the two four-point
inequalities force a tie after exchanging the intermediate stations. Thus
uniqueness orders all pairs of geodesics with ordered starts and ends. -/
theorem ordered_geodesics (hu : ∀ (x y : Site), x ≤ y → ∃! π : Path x y, π.IsGeodesic ω)
    {π : Path a b} {τ : Path a' b'} (hπ : π.IsGeodesic ω) (hτ : τ.IsGeodesic ω)
    (ha : Northwest a a') (hb : Northwest b b') (hz : π.Visits z) (hw : τ.Visits w)
    (ht : layer z = layer w) : z.1 ≤ w.1 := by
  by_contra! hn
  have hh := same_layer_northwest ht.symm hn.le
  obtain ⟨π₁,π₂,hp⟩ := hz
  obtain ⟨τ₁,τ₂,hq⟩ := hw
  obtain ⟨haw,haz⟩ := ha.uncross hh π₁.le τ₁.le
  obtain ⟨hwb,hzb⟩ := hh.uncross hb τ₂.le π₂.le
  have h₁ := passage_four_point ω ha hh π₁.le τ₁.le
  have h₂ := passage_four_point ω hh hb τ₂.le π₂.le
  have ep := (passage_eq_iff_exists_geodesic_visits ω π₁.le π₂.le).mpr
    ⟨π,hπ,π₁,π₂,hp⟩
  have eq := (passage_eq_iff_exists_geodesic_visits ω τ₁.le τ₂.le).mpr
    ⟨τ,hτ,τ₁,τ₂,hq⟩
  have h₃ := passage_superadditive ω haz hzb
  have he : passage ω haw + passage ω hwb = passage ω (haw.trans hwb) := by
    apply le_antisymm (passage_superadditive ω haw hwb)
    linarith only [ep,eq,h₁,h₂,h₃]
  obtain ⟨π',hπ',hw'⟩ := (passage_eq_iff_exists_geodesic_visits ω haw hwb).mp he
  have hsame := (hu a b π.le).unique hπ' hπ
  rw [hsame] at hw'
  have hz' := station_eq_of_visits (show π.Visits z from ⟨π₁,π₂,hp⟩)
  rw [ht,station_eq_of_visits hw'] at hz'
  exact hn.ne hz'

variable {s : State}

theorem back_arrival (hs : ∀ z, Update z s) (a : Site) (u : ℤ) :
    ∃ h : back s a u ≤ a, arrival (halfTurn 0 (weights s)) h =
      increment s (-a) (-back s a u) := by
  obtain ⟨π,hπ⟩ := ray_prefix hs (-a) (layer a-u).toNat
  have hh : back s a u ≤ a := by simpa only [back,neg_neg] using neg_le_neg π.le
  refine ⟨hh,?_⟩
  rw [arrival_halfTurn]
  apply le_antisymm (passage_le_increment hs (neg_le_neg hh))
  simp only [back,neg_neg]
  exact hπ.ge.trans (π.departure_le _)

/-- The backward barrier is geodesic between its extreme cuts through
any specified intermediate site on the same ray. -/
theorem back_geodesic (hs : ∀ z, Update z s) {u r : ℤ} (h₁ : u ≤ r) (h₂ : r ≤ layer a) :
    ∃ π : Path (back s a u) a, π.IsGeodesic (halfTurn 0 (weights s)) ∧
      π.Visits (back s a r) := by
  obtain ⟨h₃,h₄⟩ := back_arrival hs a r
  have hf := back_arrival hs (back s a r) u
  rw [back_back s h₂ h₁] at hf
  obtain ⟨h₅,h₆⟩ := hf
  obtain ⟨_,h₇⟩ := back_arrival hs a u
  apply (passage_eq_iff_exists_geodesic_visits _ h₅ h₃).mp
  rw [arrival_eq_passage] at h₄ h₆ h₇
  linarith only [h₄,h₆,h₇,increment_add s (-a) (-back s a r) (-back s a u)]

end LPP.LocalKernel
