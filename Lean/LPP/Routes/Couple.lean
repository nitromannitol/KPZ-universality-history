module

public import LPP.Routes.Offer
import Mathlib.Tactic.Linarith

/-! # Optimizing across one connection with its outer prices fixed, p. 108 -/

@[expose] public section
noncomputable section
open Set
open scoped Classical

namespace LPP.Routes.Plan
open LocalKernel Layer Priced BlockDensity

variable {p : Plan} {σ d q zmin L : ℝ} {P Q : ℤ → ℝ} {j : ℕ} {ω η : ArrayEnv}

theorem Ready.value_eq (h : p.Ready σ P Q j) (ht : p.Timed) (hs : p.Spatial zmin L)
    (hσ : |σ| = 1) (hj : j < p.N) (d q : ℝ) (ω η : ArrayEnv)
    (he : ∀ z : Site, layer z ∉ Ioc (p.stop j) (p.start (j+1)) → η z = ω z)
    (hr : Reach (p.offerAt σ P Q j d q ω) (p.stop j) (p.start (j+1)) (p.link σ j)) :
    Reach (p.tickets σ P Q 0 (j+1)) (p.start 0) (p.stop (j+1)) (p.route σ) ∧
    p.part σ P Q d q η 0 (j+1) =
      value (p.offerAt σ P Q j d q ω) (p.stop j) (p.start (j+1)) (p.link σ j) d q η := by
  rw [h.eq] at hr ⊢
  let X := p.tickets σ P Q 0 (j+1)
  let Y := middle d q ω h.1 h.2
  have left {i l : ℤ} {π : Path (site i (p.start 0)) (site l (p.stop j))}
      (hπ : Stays (p.route σ) π) : π.centeredArrival η d q = π.centeredArrival ω d q :=
    hπ.score d q fun z _ hz => he z fun hx => hz.2.not_gt hx.1
  have right {r k : ℤ} {π : Path (site r (p.start (j+1))) (site k (p.stop (j+1)))}
      (hπ : Stays (p.route σ) π) : π.centeredArrival η d q = π.centeredArrival ω d q :=
    hπ.score d q fun z _ hz => he z fun hx => hx.2.not_gt hz.1
  have lower : Reach X (p.start 0) (p.stop (j+1)) (p.route σ) ∧
      value Y (p.stop j) (p.start (j+1)) (p.link σ j) d q η ≤
      p.part σ P Q d q η 0 (j+1) := by
    obtain ⟨l,hl,r,hr,γ,hγ,hv⟩ := hr.attained d q η
    have hx : Reach (toCut X l) (p.start 0) (p.stop j) (p.route σ) :=
      (Finset.mem_filter.mp (show l ∈ p.leftList σ P Q j from hl)).2
    have hy : Reach (fromCut X r) (p.start (j+1)) (p.stop (j+1)) (p.route σ) :=
      (Finset.mem_filter.mp (show r ∈ p.rightList σ P Q j from hr)).2
    obtain ⟨i,hi,α,hα,he₁⟩ := prefix_attained hx d q ω
    obtain ⟨k,hk,β,hβ,he₂⟩ := suffix_attained hy d q ω
    have h₁ := (hα α.visits_end).1 j hj.le
      (by rw [layer_site]; exact ⟨(ht.reward_lt j).le,le_rfl⟩)
    have h₂ := (hβ β.visits_start).1 (j+1) hj
      (by rw [layer_site]; exact ⟨le_rfl,(ht.reward_lt _).le⟩)
    have hg := (follows_link (π := γ) ht hs hσ hj (layer_site ..) (layer_site ..) h₁ h₂).mpr hγ
    have hall : Stays (p.route σ) (α.append (γ.append β)) :=
      stays_append.mpr ⟨hα,stays_append.mpr ⟨hg,hβ⟩⟩
    refine ⟨⟨i,hi,k,hk,_,hall⟩,hv.le.trans ?_⟩
    apply le_trans _ (le_value (X := X) d q η hi hk hall)
    change value (toCut X l) _ _ _ _ _ _ + γ.centeredArrival η d q +
      value (fromCut X r) _ _ _ _ _ _ ≤ _
    rw [he₁,he₂,Path.centeredArrival_append,Path.centeredArrival_append,left hα,right hβ]
    exact le_of_eq (by ac_rfl)
  refine ⟨lower.1,le_antisymm (value_le lower.1 ?_) lower.2⟩
  intro i hi k hk π hπ
  have hu := (ht.reward_lt 0).le.trans (ht.stop_mono.monotone (Nat.zero_le j))
  have huw := (ht.link_lt j).le
  have hw := (ht.reward_lt (j+1)).le
  let l := station π (p.stop j)
  have hl : π.Visits (site l (p.stop j)) :=
    visits_station π (by simpa only [layer_site] using hu)
      (by simpa only [layer_site] using huw.trans hw)
  obtain ⟨α,τ,eα⟩ := hl
  rw [eα] at hπ ⊢
  obtain ⟨hα,hτ⟩ := stays_append.mp hπ
  let r := station τ (p.start (j+1))
  have hv : τ.Visits (site r (p.start (j+1))) :=
    visits_station τ (by simpa only [layer_site] using huw) (by simpa only [layer_site] using hw)
  obtain ⟨γ,β,eβ⟩ := hv
  rw [eβ] at hτ ⊢
  obtain ⟨hγ,hβ⟩ := stays_append.mp hτ
  have h₁ := (hα α.visits_end).1 j hj.le
    (by rw [layer_site]; exact ⟨(ht.reward_lt j).le,le_rfl⟩)
  have h₂ := (hβ β.visits_start).1 (j+1) hj
    (by rw [layer_site]; exact ⟨le_rfl,(ht.reward_lt _).le⟩)
  have hg := (follows_link (π := γ) ht hs hσ hj (layer_site ..) (layer_site ..) h₁ h₂).mp hγ
  have hl' : l ∈ Y.input := left_mem (P := P) (Q := Q) ht hs hj hi hα
  have hr' : r ∈ Y.output := right_mem (P := P) (Q := Q) ht hs hj hk hβ
  apply le_trans _ (le_value d q η hl' hr' hg)
  rw [Path.centeredArrival_append,Path.centeredArrival_append,left hα,right hβ]
  calc
    _ = X.P i + α.centeredArrival ω d q + γ.centeredArrival η d q +
        (β.centeredArrival ω d q + X.Q k) := by ac_rfl
    _ ≤ _ := add_le_add (add_le_add_left (prefix_le (X := X) d q ω hi hα) _)
      (suffix_le (X := X) d q ω hk hβ)

end LPP.Routes.Plan
