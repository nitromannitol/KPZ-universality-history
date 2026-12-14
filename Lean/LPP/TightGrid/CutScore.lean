module

public import LPP.TightGrid.Equicont
public import LPP.Layer.Station
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Concatenation, a time cut of the optimizer and short segment bounds -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b R θ ψ c B Y U δ η r : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a z a' z' k : Site} {t : ℤ}

theorem value_super (hN : 0 < N) (hα : 0 < α) (d b : ℝ) (ω : Site → ℝ)
    (hak : a ≤ k) (hkz : k ≤ z) (hs : layer a < layer k) (ht : layer k < layer z) :
    value N α d b ω a k + value N α d b ω k z ≤ value N α d b ω a z := by
  rw [value_eq _ _ _ _ _ hs hak,value_eq _ _ _ _ _ ht hkz,
    value_eq _ _ _ _ _ (hs.trans ht) (hak.trans hkz),← add_div]
  exact div_le_div_of_nonneg_right (K_superadditive ..) (scale_pos hN hα).le

theorem cut_value (N : ℕ) (α d b : ℝ) (ω : Site → ℝ)
    (h : a ≤ z) (hs : layer a < t) (ht : t < layer z) :
    ∃ k, layer k = t ∧ a ≤ k ∧ k ≤ z ∧
      value N α d b ω a z = value N α d b ω a k + value N α d b ω k z := by
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  obtain ⟨l,r,he⟩ := visits_station π hs.le ht.le
  refine ⟨site (station π t) t,layer_site ..,l.le,r.le,?_⟩
  rw [value_eq _ _ _ _ _ (hs.trans ht) h,value_eq _ _ _ _ _ (by rwa [layer_site]) l.le,
    value_eq _ _ _ _ _ (by rwa [layer_site]) r.le,← add_div]
  congr 1
  apply le_antisymm _ (K_superadditive ..)
  conv_lhs => rw [K_eq_geodesic_score ω d b h hπ,he,Path.centeredArrival_append]
  exact add_le_add (centeredArrival_le_K ..) (centeredArrival_le_K ..)

theorem Short.endpoint (hs : Short N v α β d b R ψ c B ω) (hc : 0 < c)
    (ha : |(layer a:ℝ)| ≤ R*N) (hz : |(layer z:ℝ)| ≤ R*N)
    (ht : layer a < layer z) (hp : |pos N v β a| ≤ R ∨ |pos N v β z| ≤ R) (h : a ≤ z) :
    value N α d b ω a z ≤
      B*(((layer z:ℝ)-layer a)/N)^ψ -
        c*((N:ℝ)/((layer z:ℝ)-layer a))^ψ * |pos N v β a - pos N v β z| := by
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  rw [value_eq _ _ _ _ _ ht h,K_eq_geodesic_score ω d b h hπ]
  refine (hs π ha hz ht hp).trans (sub_le_sub_left (mul_le_mul_of_nonneg_left ?_ ?_) _)
  · exact abs_sub_le_diam v 0 (space N β) π π.visits_start π.visits_end
  have : 0 < (layer z:ℝ)-layer a := sub_pos.mpr (by exact_mod_cast ht)
  positivity

theorem Short.global (hs : Short N v α β d b R ψ c B ω) (hN : 0 < N) (hc : 0 < c)
    (hB : 0 ≤ B) (hψ : 0 < ψ)
    (ha : |(layer a:ℝ)| ≤ R*N) (hz : |(layer z:ℝ)| ≤ R*N)
    (ht : layer a < layer z) (hp : |pos N v β a| ≤ R ∨ |pos N v β z| ≤ R) (h : a ≤ z) :
    value N α d b ω a z ≤ B*(2*R)^ψ := by
  have : 0 < (layer z:ℝ)-layer a := sub_pos.mpr (by exact_mod_cast ht)
  refine (hs.endpoint hc ha hz ht hp h).trans
    ((sub_le_self _ (by positivity)).trans (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (by positivity) ?_ hψ.le) hB))
  rw [div_le_iff₀ (by positivity)]
  linarith only [abs_le.mp hz,abs_le.mp ha]

theorem short_distance {H N V D r : ℝ} (hH : 0 < H) (hN : 0 < N) (hc : 0 < c)
    (hU : 0 ≤ U) (hB : 0 ≤ B) (hψ : 0 < ψ) (hη : H ≤ η*N)
    (hs : B*η^ψ ≤ δ) (hr : (δ+U)*η^ψ ≤ c*r)
    (hl : -U ≤ V) (hh : V ≤ B*(H/N)^ψ - c*(N/H)^ψ * D) (hD : 0 ≤ D) :
    V ≤ δ ∧ D ≤ r := by
  have ha := Real.rpow_le_rpow (by positivity : 0 ≤ H/N) ((div_le_iff₀ hN).mpr hη) hψ.le
  have hu := (mul_le_mul_of_nonneg_left ha hB).trans hs
  refine ⟨hh.trans ((sub_le_self _ (by positivity)).trans hu),?_⟩
  have hd : c*(N/H)^ψ * D ≤ δ+U := by linarith
  have hδ : 0 ≤ δ := le_trans (by positivity) hu
  rw [← mul_le_mul_iff_right₀ hc]
  have he : (N/H)^ψ * (H/N)^ψ = 1 := by
    rw [← Real.mul_rpow (by positivity) (by positivity),show N/H*(H/N)=1 from by field_simp,
      Real.one_rpow]
  calc
    _ = c*(N/H)^ψ * D * (H/N)^ψ := by
      conv_lhs => rw [← mul_one (c*D),← he]
      ring
    _ ≤ (δ+U)*η^ψ := mul_le_mul hd ha (by positivity) (by positivity)
    _ ≤ _ := hr

end LPP.TightGrid
