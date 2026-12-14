module

public import LPP.TerminalRoute.Allowance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A partial lateral traversal cannot collect a suffix reward -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

variable {M : ℝ}

theorem Portion.edges (hp : Portion p π u v) (h : Sized p r) (hj : j ≤ r.p.N) :
    Edges p.f π u v (r.p.start j) (r.p.stop j) := by
  obtain ⟨hl,hu⟩ := h.limits hj
  exact ⟨fun hh => hp.first.resolve_left (hl.trans_lt hh.1).ne',
    fun hh => hp.last.resolve_left (hh.2.trans_le hu).ne⟩

theorem Portion.charge (hp : Portion p π u v) (h : Sized p r) (hj : j ≤ r.p.N)
    (hσ : |σ| = 1) (hs : u ≤ s) (ht : t ≤ v) (hst : s < t)
    (h₁ : r.p.start j ≤ s) (h₂ : t ≤ r.p.stop j)
    (h₃ : s = u ∨ s = r.p.start j) (h₄ : t = v ∨ t = r.p.stop j)
    (τ : Path (vertex π s) (vertex π t)) (heq : EqOn (station τ) π (Icc s t))
    (hy : Stays (r.p.reward σ j) τ)
    (hM : Pays r π u v j σ → free r ω j σ ≤ M) :
    τ.centeredArrival ω r.d r.q / r.A ≤
      1+M - |X p π s-X p π t| + r.ξ*|X p π s| := by
  obtain ⟨ha,hb⟩ := endpoints (hp.edges h hj) hst h₁ h₂ h₃ h₄
  have hl := ha.resolve_right (h.tube hj hσ (hy τ.visits_start)).not_ge
  have hu := hb.resolve_right (h.tube hj hσ (hy τ.visits_end)).not_ge
  subst s t
  have hm := hM ⟨hs,ht,fun i hi => hy (Walk.visit τ heq hi)⟩
  have hle := (le_freeMax r.d r.q ω h.suffix.long h.suffix.space.width
    (Walk.layer_vertex π _) (Walk.layer_vertex π _) hy).trans hm
  have hd : |X p π (r.p.start j)-X p π (r.p.stop j)| ≤ 1 := by
    rw [X,X,← h.coord,← h.coord,x_sub_x _ _ (r.p.rewardOrigin σ j)]
    exact (abs_sub ..).trans ((add_le_add (hy τ.visits_start) (hy τ.visits_end)).trans
      (by linarith only [h.band,h.early.radius.2]))
  linarith only [hd,hle,mul_nonneg h.suffix.pos.le (abs_nonneg (X p π (r.p.start j)))]

theorem Part.reward (h : Sized p r) (hw : ω ∈ r.S) (hp : Portion p π u v)
    (hj : j ≤ r.p.N) (hM : 0 ≤ M)
    (hm : ∀ σ : ℝ, |σ| = 1 → Pays r π u v j σ → free r ω j σ ≤ M) :
    Part p r μ ω π u v (r.p.start j) (r.p.stop j) 1 (1+M) := by
  refine ⟨by positivity,?_⟩
  intro s t hs hst ht h₁ h₂ h₃ h₄
  apply Allow.one h
  have hn := mul_nonneg h.suffix.pos.le (abs_nonneg (X p π s))
  rcases hst.eq_or_lt with rfl|hlt
  · simp only [InnerBox.Frame.score,energy,Walk.arrival,sub_self,Finset.Ioc_self,
      Finset.sum_empty,mul_zero,zero_div,abs_zero,sub_zero]
    linarith only [hn,hM]
  obtain ⟨τ,hτ,heq⟩ := (hp.valid.sub hs ht).ordinary hlt.le μ ω r.d r.q r.A
  rw [h.score,heq]
  have hf := (hw.1 j hj).1
  have ha : r.p.start j ≤ layer (vertex π s) := by simpa
  have hb : layer (vertex π t) ≤ r.p.stop j := by simpa
  have hd : |X p π s-X p π t| ≤ r.R*diam r.p.v r.p.W τ := by
    rw [X,X,← h.coord,← h.coord]
    exact (abs_sub_le_diam _ _ _ τ τ.visits_start τ.visits_end).trans
      (le_mul_of_one_le_left (diam_nonneg ..) h.penalty)
  let Z := ({r.p.rewardOrigin (-1) j,r.p.rewardOrigin 1 j} : Finset ℝ)
  by_cases hc : ∃ w, τ.Visits w ∧ w ∈ Reward.region r.p.v r.p.W r.β Z
  · obtain ⟨w,hw',hz⟩ := hc
    obtain ⟨y,hy,htube⟩ := mem_iUnion₂.mp hz
    have hh : ∃ σ : ℝ, |σ| = 1 ∧ y = r.p.rewardOrigin σ j := by
      simp only [Z,Finset.mem_insert,Finset.mem_singleton] at hy
      rcases hy with hy|hy
      · exact ⟨-1,by norm_num,hy⟩
      exact ⟨1,abs_one,hy⟩
    obtain ⟨σ,hσ,rfl⟩ := hh
    by_cases hstay : Stays (r.p.reward σ j) τ
    · exact hp.charge h hj hσ hs ht hlt h₁ h₂ h₃ h₄ τ hτ hstay (hm σ hσ)
    have he := hf.2 _ hy _ _ τ ha hb ⟨w,hw',htube⟩ hstay
    linarith only [hd,hM,he,hn,h.penalty]
  have hl := hf.1 _ _ τ ha hb (fun w hw' => fun hh => hc ⟨w,hw',hh⟩)
  rw [h.coord] at hl
  change _ ≤ r.ξ - r.R*diam r.p.v r.p.W τ + r.ξ*|X p π s| at hl
  linarith only [hd,hl,hM,h.tiny]

end LPP.TerminalRoute
