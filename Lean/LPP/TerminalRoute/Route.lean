module

public import LPP.TerminalRoute.Competitor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Restriction of each optimal continuation to one route -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

open ReportMarks (Data)

variable {t₀ i l : ℤ} {P₀ ZY : ℝ} {z z' : Data} {e : Bool} {a' b' : Site}

theorem Sized.ends (h : Sized p r) (ha : All r π p.s₁ (top p)) :
    (∃ e : Bool, p.cut p.s₁ (p.side e) (π p.s₁)) ∧
    Window p.f.g p.f.c (vertex π (top p)) := by
  constructor
  · obtain ⟨σ,hσ,_,_,hh⟩ := ha 0 (Nat.zero_le _)
    obtain ⟨e,rfl⟩ := exists_sign hσ
    have hx := hh _ ⟨le_rfl,(h.suffix.time.reward_lt _).le⟩
    have h₁ := h.input (Walk.layer_vertex π _) hx
    rw [Walk.fst_vertex,h.begin] at h₁
    exact ⟨e,h₁⟩
  obtain ⟨σ,hσ,_,_,hh⟩ := ha r.p.N le_rfl
  obtain ⟨e,rfl⟩ := exists_sign hσ
  have hx := hh _ ⟨(h.suffix.time.reward_lt _).le,le_rfl⟩
  have h₂ := h.output (Walk.layer_vertex π _) hx
  rw [Walk.fst_vertex,h.finish] at h₂
  exact h₂

set_option maxHeartbeats 500000 in
theorem Uses.start (hu : Uses p r π (sign e)) (h : Sized p r) :
    p.cut p.s₁ (p.side e) (π p.s₁) := by
  have ht : p.s₁ ≤ top p := h.early.times.2.2.2.2.2.2.2.le
  have hm := (hu p.s₁ ⟨le_rfl,ht⟩).1 0 (Nat.zero_le _)
  have hx : layer (vertex π p.s₁) = r.p.start 0 := (Walk.layer_vertex ..).trans h.begin.symm
  exact h.input (a' := vertex π p.s₁) (e := e) hx (hm ⟨hx.ge,hx.le.trans (h.suffix.time.reward_lt _).le⟩)

namespace Problem

variable (h : Problem p r μ o z z' t₀ P₀ ZY i)
include h

theorem all_rewards (hπ : Tight μ o z' t₀ t₀ 0 π) (he : π 0 = i) :
    All r π p.s₁ (top p) := by
  have hs := h.size.early
  have hm := h.ready.tested.candidate.begins hs.good.grid h.ready.input.before.le
  have ht : t₀ ≤ 0 := by have := h.times; omega
  have hb := h.bounds
  rw [show site i 0 = vertex π 0 by rw [vertex,he]] at hb
  have hc := hb.compare hs.good.grid hs.good.velocity h.ready.input.before ht hs.cost
    hm h.replace hπ.1
  exact all_of_comparison h.size h.event h.ready.tested h.past hπ.1 hc
    (by rw [hπ.value_eq hm ht,vertex,he]; exact h.competitor)

theorem route (hπ : Tight μ o z' t₀ t₀ 0 π) (he : π 0 = i) :
    ∃ e : Bool, Uses p r π (sign e) := by
  have ha := h.all_rewards hπ he
  obtain ⟨⟨e,h₁⟩,h₂⟩ := h.size.ends ha
  have hh := (abs_le.mp (h.ready.close h₁)).2
  have hp := (abs_le.mp (h.upper_price h₂)).2
  have hl := h.competitor.trans (h.upper hπ he)
  rw [vertex] at hl
  unfold threshold top at hl
  unfold top at hp
  obtain ⟨σ,hσ,hu⟩ := force_route (μ := μ) h.size h.event (h.portion hπ.1) ha
    (by linarith only [hl,hh,hp])
  obtain ⟨e',rfl⟩ := exists_sign hσ
  exact ⟨e',hu⟩

end Problem
end LPP.TerminalRoute
