module

public import LPP.Reward.Outcome
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A common sample for two exteriors on a reward interval, pp. 104–105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes RewardTrial RewardScale
variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {s H : ℤ} {d q A F F₀ v y y' c W r β D Y E B ε γ R κ g δ : ℝ} {U : Set Site} {n : ℕ}

def both (U : Set Site) (S : Set ArrayEnv) (ω ω' : ArrayEnv) : Set ArrayEnv :=
  {η | splice U (ω,η) ∈ S ∧ splice U (ω',η) ∈ S}

theorem joint_reward (hH : 0 < H) (hA : 0 < A) (hF : 0 < F) (h₀ : 0 < F₀)
    (hW : 0 < W) (hr : 0 < r) (hb : β ≤ r/4) (hg : 0 < γ) (hR : 0 < R)
    (he : 0 ≤ ε) (hY : 0 ≤ Y) (hk : 0 < κ)
    (hZ : Bounded v c W r D {y,y'}) (hB : Budget (n:ℝ) E B ε D Y r R γ)
    (hn : n = J F₀ A F) (hc : Compatible v W r y y')
    (hU : region v W r {y,y'} ∩ layers s (cutTime s H n) ⊆ U)
    (hg' : g ∈ Ioc (0:ℝ) 1) (hδ : 0 < δ)
    (hx : 2*((n:ℝ)+1)*δ/(g^2) ≤ binShare Y κ)
    (hl : ∀ t z, g ≤ (iid μ).real (coreHit t (t+H) d q F v z W β))
    (hp : ∀ t, (iid μ).real {ω | ¬ SliceBound ω t H v c W d q A E B ε} ≤ δ^2)
    (hq : ∀ V, (iid μ).real (limited s (cutTime s H n) d q A v c W γ R γ V)ᶜ ≤ δ^2) :
    ∃ G : Set ArrayEnv, Reads (layers s (cutTime s H n) \ U) G ∧
      (iid μ).real Gᶜ ≤ ((n:ℝ)+1)*δ ∧
      ∀ ω ∈ G, ∀ ω' ∈ G,
      binShare Y κ * (g^2)^n ≤ (iid μ).real (both U
        (success s (cutTime s H n) d q A v c W y y' r β γ R F₀ Y κ) ω ω') := by
  have hb' : β ≤ r := by linarith only [hr,hb]
  have hK : region v W β {y,y'} ∩ layers s (cutTime s H n) ⊆ U := by
    rintro w ⟨hw,ht⟩
    obtain ⟨z,hz,he'⟩ := mem_iUnion₂.mp hw
    exact hU ⟨mem_iUnion₂.mpr ⟨z,hz,le_trans (show |x v z W w| ≤ β from he') hb'⟩,ht⟩
  obtain ⟨hprob,hsp,G,hread,hfail,ht⟩ := slice_trial hH (pow_pos hg'.1 2)
    (pow_le_one₀ hg'.1.le hg'.2) hδ hK (E:=twice s H d q F v y y' W β n)
    twice_reads (twice_lower hg'.1 hg'.2 hb' hc hl)
    (reads_pieceTest s H d q A v c W E B ε n)
    (reads_limited ..) (pieceTest_fail hp s n) (hq _)
  refine ⟨G,hread,hfail,?_⟩
  intro ω hw ω' hw'
  let C := ⋂ i, twice s H d q F v y y' W β n i
  let P := passed U s H n d q A v c W y y' β γ R E B ε
  let f := fun z => freeMax s (cutTime s H n) d q A v z W r
  have hout (w η : ArrayEnv) (hη : η ∈ C) (hpass : η ∈ P w) :=
    tests_outcome hH hA hF h₀ hW hr hb hg hR he hY hZ hB hn
      ((hsp w η).mpr hη) hpass
  have h₁ (w η : ArrayEnv) : f y (splice U (w,η)) = f y η :=
    freeMax_splice d q A (tube_fresh hU (by simp)) w η
  have h₂ (w η : ArrayEnv) : f y' (splice U (w,η)) = f y' η :=
    freeMax_splice d q A (tube_fresh hU (by simp)) w η
  have hrange (η : ArrayEnv) (hη : η ∈ C ∩ (P ω ∩ P ω')) : f y η ∈ Icc 0 Y := by
    rw [← h₁ ω]
    have ha := (hout ω η hη.1 hη.2.1).2 y (by simp)
    exact ⟨h₀.le.trans ha.1,ha.2⟩
  refine (mul_le_mul_of_nonneg_left hprob (binShare_pos Y κ).le).trans
    ((pair_close d q A hH hW hb' hc hk hx (ht ω hw ω' hw') hrange).trans
      (measureReal_mono ?_))
  rintro η ⟨⟨hη,hu,hu'⟩,hi⟩
  have hi' (w : ArrayEnv) : |f y (splice U (w,η)) - f y' (splice U (w,η))| ≤ κ := by
    rw [h₁,h₂]
    exact hi
  obtain ⟨hs₁,hs₂⟩ := hout ω η hη hu
  obtain ⟨hs₃,hs₄⟩ := hout ω' η hη hu'
  exact ⟨⟨hs₁,hs₂,hi' ω⟩,⟨hs₃,hs₄,hi' ω'⟩⟩

end LPP.Reward
