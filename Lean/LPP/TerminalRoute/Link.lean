module

public import LPP.TerminalRoute.Force
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The cost of switching routes or leaving a connection -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

theorem stays_iff (τ : Path (vertex π s) (vertex π t)) (he : EqOn (station τ) π (Icc s t))
    {S : Set Site} : Stays S τ ↔ ∀ i ∈ Icc s t, vertex π i ∈ S := by
  constructor
  · exact fun h i hi => h (Walk.visit τ he hi)
  intro h w hw
  have hh := (visits_site_iff τ).mp (show τ.Visits (site w.1 (layer w)) by rwa [site_layer])
  have h₁ : layer w ∈ Icc s t := ⟨by simpa using hh.1,by simpa using hh.2.1⟩
  have h₂ := h _ h₁
  rwa [vertex,← he h₁,station_eq_of_visits hw,site_layer] at h₂

def rewardScore (p : CommonPrefix.Plan) (r : Targets.Frame) (μ : Measure ℝ)
    (ω : ArrayEnv) (π : Trace) (j : ℕ) :=
  p.f.score μ none ω (r.p.start j) (r.p.stop j) π

def linkScore (p : CommonPrefix.Plan) (r : Targets.Frame) (μ : Measure ℝ)
    (ω : ArrayEnv) (π : Trace) (j : ℕ) :=
  p.f.score μ none ω (r.p.stop j) (r.p.start (j+1)) π

theorem reward_le (h : Sized p r) (hw : ω ∈ r.S) (hp : Portion p π u v)
    (hj : j ≤ r.p.N) (hσ : |σ| = 1) (he : Pays r π u v j σ) :
    rewardScore p r μ ω π j ≤ free r ω j (-1)+1/((r.p.N:ℝ)+1) := by
  obtain ⟨τ,hτ,heq⟩ := (hp.valid.sub he.1 he.2.1).ordinary (h.suffix.time.reward_lt _).le
    μ ω r.d r.q r.A
  rw [rewardScore,h.score,heq]
  exact (le_freeMax r.d r.q ω h.suffix.long h.suffix.space.width
    (Walk.layer_vertex π _) (Walk.layer_vertex π _) ((stays_iff τ hτ).mpr he.2.2)).trans
    (free_le hw hj hσ)

variable {δ : ℝ}

def Linked (r : Targets.Frame) (π : Trace) (j : ℕ) (σ δ : ℝ) : Prop :=
  σ = δ ∧ ∀ t ∈ Icc (r.p.stop j) (r.p.start (j+1)), vertex π t ∈ r.p.link σ j

theorem link_le (h : Sized p r) (hw : ω ∈ r.S) (hp : Portion p π u v)
    (hj : j < r.p.N) (hσ : |σ| = 1) (hδ : |δ| = 1)
    (he : Pays r π u v j σ) (he' : Pays r π u v (j+1) δ) :
    (Linked r π j σ δ ∧ linkScore p r μ ω π j ≤ 20*r.B/r.p.N) ∨
      linkScore p r μ ω π j < -200*r.B := by
  have ht := h.suffix.time
  have hd := h.suffix.space
  have hs := he.1.trans (ht.reward_lt _).le
  have hu := (ht.reward_lt _).le.trans he'.2.1
  obtain ⟨τ,hτ,heq⟩ := (hp.valid.sub hs hu).ordinary (ht.link_lt j).le μ ω r.d r.q r.A
  have hi := hd.reward_input (he.2.2 _ ⟨(ht.reward_lt _).le,le_rfl⟩) (Walk.layer_vertex π _)
  have hk := hd.reward_output (he'.2.2 _ ⟨le_rfl,(ht.reward_lt _).le⟩) (Walk.layer_vertex π _)
  have hlink := (RouteScale.connection_ii h.suffix hw hj hσ).2 _ hi
  rw [linkScore,h.score,heq]
  by_cases hsame : σ = δ
  · subst δ
    by_cases hstay : Stays (r.p.link σ j) τ
    · refine Or.inl ⟨⟨rfl,(stays_iff τ hτ).mp hstay⟩,?_⟩
      obtain ⟨w,_,_,hv⟩ := hlink.1 _ hk
      rw [div_le_iff₀ h.suffix.long,div_mul_eq_mul_div]
      exact (centeredArrival_le_K ω r.d r.q τ).trans (le_trans (le_abs_self _) hv)
    exact Or.inr (hlink.2 _ τ (Or.inr ⟨hk,hstay⟩))
  have hd' : δ = -σ := by
    rcases (abs_eq zero_le_one).mp hσ with hσ|hσ <;>
      rcases (abs_eq zero_le_one).mp hδ with hδ|hδ <;>
      first | exact (hsame (hσ.trans hδ.symm)).elim | linarith
  rw [hd'] at hk
  exact Or.inr (hlink.2 _ τ (Or.inl hk))

theorem split_energy (h : Sized p r) (μ : Measure ℝ) (ω : ArrayEnv) (π : Trace)
    (j : ℕ) :
    p.f.score μ none ω (r.p.start 0) (r.p.stop j) π =
      (∑ i ∈ Finset.range (j+1), rewardScore p r μ ω π i) +
      (∑ i ∈ Finset.range j, linkScore p r μ ω π i) := by
  induction j with
  | zero => simp [rewardScore]
  | succ j ih =>
    have ht := h.suffix.time
    have h₁ := (ht.start_mono.monotone (Nat.zero_le j)).trans (ht.reward_lt j).le
    have h₂ := ht.link_lt j
    have h₃ := ht.reward_lt (j+1)
    rw [Finset.sum_range_succ,Finset.sum_range_succ (f := linkScore p r μ ω π)]
    unfold InnerBox.Frame.score at ih ⊢
    rw [Walk.energy_add μ none ω p.f.d p.f.b p.f.A π (h₁.trans h₂.le) h₃.le,
      Walk.energy_add μ none ω p.f.d p.f.b p.f.A π h₁ h₂.le,ih]
    unfold rewardScore linkScore InnerBox.Frame.score
    ring

end LPP.TerminalRoute
