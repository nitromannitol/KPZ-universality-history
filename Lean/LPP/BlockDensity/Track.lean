module

public import LPP.Layer.Station
import Mathlib.Tactic.Linarith

/-! # Encoding k consecutive steps by a station and k bits -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.BlockDensity
open Layer

variable {k : ℕ} {a b : Site} {r : ℤ}

/-- The stations reached after the successive binary steps. -/
def track (i : ℤ) (c : Fin k → Bool) (n : ℕ) : ℤ :=
  i + ∑ j ∈ Finset.range n, if h : j < k then (if c ⟨j,h⟩ then 1 else 0) else 0

def sites (r i : ℤ) (c : Fin k → Bool) (j : Fin k) : Site :=
  site (track i c (j.val+1)) (r+j.val+1)

theorem sites_injective (r i : ℤ) (c : Fin k → Bool) :
    Function.Injective (sites r i c) := by
  intro j j' h
  have hh := congrArg layer h
  simp only [sites,layer_site] at hh
  omega

def steps (π : Path a b) (r : ℤ) (k : ℕ) (j : Fin k) : Bool :=
  decide (station π (r+j.val+1) - station π (r+j.val) = 1)

theorem track_steps (π : Path a b) (r : ℤ) (k : ℕ) {n : ℕ} (hn : n ≤ k) :
    track (station π r) (steps π r k) n = station π (r+n) := by
  induction n with
  | zero => simp [track]
  | succ n ih =>
    have hnk : n < k := hn
    have he := ih hnk.le
    unfold track at he ⊢
    rw [Finset.sum_range_succ,dite_eq_left hnk,← add_assoc,he,Int.natCast_succ,← add_assoc]
    rcases station_step π (r+n) with h|h
    · simp [steps,h]
      omega
    · simp [steps,h]
      omega

theorem sites_steps (π : Path a b) (r : ℤ) (k : ℕ) (j : Fin k) :
    sites r (station π r) (steps π r k) j =
      site (station π (r+j.val+1)) (r+j.val+1) := by
  rw [sites,track_steps π r k j.isLt,Int.natCast_succ,← add_assoc]

theorem sites_sum (π : Path a b) (r : ℤ) (k : ℕ) (ω : Site → ℝ) :
    (∑ j : Fin k, ω (sites r (station π r) (steps π r k) j)) =
      ∑ l ∈ Finset.Ioc r (r+k), ω (site (station π l) l) := by
  refine Finset.sum_bij (fun j _ => r+j.val+1) ?_ ?_ ?_ ?_
  · intro j _
    rw [Finset.mem_Ioc]
    omega
  · intro j _ j' _ h
    omega
  · intro l h
    obtain ⟨hl,hu⟩ := Finset.mem_Ioc.mp h
    exact ⟨⟨(l-r-1).toNat,by omega⟩,Finset.mem_univ _,by simp;omega⟩
  · intro j _
    rw [sites_steps]

theorem station_limits (π : Path a b) (hr : layer a ≤ r) (hr' : r ≤ layer b) :
    a.1 ≤ station π r ∧ station π r ≤ a.1 + (r-layer a) := by
  obtain ⟨σ,_,_⟩ := visits_station π hr hr'
  have h := σ.le.2
  simp only [site] at h
  exact ⟨σ.le.1,by unfold layer; omega⟩

end LPP.BlockDensity
