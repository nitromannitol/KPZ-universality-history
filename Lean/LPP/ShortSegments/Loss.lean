module

public import LPP.ShortSegments.Basic
import Mathlib.Tactic.Linarith

/-! # Improvement between prescribed cuts, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ShortSegments
open Layer BlockDensity Alternation Deficit

variable {a b z y : Site} {π : Path a z} {ω : ArrayEnv} {d q A C F ε : ℝ} {s t : ℤ}

/-- The score gain available by improving a path with fixed endpoints. -/
def loss (ω : ArrayEnv) (d q : ℝ) (π : Path a z) :=
  K ω d q π.le - π.centeredArrival ω d q

theorem loss_nonneg (ω : ArrayEnv) (d q : ℝ) (π : Path a z) :
    0 ≤ loss ω d q π := sub_nonneg.mpr (centeredArrival_le_K ..)

theorem loss_append (ω : ArrayEnv) (d q : ℝ) (α : Path a b) (β : Path b z) :
    loss ω d q α + loss ω d q β ≤ loss ω d q (α.append β) := by
  unfold loss
  rw [Path.centeredArrival_append]
  linarith only [K_superadditive ω d q α.le β.le]

/-- The deficit of the prefix ending at layer s, evaluated from the
stations so that the definition is independent of splitting choices. -/
def running (ω : ArrayEnv) (d q : ℝ) (π : Path a z) (s : ℤ) : ℝ :=
  let b := site (station π s) s
  if h : a ≤ b then K ω d q h -
    ((∑ i ∈ Finset.Ioc (layer a) s, ω (site (station π i) i)) -
      d*((b.1:ℝ)-a.1) - q*((s:ℝ)-layer a))
  else 0

theorem running_append (ω : ArrayEnv) (d q : ℝ) (α : Path a b) (β : Path b z) :
    running ω d q (α.append β) (layer b) = loss ω d q α := by
  have hb := station_eq_of_visits (show (α.append β).Visits b from ⟨α,β,rfl⟩)
  unfold running loss
  rw [hb,site_layer]
  dsimp only
  rw [dite_eq_left α.le,centeredArrival_sum]
  congr 3
  exact Finset.sum_congr rfl fun i hi => by
    obtain ⟨hl,hu⟩ := Finset.mem_Ioc.mp hi
    rw [station_before α β hl.le hu]

theorem running_first (ω : ArrayEnv) (d q : ℝ) (π : Path a z) :
    running ω d q π (layer a) = 0 := by
  rw [← Path.nil_append π,running_append]
  simp [loss,Path.centeredArrival]

theorem running_last (ω : ArrayEnv) (d q : ℝ) (π : Path a z) :
    running ω d q π (layer z) = loss ω d q π := by
  simpa only [Path.append_nil] using running_append ω d q π (Path.nil z)

/-- The segment witnesses the change in the running deficit. Improving
it cannot save more than the prefix deficit gained during that segment. -/
theorem segment (ω : ArrayEnv) (d q : ℝ) (π : Path a z)
    (ha : layer a ≤ s) (hst : s ≤ t) (hz : t ≤ layer z) :
    ∃ γ : Path (site (station π s) s) (site (station π t) t),
      loss ω d q γ ≤ running ω d q π t - running ω d q π s ∧
      ∀ i ∈ Icc s t, station γ i = station π i := by
  obtain ⟨α,γ,β,he⟩ := split_visits (visits_station π ha (hst.trans hz))
    (visits_station π (ha.trans hst) hz) (by simpa only [layer_site] using hst)
  refine ⟨γ,?_,?_⟩
  · have hl := running_append ω d q α (γ.append β)
    have hr := running_append ω d q (α.append γ) β
    rw [layer_site] at hl hr
    conv_rhs => rw [he,hl,← Path.append_assoc,hr]
    linarith only [loss_append ω d q α γ]
  · intro i hi
    conv_rhs => rw [he,station_append_right _ _ (by rw [layer_site]; exact hi.1),
      station_before _ _ (by rw [layer_site]; exact hi.1) (by rw [layer_site]; exact hi.2)]

theorem running_mono (ω : ArrayEnv) (d q : ℝ) (π : Path a z)
    (ha : layer a ≤ s) (hst : s ≤ t) (hz : t ≤ layer z) :
    running ω d q π s ≤ running ω d q π t := by
  obtain ⟨γ,hγ,_⟩ := segment ω d q π ha hst hz
  exact sub_nonneg.mp ((loss_nonneg ..).trans hγ)

end LPP.ShortSegments
