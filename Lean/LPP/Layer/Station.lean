module

public import LPP.Layer.Basic

/-! # Station of a path on each layer, §7.1 -/

@[expose] public section
noncomputable section

namespace LPP.Layer

variable {a b u : Site} {r : ℤ}

/-- The station at layer r. Outside the path interval it stays equal
to the station at the nearer endpoint. -/
def station : {a b : Site} → Path a b → ℤ → ℤ
  | a, _, .nil _, _ => a.1
  | a, _, .cons _ π, r => if r ≤ layer a then a.1 else station π r

theorem station_first (π : Path a b) (h : r ≤ layer a) : station π r = a.1 := by
  cases π with
  | nil => rfl
  | cons e π => simp [station,h]

theorem station_last (π : Path a b) (h : layer b ≤ r) : station π r = b.1 := by
  induction π with
  | nil => rfl
  | cons e π ih =>
    have he := e.layer_eq
    have hb := layer_mono π.le
    rw [station, ite_eq_right (by omega),ih h]

theorem station_append_right (π : Path a u) (τ : Path u b) (h : layer u ≤ r) :
    station (π.append τ) r = station τ r := by
  induction π with
  | nil => rfl
  | cons e π ih =>
    have he := e.layer_eq
    have hu := layer_mono π.le
    rw [Path.append, station, ite_eq_right (by omega),ih τ h]

theorem station_eq_of_visits {π : Path a b} (h : π.Visits u) :
    station π (layer u) = u.1 := by
  obtain ⟨τ,σ,rfl⟩ := h
  rw [station_append_right τ σ le_rfl,station_first σ le_rfl]

theorem visits_station (π : Path a b) (hl : layer a ≤ r) (hu : r ≤ layer b) :
    π.Visits (site (station π r) r) := by
  induction π with
  | nil a =>
    rw [le_antisymm hu hl,station_first _ le_rfl,site_layer]
    exact (Path.nil a).visits_start
  | @cons a u b e π ih =>
    rcases hl.eq_or_lt with rfl | h
    · rw [station_first _ le_rfl,site_layer]
      exact Path.visits_start _
    have he := e.layer_eq
    rw [station,ite_eq_right h.not_ge]
    exact (ih (by omega) hu).cons e

theorem visits_site_iff (π : Path a b) {i : ℤ} :
    π.Visits (site i r) ↔ layer a ≤ r ∧ r ≤ layer b ∧ station π r = i := by
  constructor
  · intro h
    have he := station_eq_of_visits h
    obtain ⟨τ,σ,_⟩ := h
    exact ⟨by simpa using layer_mono τ.le, by simpa using layer_mono σ.le,
      by simpa [site,layer] using he⟩
  · rintro ⟨hl,hu,rfl⟩
    exact visits_station π hl hu

/-- The station increment is either zero or one. -/
theorem station_step (π : Path a b) (r : ℤ) :
    station π (r+1) - station π r = 0 ∨ station π (r+1) - station π r = 1 := by
  induction π with
  | nil => simp [station]
  | @cons a u b e π ih =>
    have he := e.layer_eq
    rcases lt_trichotomy r (layer a) with h | h | h
    · left
      rw [station_first _ (by omega),station_first _ h.le, sub_self]
    · rw [station_first _ h.le,station,ite_eq_right (by omega),station_first π (by omega)]
      have hs := e.le.1
      have hu := e.fst_le
      omega
    · simp only [station,ite_eq_right h.not_ge,ite_eq_right (show ¬ r+1 ≤ layer a by omega)]
      exact ih

theorem arrival_sum (ω : Site → ℝ) (π : Path a b) :
    π.arrival ω =
      ∑ r ∈ Finset.Ioc (layer a) (layer b), ω (site (station π r) r) := by
  induction π with
  | nil => simp
  | @cons a u b e π ih =>
    have he := e.layer_eq
    have hu := layer_mono π.le
    have hi : Finset.Ioc (layer a) (layer b) =
        insert (layer u) (Finset.Ioc (layer u) (layer b)) := by
      ext r
      simp only [Finset.mem_Ioc, Finset.mem_insert]
      omega
    rw [Path.arrival_cons,hi,Finset.sum_insert (by simp),ih,
      station_eq_of_visits (π.visits_start.cons e),site_layer]
    refine congrArg (_ + ·) (Finset.sum_congr rfl ?_)
    intro r hr
    have hh := (Finset.mem_Ioc.mp hr).1
    rw [station,ite_eq_right (by omega)]

theorem centeredArrival_sum (ω : Site → ℝ) (d q : ℝ) (π : Path a b) :
    π.centeredArrival ω d q =
      (∑ r ∈ Finset.Ioc (layer a) (layer b), ω (site (station π r) r)) -
        d*((b.1:ℝ)-a.1) - q*((layer b:ℝ)-layer a) := by
  rw [Path.centeredArrival,arrival_sum]

end LPP.Layer
