module

public import LPP.RewardTubes.Free
public import LPP.Layer.Score
import Mathlib.Tactic.Ring

/-! # Integer station translation of reward tubes, pp. 103–105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes
open Layer Priced BlockDensity LocalKernel

variable {a b : Site} {π : Path a b} {s t : ℤ} {d q v c W α : ℝ} {ω : ArrayEnv}

@[simp] theorem layer_shift (a : Site) (k : ℤ) : layer (a + site k 0) = layer a := by
  simp [layer,site]
  ring

theorem x_shift (v c W : ℝ) (a : Site) (k : ℤ) :
    x v (c+k) W (a + site k 0) = x v c W a := by
  rw [x,x,layer_shift]
  simp only [site,Prod.fst_add,Int.cast_add]
  ring

theorem site_shift (i s k : ℤ) : site i s + site k 0 = site (i+k) s := by
  ext <;> simp [site]
  ring

theorem score_shift (d q : ℝ) (ω : ArrayEnv) (π : Path a b) (k : ℤ) :
    (π.shift (site k 0)).centeredArrival ω d q =
    π.centeredArrival (translate (site k 0) ω) d q := by
  simp only [Path.centeredArrival,layer_shift,Path.arrival_eq_departure,Path.departure_shift,
    Prod.fst_add,Int.cast_add,translate]
  ring

theorem stays_shift (hπ : Stays (tube v c W α) π) (k : ℤ) :
    Stays (tube v (c+k) W α) (π.shift (site k 0)) := by
  intro z hz
  have hl := Alternation.visit_layer hz
  rw [layer_shift,layer_shift] at hl
  have hw := visits_station π hl.1 hl.2
  have hv := shift_visits (site k 0) hw
  have hh := station_eq_of_visits hv
  rw [layer_shift,layer_site,station_eq_of_visits hz] at hh
  have he : z = site (station π (layer z)) (layer z) + site k 0 := by
    exact (site_layer z).symm.trans ((congrArg₂ site hh
      (show layer z = layer (site (station π (layer z)) (layer z) + site k 0) by simp)).trans
        (site_layer _))
  change |x v (c+k) W z| ≤ α
  rw [he,x_shift]
  exact hπ hw

theorem translate_cancel (k : ℤ) (ω : ArrayEnv) :
    translate (site (-k) 0) (translate (site k 0) ω) = ω := by
  funext a
  rw [translate,translate,add_assoc,site_shift,neg_add_cancel,show site 0 0 = 0 by
    ext <;> simp [site],add_zero]

theorem freeScores_subset (s t : ℤ) (d q v c α : ℝ) (hW : 0 < W) (k : ℤ) (ω : ArrayEnv) :
    freeScores s t d q v c W α (translate (site k 0) ω) ⊆ freeScores s t d q v (c+k) W α ω := by
  intro y hy
  obtain ⟨a,b,γ,ha,hb,hγ,he⟩ := (mem_freeScores hW).mp hy
  exact (mem_freeScores hW).mpr ⟨_,_,γ.shift (site k 0),by rwa [layer_shift],
    by rwa [layer_shift],stays_shift hγ k,he.trans (score_shift ..).symm⟩

theorem freeMax_translate (s t : ℤ) (d q A v c α : ℝ) (hW : 0 < W) (k : ℤ) (ω : ArrayEnv) :
    freeMax s t d q A v (c+k) W α ω = freeMax s t d q A v c W α (translate (site k 0) ω) := by
  have hh := freeScores_subset s t d q v (c+k) α hW (-k) (translate (site k 0) ω)
  rw [translate_cancel,Int.cast_neg,add_neg_cancel_right] at hh
  exact congrArg (fun S : Set ℝ => sSup S / A) (Set.Subset.antisymm hh
    (freeScores_subset s t d q v c α hW k ω))

end LPP.RewardTubes
