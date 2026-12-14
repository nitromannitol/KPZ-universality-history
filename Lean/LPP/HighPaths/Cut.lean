module

public import LPP.HighPaths.Basic
public import LPP.Layer.Station
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cutting a path at equal time intervals, pp. 95–96 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.HighPaths
open Layer

variable {a b : Site} {π : Path a b} {H s T : ℤ} {m : ℕ}
  {ω : Site → ℝ} {d q v c W A X F U : ℝ}

/-- The first m blocks are complete. The part after those blocks only
enters through the bound on the suffix. -/
theorem cut (hH : 0 < H) (hlen : layer a + m*H ≤ layer b)
    (he : -(m:ℝ)*F + U < π.centeredArrival ω d q)
    (hu : ∀ (u : Site) (τ : Path a u) (σ : Path u b), π = τ.append σ →
      σ.centeredArrival ω d q ≤ U) :
    ∃ j : ℕ, j < m ∧ ∃ (i z : Site) (σ : Path i z),
      layer i = layer a + j*H ∧ layer z = layer i + H ∧
      (∀ u, σ.Visits u → π.Visits u) ∧ -F ≤ σ.centeredArrival ω d q := by
  induction m generalizing a with
  | zero =>
    have hh := hu a (Path.nil a) π rfl
    simp only [Nat.cast_zero,neg_zero,zero_mul,zero_add] at he
    exact (he.not_ge hh).elim
  | succ m ih =>
    rw [Nat.cast_succ,add_mul,one_mul] at hlen
    have hm : 0 ≤ (m:ℤ)*H := by positivity
    let z := site (station π (layer a+H)) (layer a+H)
    have hz : layer z = layer a+H := layer_site ..
    have hv : π.Visits z := visits_station π (by omega) (by omega)
    obtain ⟨τ,σ,hπ⟩ := hv
    by_cases hs : -F ≤ τ.centeredArrival ω d q
    · refine ⟨0,Nat.succ_pos _,a,z,τ,by simp,hz,?_,hs⟩
      rintro u ⟨l,r,ht⟩
      exact ⟨l,r.append σ,by rw [hπ,ht,Path.append_assoc]⟩
    have he' : -(m:ℝ)*F + U < σ.centeredArrival ω d q := by
      rw [hπ,Path.centeredArrival_append,Nat.cast_succ] at he
      linarith only [he,lt_of_not_ge hs]
    have hu' (u : Site) (l : Path z u) (r : Path u b) (ht : σ = l.append r) :
        r.centeredArrival ω d q ≤ U :=
      hu u (τ.append l) r (by rw [hπ,ht,Path.append_assoc])
    obtain ⟨j,hj,i,w,δ,hi,hw,hh,hδ⟩ := ih (by omega) he' hu'
    refine ⟨j+1,Nat.succ_lt_succ hj,i,w,δ,?_,hw,?_,hδ⟩
    · rw [hi,hz,Nat.cast_succ]; ring
    · intro u h
      obtain ⟨l,r,ht⟩ := hh _ h
      exact ⟨τ.append l,r,by rw [hπ,ht,Path.append_assoc]⟩

theorem Good.cut (h : Good ω d q v c W A X s T π)
    (hH : 0 < H) (hlen : (m:ℤ)*H ≤ T) (hF : 2*X*A < m*F) :
    ∃ j : Fin m, ∃ (i z : Site) (σ : Path i z),
      layer i = s + j.val*H ∧ layer z = layer i + H ∧
      (∀ u, σ.Visits u → π.Visits u) ∧ |x v c W z| ≤ X ∧ -F ≤ σ.centeredArrival ω d q := by
  have he : -(m:ℝ)*F + X*A < π.centeredArrival ω d q := by
    linarith only [hF,h.2.2.2.1]
  have ht : layer a + m*H ≤ layer b := by rw [h.1,h.2.1]; exact add_le_add le_rfl hlen
  obtain ⟨j,hj,i,z,σ,hi,hz,hh,hσ⟩ := HighPaths.cut hH ht he h.2.2.2.2
  rw [h.1] at hi
  exact ⟨⟨j,hj⟩,i,z,σ,hi,hz,hh,h.2.2.1 z (hh z σ.visits_end),hσ⟩

end LPP.HighPaths
