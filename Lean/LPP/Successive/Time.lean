module

public import LPP.Routes.Time
public import LPP.Priced.StripBasic

/-! # Disjoint counted layers in a route -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Successive
open Priced

variable {p : Routes.Plan} {j k : ℕ}

theorem layers_disjoint {s t s' t' : ℤ} (h : t ≤ s') :
    Disjoint (layers s t) (layers s' t') :=
  Set.disjoint_left.mpr fun _ ha hb => (h.trans_lt hb.1).not_ge ha.2

theorem link_disjoint (ht : p.Timed) (hne : j ≠ k) :
    Disjoint (layers (p.stop j) (p.start (j+1))) (layers (p.stop k) (p.start (k+1))) := by
  rcases lt_or_gt_of_ne hne with h | h
  · exact layers_disjoint ((ht.start_mono.monotone h).trans (ht.reward_lt k).le)
  exact (layers_disjoint ((ht.start_mono.monotone h).trans (ht.reward_lt j).le)).symm

theorem link_reward (ht : p.Timed) (j k : ℕ) :
    Disjoint (layers (p.stop j) (p.start (j+1))) (layers (p.start k) (p.stop k)) := by
  rcases lt_or_ge j k with h | h
  · exact layers_disjoint (ht.start_mono.monotone h)
  exact (layers_disjoint (ht.stop_mono.monotone h)).symm

theorem reward_disjoint (ht : p.Timed) (hne : j ≠ k) :
    Disjoint (layers (p.start j) (p.stop j)) (layers (p.start k) (p.stop k)) := by
  rcases lt_or_gt_of_ne hne with h | h
  · exact layers_disjoint (ht.separated h).le
  exact (layers_disjoint (ht.separated h).le).symm

end LPP.Successive
