module

public import LPP.Layer.Track
public import LPP.Layer.SpatialTurn
public import LPP.Layer.StationaryBasic
public import LPP.HighPaths.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Paths from the ancestors to the selected output sites, pp. 95–96 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail HighPaths

variable {s : State} {a b z : Site} {r : ℤ}

/-- A finite portion of the deterministic backward ray, with its exact
arrival weight and the identity of the station visited on every layer. -/
theorem back_path (hs : ∀ x, Update x s) (b : Site) (r : ℤ) (hr : r ≤ layer b) :
    ∃ π : Path (back s b r) b,
      π.arrival (halfTurn 0 (weights s)) = increment s (-b) (-(back s b r)) ∧
      ∀ z : Site, π.Visits z → z = back s b (layer z) := by
  induction n : (layer b-r).toNat generalizing r with
  | zero =>
    rw [show r = layer b by omega,back_self]
    refine ⟨Path.nil b,by simp [increment],?_⟩
    intro z hz
    have he : z = b := by
      obtain ⟨l,u,_⟩ := hz
      exact le_antisymm u.le l.le
    simp [he]
  | succ k ih =>
    have hr' : r+1 ≤ layer b := by omega
    obtain ⟨π,hπ,hv⟩ := ih (r+1) hr' (by omega)
    have hn : -(back s b r) = nextSite s (-(back s b (r+1))) := by
      simp only [back,neg_neg,n,show (layer b-(r+1)).toNat = k by omega]
      exact Function.iterate_succ_apply' ..
    have hu : Step (back s b r) (back s b (r+1)) := by
      have he := step_neg (next_step s (-(back s b (r+1))))
      rwa [← hn,neg_neg,neg_neg] at he
    refine ⟨Path.cons hu π,?_,?_⟩
    · have hc := increment_add s (-b) (-(back s b (r+1))) (-(back s b r))
      rw [hn,next_eq (hs _)] at hc
      rw [Path.arrival_cons,hπ,halfTurn,zero_sub,add_comm,hn,hc]
    intro z hz
    have hz' : z ∈ insert b (insert (back s b r) π.departureSites) :=
      (Path.visits_iff_mem_insert _).mp hz
    rw [Finset.insert_comm,Finset.mem_insert] at hz'
    rcases hz' with rfl|hz'
    · rw [layer_back s hr]
    exact hv z ((Path.visits_iff_mem_insert π).mpr hz')

theorem back_disjoint {u : Site} {π : Path (back s b r) b} {τ : Path (back s u r) u}
    (hπ : ∀ z, π.Visits z → z = back s b (layer z))
    (hτ : ∀ z, τ.Visits z → z = back s u (layer z))
    (hr : r ≤ layer b) (hne : back s b r ≠ back s u r)
    (hz : π.Visits z) : ¬ τ.Visits z := by
  intro hw
  have he := (hπ z hz).symm.trans (hτ z hw)
  obtain ⟨l,v,_⟩ := hz
  obtain ⟨_,w,_⟩ := hw
  have hrz := layer_mono l.le
  rw [layer_back s hr] at hrz
  exact hne (by rw [← back_back s (layer_mono v.le) hrz,he,back_back s (layer_mono w.le) hrz])

end LPP.Ancestors
