module

public import LPP.ShortSegments.Basic
public import LPP.Layer.Score
public import LPP.Deficit.Mean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Recentring a short interval in Lemma 7.8, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Separation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation CloseLists ShortSegments
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b : Site}
    {ω : ArrayEnv} {s H i j : ℤ} {v c W d q A ε : ℝ}

theorem near_shift {π : Path a b} (hπ : Near ω d q A ε π) (z : Site) :
    Near (translate (-z) ω) d q A ε (π.shift z) := by
  have h := shift_rowScore ω (d+q) q z π
  rw [Path.rowScore_eq_centeredArrival,Path.rowScore_eq_centeredArrival,
    add_sub_cancel_right] at h
  have he := Deficit.translate_score d q 1 π.le z (translate (-z) ω)
  have ht : translate z (translate (-z) ω) = ω := by funext x; simp [translate]
  simp only [Deficit.score,ht,div_one] at he
  unfold Near
  simp only [translate,add_neg_cancel_right,sub_left_inj,add_left_inj] at h
  rw [h]
  exact le_trans (sub_le_sub he.le le_rfl) hπ

theorem x_recenter (v c W : ℝ) (s t i : ℤ) :
    x v (c+v*s) W (site i t) = x v c W (site i (s+t)) := by
  rw [x,x,layer_site,layer_site,Int.cast_add]
  simp only [site]
  ring

theorem site_recenter (s t i : ℤ) :
    site i (s+t) + -(site 0 s) = site i t := by
  ext <;> simp [site]
  omega

theorem recenter_path (v c W : ℝ) {π : Path (site i s) (site j (s+H))}
    (hπ : Near ω d q A ε π) :
    ∃ π' : Path (site i 0) (site j H), Near (translate (site 0 s) ω) d q A ε π' ∧
      ∀ t ∈ Icc 0 H, pos v (c+v*s) W π' t = pos v c W π (s+t) := by
  have h : ∃ π' : Path (site i s + -(site 0 s)) (site j (s+H) + -(site 0 s)),
      Near (translate (site 0 s) ω) d q A ε π' ∧
      ∀ t ∈ Icc 0 H, pos v (c+v*s) W π' t = pos v c W π (s+t) := by
    refine ⟨π.shift (-(site 0 s)),by simpa only [neg_neg] using near_shift hπ (-(site 0 s)),?_⟩
    intro t ht
    have hv := shift_visits (-(site 0 s)) (visits_station π
      (show layer (site i s) ≤ s+t by rw [layer_site]; exact le_add_of_nonneg_right ht.1)
      (by rw [layer_site]; exact add_le_add_right ht.2 s))
    rw [site_recenter s t (station π (s+t))] at hv
    have he := pos_visit v (c+v*s) W hv
    rw [layer_site,x_recenter] at he
    exact he
  have he : site i s + -(site 0 s) = site i 0 := by simpa using site_recenter s 0 i
  rwa [he,site_recenter] at h

end LPP.Separation
