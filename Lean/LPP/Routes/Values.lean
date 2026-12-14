module

public import LPP.Routes.Junction
public import LPP.Routes.Side
public import LPP.LocalKernel.Prices

/-! # Unscaled values along a route and with the connections removed, p. 108 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.Routes.Plan
open LocalKernel RewardTubes Layer Priced BlockDensity

variable (p : Plan) (σ : ℝ) (P Q : ℤ → ℝ) (d q : ℝ) (ω : ArrayEnv)

def Open (j : ℕ) : Prop := ∃ a b : Site, ∃ π : Path a b,
  layer a = p.start j ∧ layer b = p.stop j ∧ Stays (p.reward σ j) π

def Whole : Prop := ∃ a b : Site, ∃ π : Path a b,
  layer a = p.start 0 ∧ layer b = p.stop p.N ∧ p.Follows σ π

/-- Only the two outermost endpoints carry prices. -/
def tickets (i j : ℕ) : Prices where
  input := insert (line p.v (p.rewardOrigin σ i) (p.start i))
    (band p.v (p.rewardOrigin σ i) p.W p.α (p.start i))
  output := insert (line p.v (p.rewardOrigin σ j) (p.stop j))
    (band p.v (p.rewardOrigin σ j) p.W p.α (p.stop j))
  input_ne := Finset.insert_nonempty ..
  output_ne := Finset.insert_nonempty ..
  P := fun l => if i = 0 then P l else 0
  Q := fun r => if j = p.N then Q r else 0

def part (i j : ℕ) : ℝ :=
  value (p.tickets σ P Q i j) (p.start i) (p.stop j) (p.route σ) d q ω

def V : ℝ := p.part σ P Q d q ω 0 p.N

def V0 : ℝ := ∑ j ∈ Finset.range (p.N+1), p.part σ P Q d q ω j j

def Targets (p : Plan) (σ d q y e : ℝ) (ω : ArrayEnv) (n : ℕ) : Prop :=
  ∀ j < n, ∃ F ξ : ℝ, ξ*F ≤ e ∧ (p.side σ j).Restricted (p.stop j) (p.start (j+1)) d q F ξ y ω

theorem measurable_part (i j : ℕ) : Measurable (fun η => p.part σ P Q d q η i j) :=
  Comparison.measurable_value ..

theorem measurable_V : Measurable (p.V σ P Q d q) := p.measurable_part σ P Q d q 0 p.N

theorem measurable_V0 : Measurable (p.V0 σ P Q d q) :=
  Finset.measurable_fun_sum _ fun i _ => p.measurable_part σ P Q d q i i

variable {p σ P Q d q ω} {zmin L : ℝ} {a b : Site} {π : Path a b} {i j : ℕ}

theorem start_mem (hW : 0 < p.W) (P Q : ℤ → ℝ) (j : ℕ)
    (ha : layer a = p.start i) (ha' : a ∈ p.reward σ i) :
    a.1 ∈ (p.tickets σ P Q i j).input := by
  apply Finset.mem_insert_of_mem
  exact (mem_band hW).mpr (by rw [← ha,site_layer]; exact ha')

theorem stop_mem (hW : 0 < p.W) (P Q : ℤ → ℝ) (i : ℕ)
    (hb : layer b = p.stop j) (hb' : b ∈ p.reward σ j) :
    b.1 ∈ (p.tickets σ P Q i j).output := by
  apply Finset.mem_insert_of_mem
  exact (mem_band hW).mpr (by rw [← hb,site_layer]; exact hb')

theorem reach_piece (hW : 0 < p.W) (P Q : ℤ → ℝ) (hi : i ≤ p.N) (hj : j ≤ p.N)
    (ha : layer a = p.start i) (hb : layer b = p.stop j) (hπ : p.Follows σ π)
    (ht : p.Timed) : Reach (p.tickets σ P Q i j) (p.start i) (p.stop j) (p.route σ) := by
  have ha' := (hπ π.visits_start).1 i hi ⟨ha.ge,ha.le.trans (ht.reward_lt i).le⟩
  have hb' := (hπ π.visits_end).1 j hj ⟨(ht.reward_lt j).le.trans hb.ge,hb.le⟩
  refine ⟨_,start_mem hW P Q j ha ha',_,stop_mem hW P Q i hb hb',?_⟩
  rw [← ha,← hb,site_layer,site_layer]
  exact ⟨π,hπ⟩

theorem reach_reward (ht : p.Timed) (hs : p.Spatial zmin L) (hσ : |σ| = 1)
    (P Q : ℤ → ℝ) (hj : j ≤ p.N) (ho : p.Open σ j) :
    Reach (p.tickets σ P Q j j) (p.start j) (p.stop j) (p.route σ) := by
  obtain ⟨a,b,π,ha,hb,hπ⟩ := ho
  exact reach_piece hs.width P Q hj hj ha hb ((follows_reward ht hs hσ hj ha hb).mpr hπ) ht

theorem V_attained (ht : p.Timed) (hW : 0 < p.W) (h : p.Whole σ)
    (P Q : ℤ → ℝ) (d q : ℝ) (ω : ArrayEnv) :
    ∃ a b : Site, ∃ π : Path a b, layer a = p.start 0 ∧ layer b = p.stop p.N ∧
      p.Follows σ π ∧ p.V σ P Q d q ω = P a.1 + π.centeredArrival ω d q + Q b.1 := by
  obtain ⟨a,b,π,ha,hb,hπ⟩ := h
  obtain ⟨l,_,r,_,τ,hτ,he⟩ := (reach_piece hW P Q (Nat.zero_le _) le_rfl ha hb hπ ht).attained d q ω
  exact ⟨_,_,τ,layer_site ..,layer_site ..,hτ,by simpa only [V,part,tickets,site,↓reduceIte] using he⟩

theorem le_V (ht : p.Timed) (hW : 0 < p.W) (P Q : ℤ → ℝ) (d q : ℝ) (ω : ArrayEnv)
    (ha : layer a = p.start 0) (hb : layer b = p.stop p.N) (hπ : p.Follows σ π) :
    P a.1 + π.centeredArrival ω d q + Q b.1 ≤ p.V σ P Q d q ω := by
  have ha' := (hπ π.visits_start).1 0 (Nat.zero_le _) ⟨ha.ge,ha.le.trans (ht.reward_lt _).le⟩
  have hb' := (hπ π.visits_end).1 p.N le_rfl ⟨(ht.reward_lt _).le.trans hb.ge,hb.le⟩
  have hm : P a.1 + π.centeredArrival ω d q + Q b.1 ∈
      scores (p.tickets σ P Q 0 p.N) (p.start 0) (p.stop p.N) (p.route σ) d q ω := by
    refine ⟨_,start_mem hW P Q _ ha ha',_,stop_mem hW P Q _ hb hb',?_⟩
    rw [← ha,← hb,site_layer,site_layer]
    exact ⟨π,hπ,by simp [tickets]⟩
  exact le_csSup (scores_finite ..).bddAbove hm

end LPP.Routes.Plan
