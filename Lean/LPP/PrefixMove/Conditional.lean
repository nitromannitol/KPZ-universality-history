module

public import LPP.PrefixMove.Exterior
public import LPP.PrefixMove.Center
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exterior reward checks at a translated cell -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

open PrefixTests RewardTubes Priced
variable [IsProbabilityMeasure μ] {E F : Set ArrayEnv} {S T : Set Site}
    {ρ m y y' : ℝ} {G₀ G₁ G₂ : Set ArrayEnv}

theorem reads_move (h : Reads S E) (hs : ∀ a ∈ S, a+w ∈ T) :
    Reads T (translate w ⁻¹' E) := by
  refine ⟨h.1.preimage ?_,?_⟩
  · exact Measurable.of_eval fun a => measurable_pi_apply (a+w)
  intro ω η he
  exact h.2 _ _ fun a ha => he (a+w) (hs a ha)

theorem layers_move (h : a ∈ layers s t) (w : Site) :
    a+w ∈ layers (s+layer w) (t+layer w) := by
  simp only [layers,mem_ofPred,Grid.layer_shift,mem_Ioc,add_lt_add_iff_right,
    add_le_add_iff_right]
  exact h

theorem segment_move (h : Segment μ s t m E) (w : Site) :
    Segment μ (s+layer w) (t+layer w) m (translate w ⁻¹' E) := by
  refine ⟨reads_move h.reads (fun _ h' => layers_move h' w),?_,h.nonneg⟩
  rw [(iid_translate μ w).measureReal_preimage h.reads.1.nullMeasurableSet]
  exact h.lower

theorem both_eq (hb : ∀ a, a+w ∈ T ↔ a ∈ S) (he : ∀ ξ, ξ ∈ F ↔ translate w ξ ∈ E)
    (ω η : ArrayEnv) :
    Reward.both T F ω η = translate w ⁻¹' Reward.both S E (translate w ω) (translate w η) := by
  ext ξ
  simp only [Reward.both,mem_ofPred,mem_preimage,he,splice_eq hb]

theorem reward_move (hp : p.Sized) (hpr : p.f.g.Principal)
    (h : RewardTest μ p s t y y' ρ m E) (c : Cell) :
    RewardTest μ (p.move c) (s+layer (p.offset c)) (t+layer (p.offset c))
      (adj p.f.g.v (p.offset c) y) (adj p.f.g.v (p.offset c) y')
      ρ m (translate (p.offset c) ⁻¹' E) := by
  refine ⟨reads_move h.reads ?_,?_,?_⟩
  · exact fun a ha => ⟨layers_move ha.1 _,mt (box hp hpr c a).mp ha.2⟩
  · rw [← preimage_compl,(iid_translate μ (p.offset c)).measureReal_preimage
      h.reads.1.compl.nullMeasurableSet]
    exact h.rare
  intro ω hω η hη
  have h₁ := segment_move (h.pair _ hω _ hη) (p.offset c)
  let S := {ξ | p.Rewarded ξ s t y y'}
  let T := {ξ | (p.move c).Rewarded ξ (s+layer (p.offset c)) (t+layer (p.offset c))
      (adj p.f.g.v (p.offset c) y) (adj p.f.g.v (p.offset c) y')}
  have hx : ∀ ξ, ξ ∈ T ↔ translate (p.offset c) ξ ∈ S := rewarded hp c s t y y'
  rw [← both_eq (box hp hpr c) hx ω η] at h₁
  exact h₁

theorem reward_tests (hp : p.Sized) (hpr : p.f.g.Principal)
    (h : RewardTests μ p ρ m G₀ G₁ G₂) (c : Cell) :
    RewardTests μ (p.move c) ρ m (translate (p.offset c) ⁻¹' G₀)
      (translate (p.offset c) ⁻¹' G₁) (translate (p.offset c) ⁻¹' G₂) := by
  constructor
  · rw [Plan.y₀,t₁,(p.aligned c).t₂,center]
    exact reward_move hp hpr h.first c
  · rw [Plan.y₁,(p.aligned c).s₀,l,center]
    exact reward_move hp hpr h.second c
  rw [Plan.y₂,Plan.y₂,r,(p.aligned c).t₃,center,center]
  exact reward_move hp hpr h.last c

end LPP.PrefixMove
