module

public import LPP.SeparationPosition.Mesh
public import LPP.Slab.EntranceTail
public import LPP.Directional.BracketFilter
public import LPP.Layer.UniformCounted
public import LPP.RewardTubes.Reads
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A finite line test on the layers of one annulus, p. 111 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

/-- One endpoint is fixed and the other one is free. Restricting the witness
to the tested layers keeps the event local even if the witness was obtained
from an infinite recovering path. -/
def track (a : Site) (n : ℕ) (v w : ℝ) : Set ArrayEnv :=
  {ω | ∃ b : Site, ∃ π : Path a b, layer b = layer a+n ∧ π.IsGeodesic ω ∧
    ∀ k : ℕ, k ≤ n → |(station π (layer a+k):ℝ)-a.1-v*k| ≤ w}

theorem reads_track (a : Site) (n : ℕ) (v w : ℝ) :
    Reads (layers (layer a) (layer a+n)) (track a n v w) := by
  have hh : ScoreEvent (layer a) (layer a+n) (track a n v w) := by
    constructor
    · simp only [track,ofPred_exists,ofPred_and]
      refine MeasurableSet.iUnion fun b => MeasurableSet.iUnion fun π => ?_
      exact (measurableSet_setOfPred.mpr measurable_const).inter
        ((measurableSet_isGeodesic π).inter (measurableSet_setOfPred.mpr measurable_const))
    intro ω η h
    simp only [track,mem_ofPred]
    refine exists_congr fun b => exists_congr fun π => and_congr_right fun hb =>
      and_congr ?_ Iff.rfl
    have he := h _ _ le_rfl hb.le
    rw [isGeodesic_iff_centeredArrival ω 0 0 π.le,isGeodesic_iff_centeredArrival η 0 0 π.le,
      he π 0 0,K_congr π.le (fun τ => he τ 0 0)]
  exact ⟨hh.1,hh.congr⟩

variable {n : ℕ} {v w : ℝ} {ω : ArrayEnv}

theorem track_shift (a : Site) (h : translate a ω ∈ track 0 n v w) :
    ω ∈ track a n v w := by
  obtain ⟨b,π,hb,hπ,hw⟩ := h
  have ha : ω ∈ track (0+a) n v w := by
    refine ⟨b+a,π.shift a,?_,?_,?_⟩
    · simp only [layer,Prod.fst_add,Prod.snd_add] at hb ⊢
      omega
    · rw [Path.IsGeodesic,Path.departure_shift,hπ,passage_translate]
    intro k hk
    have hu : layer (0:Site)+k ≤ layer b := by rw [hb]; omega
    have he := station_eq_of_visits (shift_visits a
      (visits_station π (le_add_of_nonneg_right (Int.natCast_nonneg k)) hu))
    have hid : layer (site (station π (layer 0+k)) (layer 0+k) + a) = layer (0+a)+k := by
      simp [site,layer]
      ring
    rw [hid] at he
    rw [he]
    simpa [site] using hw k hk
  simpa using ha

end LPP.Annulus
