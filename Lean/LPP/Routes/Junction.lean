module

public import LPP.Routes.Windows

/-! # The two restrictions at the common cuts, pp. 105–108 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Routes.Plan
open Layer LocalKernel Alternation

variable {p : Plan} {zmin L σ : ℝ} {j : ℕ} {a b : Site} {π : Path a b}

/-- An entire reward tube, including its two cuts, is allowed by the
route. On either shared cut the neighboring window contains the tube. -/
theorem route_at_reward (ht : p.Timed) (hs : p.Spatial zmin L)
    (hσ : |σ| = 1) (hj : j ≤ p.N) (ha : layer a ∈ Icc (p.start j) (p.stop j)) :
    a ∈ p.route σ ↔ a ∈ p.reward σ j := by
  refine ⟨fun h => h.1 j hj ha,fun he => ⟨?_,?_⟩⟩
  · intro k _ hk
    rcases lt_trichotomy k j with h|rfl|h
    · exact False.elim ((ht.separated h).not_ge (ha.1.trans hk.2))
    · exact he
    exact False.elim ((ht.separated h).not_ge (hk.1.trans ha.2))
  intro k _ hk
  rcases lt_trichotomy k j with h|rfl|h
  · have hl : p.start (k+1) ≤ p.start j := ht.start_mono.monotone h
    have eq := le_antisymm hk.2 (hl.trans ha.1)
    have hjk : k+1 = j := ht.start_mono.injective (le_antisymm hl (ha.1.trans hk.2))
    subst j
    have hn := hs.output_link hσ (hs.reward_output he eq)
    rwa [← eq,site_layer] at hn
  · have eq := le_antisymm ha.2 hk.1
    have hn := hs.input_link (hs.reward_input he eq)
    rwa [← eq,site_layer] at hn
  exact False.elim ((ht.stop_mono h).not_ge (hk.1.trans ha.2))

theorem route_at_link (ht : p.Timed) (hj : j < p.N)
    (ha : layer a ∈ Ioo (p.stop j) (p.start (j+1))) :
    a ∈ p.route σ ↔ a ∈ p.link σ j := by
  refine ⟨fun h => h.2 j hj ⟨ha.1.le,ha.2.le⟩,fun he => ⟨?_,?_⟩⟩
  · intro k _ hk
    rcases le_or_gt k j with h|h
    · exact False.elim (ha.1.not_ge (hk.2.trans (ht.stop_mono.monotone h)))
    exact False.elim (ha.2.not_ge ((ht.start_mono.monotone h).trans hk.1))
  intro k _ hk
  rcases lt_trichotomy k j with h|rfl|h
  · have hl : p.start (k+1) ≤ p.start j := ht.start_mono.monotone h
    exact False.elim (ha.1.not_ge (hk.2.trans (hl.trans (ht.reward_lt j).le)))
  · exact he
  have hl : p.start (j+1) ≤ p.start k := ht.start_mono.monotone h
  exact False.elim (ha.2.not_ge (hl.trans ((ht.reward_lt k).le.trans hk.1)))

theorem follows_reward (ht : p.Timed) (hs : p.Spatial zmin L)
    (hσ : |σ| = 1) (hj : j ≤ p.N)
    (ha : layer a = p.start j) (hb : layer b = p.stop j) :
    p.Follows σ π ↔ Stays (p.reward σ j) π := by
  have hall {z : Site} (hz : π.Visits z) : z ∈ p.route σ ↔ z ∈ p.reward σ j :=
    route_at_reward ht hs hσ hj
      ⟨ha.ge.trans (visit_layer hz).1,(visit_layer hz).2.trans hb.le⟩
  exact ⟨fun h _ hz => (hall hz).mp (h hz),fun h _ hz => (hall hz).mpr (h hz)⟩

private theorem visit_unique {x y : Site} (hx : π.Visits x) (hy : π.Visits y)
    (he : layer x = layer y) : x = y := by
  have h := station_eq_of_visits hx
  rw [he,station_eq_of_visits hy] at h
  exact (site_layer x).symm.trans (by rw [← h,he,site_layer])

/-- Restricted maximization along a single connection between reward
endpoints does not change when the full route is imposed. -/
theorem follows_link (ht : p.Timed) (hs : p.Spatial zmin L)
    (hσ : |σ| = 1) (hj : j < p.N)
    (ha : layer a = p.stop j) (hb : layer b = p.start (j+1))
    (ha' : a ∈ p.reward σ j) (hb' : b ∈ p.reward σ (j+1)) :
    p.Follows σ π ↔ Stays (p.link σ j) π := by
  have hall {z : Site} (hz : π.Visits z) : layer z ∈ Icc (p.stop j) (p.start (j+1)) :=
    ⟨ha.ge.trans (visit_layer hz).1,(visit_layer hz).2.trans hb.le⟩
  refine ⟨fun h _ hz => (h hz).2 j hj (hall hz),?_⟩
  intro h z hz
  rcases (hall hz).1.eq_or_lt with he|he
  · have he' := visit_unique hz π.visits_start (he.symm.trans ha.symm)
    subst z
    exact (route_at_reward ht hs hσ hj.le ⟨(ht.reward_lt j).le.trans ha.ge,ha.le⟩).mpr ha'
  rcases (hall hz).2.eq_or_lt with he'|he'
  · have hx := visit_unique hz π.visits_end (he'.trans hb.symm)
    subst z
    exact (route_at_reward ht hs hσ (show j+1 ≤ p.N from hj)
      ⟨hb.ge,hb.le.trans (ht.reward_lt _).le⟩).mpr hb'
  exact (route_at_link ht hj ⟨he,he'⟩).mpr (h hz)

end LPP.Routes.Plan
