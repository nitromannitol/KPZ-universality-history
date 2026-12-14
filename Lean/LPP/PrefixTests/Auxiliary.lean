module

public import LPP.InnerBox.Probability
public import LPP.CommonPrefix.Plan
public import LPP.RewardTrial.Exterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The auxiliary test uses just the counted layers of the middle interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

variable {s t : ℤ} {a b : Site} {ω η : ArrayEnv}
    {X : Site → ℝ} {C z : ℝ} {w : Cuts}

theorem path_eq (he : EqOn ω η (layers s t)) (π : Path a b)
    (hl : s ≤ layer a) (hr : layer b ≤ t) : π.arrival ω = π.arrival η := by
  induction π with
  | nil => rfl
  | @cons a y b h π ih =>
    have hy : s < layer y := by rw [h.layer_eq]; omega
    have hv : y ∈ layers s t := ⟨hy,(layer_mono π.le).trans hr⟩
    rw [Path.arrival,Path.arrival,he hv,ih hy.le hr]

theorem maximum_eq (he : EqOn ω η (layers s t)) (h : a ≤ b)
    (hl : s ≤ layer a) (hr : layer b ≤ t) : arrival ω h = arrival η h :=
  iSup_congr fun π => path_eq he π hl hr

theorem geodesic (he : EqOn ω η (layers s t)) (π : Path a b)
    (hl : s ≤ layer a) (hr : layer b ≤ t) :
    π.IsGeodesic ω ↔ π.IsGeodesic η := by
  rw [Path.isGeodesic_iff_arrival,Path.isGeodesic_iff_arrival,
    path_eq he π hl hr,maximum_eq he _ hl hr]

theorem transfer (he : EqOn ω η (layers w.l w.r))
    (h : Auxiliary X w C z ω) : Auxiliary X w C z η := by
  have hu := w.lu.le
  have hv := w.vr.le
  refine ⟨?_,?_,?_,?_,h.reach⟩
  · intro a b ha hb h₁ h₂ π hπ
    exact h.full a b ha hb h₁ h₂ π ((geodesic he π ha.ge hb.le).mpr hπ)
  · intro a b ha hb h₁ h₂ π hπ
    exact h.inner a b ha hb h₁ h₂ π
      ((geodesic he π (hu.trans ha.ge) (hb.le.trans hv)).mpr hπ)
  · intro a b ha hb h₁ h₂ π hπ
    exact h.short a b ha hb h₁ h₂ π ((geodesic he π ha.ge hb.le).mpr hπ)
  intro a b x y ha hb hx hy h₁ h₂ h₃ h₄ hax hay hbx hby
  have hh := h.add a b x y ha hb hx hy h₁ h₂ h₃ h₄ hax hay hbx hby
  rw [maximum_eq he hax (by omega) (by omega),maximum_eq he hby (by omega) (by omega),
    maximum_eq he hay (by omega) (by omega),maximum_eq he hbx (by omega) (by omega)] at hh
  exact hh

theorem reads_auxiliary (X : Site → ℝ) (w : Cuts) (C z : ℝ) :
    Reads (layers w.l w.r) {ω | Auxiliary X w C z ω} := by
  refine ⟨measurableSet_auxiliary ..,?_⟩
  intro ω η he
  have ht : EqOn ω η (layers w.l w.r) := fun _ hv => he _ hv
  exact ⟨transfer ht,transfer ht.symm⟩

end LPP.PrefixTests
