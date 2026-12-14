module

public import LPP.SeparationPosition.Basic
public import LPP.LocalKernel.BarrierOrder
public import LPP.Alternation.Basic
import Mathlib.Tactic.Linarith

/-! # Ordered geodesics on an overlap, pp. 111–112 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SeparationPosition
open Layer Alternation

def Unique (ω : Site → ℝ) : Prop :=
  ∀ x y : Site, x ≤ y → ∃! π : Path x y, π.IsGeodesic ω

variable {ω : Site → ℝ} {a b a' b' : Site} {π : Path a b} {τ : Path a' b'}
    {s t u : ℤ}

theorem geodesic_middle {x y : Site} {α : Path a x} {β : Path x y} {γ : Path y b}
    (hg : (α.append (β.append γ)).IsGeodesic ω) : β.IsGeodesic ω := by
  unfold Path.IsGeodesic at hg ⊢
  rw [Path.departure_append,Path.departure_append] at hg
  refine le_antisymm (β.departure_le ω) ?_
  have h₁ := passage_superadditive ω α.le (β.le.trans γ.le)
  have h₂ := passage_superadditive ω β.le γ.le
  linarith only [hg,h₁,h₂,α.departure_le ω,γ.departure_le ω]

theorem middle_station (hg : π.IsGeodesic ω)
    (hs : layer a ≤ s) (hst : s ≤ t) (htu : t ≤ u) (hu : u ≤ layer b) :
    ∃ β : Path (site (station π s) s) (site (station π u) u), β.IsGeodesic ω ∧
      β.Visits (site (station π t) t) := by
  obtain ⟨α,β,γ,e⟩ := split_visits (visits_station π hs ((hst.trans htu).trans hu))
    (visits_station π (hs.trans (hst.trans htu)) hu) (by simpa only [layer_site] using hst.trans htu)
  rw [e] at hg
  refine ⟨β,geodesic_middle hg,?_⟩
  have hv := visits_station β (by simpa only [layer_site] using hst) (by simpa only [layer_site] using htu)
  have hx : π.Visits (site (station β t) t) := by
    conv => lhs; rw [e]
    exact visits_append_iff.mpr (.inr (visits_append_iff.mpr (.inl hv)))
  rw [(visits_site_iff π).mp hx |>.2.2]
  exact hv

theorem ordered (hu : Unique ω) (hπ : π.IsGeodesic ω) (hτ : τ.IsGeodesic ω)
    (hs : layer a ≤ s) (hs' : layer a' ≤ s) (hw : u ≤ layer b) (hw' : u ≤ layer b')
    (hst : s ≤ t) (htu : t ≤ u)
    (h₁ : station π s ≤ station τ s) (h₂ : station π u ≤ station τ u) :
    station π t ≤ station τ t := by
  obtain ⟨α,hα,hv⟩ := middle_station hπ hs hst htu hw
  obtain ⟨β,hβ,hv'⟩ := middle_station hτ hs' hst htu hw'
  exact LocalKernel.ordered_geodesics hu hα hβ ⟨h₁,sub_le_sub_left h₁ _⟩
    ⟨h₂,sub_le_sub_left h₂ _⟩ hv hv' (by rw [layer_site,layer_site])

theorem ordered_oriented (hu : Unique ω) (hπ : π.IsGeodesic ω) (hτ : τ.IsGeodesic ω)
    {e : ℤ} {l r i j k : ℕ} (he : |e| = 1)
    (hc : Covers π e t l r) (hc' : Covers τ e t l r)
    (hl : l ≤ i) (hij : i ≤ j) (hjk : j ≤ k) (hr : k ≤ r)
    (h₁ : station π (t+e*i) ≤ station τ (t+e*i))
    (h₂ : station π (t+e*k) ≤ station τ (t+e*k)) :
    station π (t+e*j) ≤ station τ (t+e*j) := by
  have hi : i ∈ Icc l r := ⟨hl,hij.trans (hjk.trans hr)⟩
  have hk : k ∈ Icc l r := ⟨(hl.trans hij).trans hjk,hr⟩
  rcases orientation he with rfl|rfl
  · exact ordered hu hπ hτ (hc i hi).1 (hc' i hi).1 (hc k hk).2 (hc' k hk).2
      (by omega) (by omega) h₁ h₂
  exact ordered hu hπ hτ (hc k hk).1 (hc' k hk).1 (hc i hi).2 (hc' i hi).2
    (by omega) (by omega) h₂ h₁


theorem X_ordered (hu : Unique ω) (hπ : π.IsGeodesic ω) (hτ : τ.IsGeodesic ω)
    {e x : ℤ} {l r i j k : ℕ} {v σ : ℝ} (he : |e| = 1)
    (hc : Covers π e t l r) (hc' : Covers τ e t l r)
    (hl : l ≤ i) (hij : i ≤ j) (hjk : j ≤ k) (hr : k ≤ r)
    (h₁ : σ*X v e t x π i ≤ σ*X v e t x τ i)
    (h₂ : σ*X v e t x π k ≤ σ*X v e t x τ k) :
    σ*X v e t x π j ≤ σ*X v e t x τ j := by
  simp only [X,mul_sub,sub_le_sub_iff_right,← mul_assoc] at h₁ h₂ ⊢
  rcases lt_trichotomy (σ*(e:ℝ)) 0 with h|h|h
  · apply mul_le_mul_of_nonpos_left _ h.le
    have flip {a b c : ℝ} (hn : a < 0) (hx : a*b ≤ a*c) : c ≤ b :=
      le_of_not_gt fun h' => (mul_lt_mul_of_neg_left h' hn).not_ge hx
    exact_mod_cast ordered_oriented hu hτ hπ he hc' hc hl hij hjk hr
      (by exact_mod_cast flip h h₁)
      (by exact_mod_cast flip h h₂)
  · rw [h,zero_mul,zero_mul]
  apply mul_le_mul_of_nonneg_left _ h.le
  exact_mod_cast ordered_oriented hu hπ hτ he hc hc' hl hij hjk hr
    (by exact_mod_cast (mul_le_mul_iff_right₀ h).mp h₁)
    (by exact_mod_cast (mul_le_mul_iff_right₀ h).mp h₂)

end LPP.SeparationPosition
