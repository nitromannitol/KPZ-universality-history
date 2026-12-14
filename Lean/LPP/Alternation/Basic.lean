module

public import LPP.Layer.Confinement
public import LPP.LocalKernel.Basic
import Mathlib.Tactic.Linarith

/-! # Nearly optimal paths and their positions at the prescribed cuts, p. 98 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Alternation
open Layer BlockDensity LocalKernel

/-- Deficit at the path's own endpoints in units of A. -/
def Near (ω : ArrayEnv) (d q A ε : ℝ) {a b : Site} (π : Path a b) : Prop :=
  K ω d q π.le - ε*A ≤ π.centeredArrival ω d q

/-- The station at a layer, in moving coordinates. -/
def pos (v c W : ℝ) {a b : Site} (π : Path a b) (t : ℤ) : ℝ :=
  x v c W (site (station π t) t)

/-- Common estimates for all the 4-optimal paths with outer endpoints in
the enlarged windows. They control every pair of points on a subpath. -/
def Regular (ω : ArrayEnv) (d q A v c W B M θ : ℝ) (T : ℤ) : Prop :=
  ∀ {a b : Site} (π : Path a b), layer a = 0 → layer b = T →
    |x v c W a| ≤ B+1 → |x v c W b| ≤ B+1 → Near ω d q A 4 π →
      (∀ t ∈ Icc (0:ℤ) T, |pos v c W π t| ≤ M) ∧
      (∀ t ∈ Icc (0:ℤ) T, ∀ u ∈ Icc (0:ℤ) T,
        |pos v c W π u - pos v c W π t| ≤ M*(|(u:ℝ)-t|/T)^θ)

variable {ω : ArrayEnv} {d q A v c W B M θ ε ε' : ℝ} {T : ℤ}
    {a b l r : Site} {π : Path a b}

theorem Near.mono (h : Near ω d q A ε π) (hA : 0 ≤ A) (hle : ε ≤ ε') :
    Near ω d q A ε' π :=
  le_trans (sub_le_sub_left (mul_le_mul_of_nonneg_right hle hA) _) h

theorem pos_visit (v c W : ℝ) (hz : π.Visits l) :
    pos v c W π (layer l) = x v c W l := by
  rw [pos,station_eq_of_visits hz,site_layer]

theorem visit_layer (h : π.Visits l) : layer a ≤ layer l ∧ layer l ≤ layer b := by
  obtain ⟨u,w,_⟩ := h
  exact ⟨layer_mono u.le,layer_mono w.le⟩

/-- Splitting at the two prescribed sites includes both boundary cuts. -/
theorem split_visits (hl : π.Visits l) (hr : π.Visits r) (hle : layer l ≤ layer r) :
    ∃ (u : Path a l) (w : Path l r) (z : Path r b), π = u.append (w.append z) := by
  obtain ⟨u,y,he⟩ := hl
  have hr' : y.Visits r := by
    have h := visits_station y hle (visit_layer hr).2
    have hi := station_eq_of_visits hr
    rw [he,station_append_right _ _ hle] at hi
    rwa [hi,site_layer] at h
  obtain ⟨w,z,hy⟩ := hr'
  exact ⟨u,w,z,by rw [he,hy]⟩

theorem visits_append_iff {a b z u : Site} {α : Path a z} {β : Path z b} :
    (α.append β).Visits u ↔ α.Visits u ∨ β.Visits u := by
  have h : z ∈ insert b β.departureSites := β.visits_iff_mem_insert.mp β.visits_start
  simp only [Path.visits_iff_mem_insert,Path.departureSites_append,Finset.mem_insert,
    Finset.mem_union] at h ⊢
  by_cases h' : u = z
  · subst u
    tauto
  tauto

theorem meet_between {a' b' : Site} (π : Path a b) (τ : Path a' b') {u w : ℤ}
    (hu : layer a ≤ u) (hu' : layer a' ≤ u) (huw : u ≤ w)
    (hw : w ≤ layer b) (hw' : w ≤ layer b')
    (h₁ : station π u ≤ station τ u) (h₂ : station τ w ≤ station π w) :
    ∃ z : Site, π.Visits z ∧ τ.Visits z ∧ u ≤ layer z ∧ layer z ≤ w := by
  obtain ⟨l,m,r,he⟩ := split_visits (visits_station π hu (huw.trans hw))
    (visits_station π (hu.trans huw) hw) (by simpa only [layer_site] using huw)
  obtain ⟨l',m',r',he'⟩ := split_visits (visits_station τ hu' (huw.trans hw'))
    (visits_station τ (hu'.trans huw) hw') (by simpa only [layer_site] using huw)
  obtain ⟨z,hz,hz'⟩ := m.meet m' ⟨h₁,sub_le_sub_left h₁ _⟩ ⟨h₂,sub_le_sub_left h₂ _⟩
  refine ⟨z,?_,?_,by simpa only [layer_site] using visit_layer hz⟩
  · rw [he]
    exact visits_append_iff.mpr (.inr (visits_append_iff.mpr (.inl hz)))
  rw [he']
  exact visits_append_iff.mpr (.inr (visits_append_iff.mpr (.inl hz')))

end LPP.Alternation
