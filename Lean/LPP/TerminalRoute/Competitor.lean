module

public import LPP.TerminalRoute.Problem
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A lower competitor through the left route -/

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

theorem Sized.zero_price (h : Sized p r) (hw : ω ∈ r.S) (hσ : |σ| = 1) :
    r.totalFree σ ω - 20*r.B ≤ r.p.V σ 0 0 r.d r.q ω/r.A := by
  have hn : 0 < (r.p.N:ℝ) := Nat.cast_pos.mpr h.suffix.time.count
  have ht : r.p.Targets σ r.d r.q 0 r.cap ω r.p.N := by
    intro j hj
    have hm : ω ∈ r.matrix j σ := by
      rcases (abs_eq zero_le_one).mp hσ with rfl|rfl
      · exact (hw.2 j hj).2.1
      exact (hw.2 j hj).2.2
    exact ⟨r.cap,1,(one_mul _).le,Targets.restricted hm.1 hm.2⟩
  have hs := h.suffix
  have ho := hs.opens hw.1 σ hσ
  have h₁ := (Routes.Plan.V_close hs.time hs.space hσ ho 0 0 ht).2
  have h₂ : |r.p.V0 σ 0 0 r.d r.q ω/r.A-r.totalFree σ ω| ≤ 2*0 :=
    Routes.Plan.V0_close hs.time hs.space hσ ho r.d r.q ω hs.long
      (fun _ _ => by simp) (fun _ _ => by simp)
  rw [Targets.Frame.cap,mul_zero,add_zero,mul_comm (r.p.N:ℝ) (_/_),div_mul_cancel₀ _ hn.ne'] at h₁
  have h₃ : (r.p.V σ 0 0 r.d r.q ω - r.p.V0 σ 0 0 r.d r.q ω)/r.A ≥ -20*r.B :=
    (le_div_iff₀ hs.long).mpr (by linarith only [(abs_le.mp h₁).1])
  rw [sub_div] at h₃
  linarith only [h₃,(abs_le.mp h₂).1]

namespace Problem

variable (h : Problem p r μ o z z' t₀ P₀ ZY i)
include h

theorem lower (τ : Path a' b') (ha : layer a' = r.p.start 0) (hb : layer b' = r.p.stop r.p.N)
    (hw : b' ∈ r.p.reward (sign e) r.p.N) :
    p.height μ o z' t₀ P₀ (site a'.1 p.s₁) + τ.centeredArrival z'.2 r.d r.q / r.A +
      price p z P₀ ZY i b'.1 / p.f.A ≤ newHeight p μ o z' t₀ ZY i := by
  have hx := ha.trans h.size.begin
  have hy : layer b' = top p := hb.trans h.size.finish
  have hs := h.times
  have hg := h.size.early
  have hf := hg.times
  have hc := clean hg.good h.ready.tested.candidate
    (Or.inr (by omega : p.f.r ≤ p.s₁) : top p ≤ p.f.l ∨ p.f.r ≤ p.s₁)
  have h₁ := Walk.station_valid τ
  have he := Walk.energy_station μ z'.2 p.f.d p.f.b p.f.A τ
  rw [hx,hy] at h₁ he
  have h₂ := energy_le μ z' p.f.d p.f.b hg.cost hs.1.le hs.2.1.le (hc.valid.mpr h₁)
  rw [hc.energy,he,vertex,vertex,station_first τ hx.ge,station_last τ hy.le] at h₂
  have hl := h.feasible (h.size.output hb hw)
  obtain ⟨π,hπ,hv⟩ := attains_price hg h.ready.tested.candidate h.past.le hl z μ P₀ ZY
  have hstart : t₀ ≤ layer (site b'.1 (top p)) := by rw [layer_site]; omega
  have h₃ := hπ.energy_le μ z' p.f.d p.f.b hg.cost hstart
  rw [layer_site,layer_site,h.old_score] at h₃
  rw [h.size.slope,h.size.price,h.size.scale,← hv]
  unfold R newHeight CommonPrefix.Plan.height P
  simp only [sub_div] at h₂ h₃ ⊢
  linarith only [h₂,h₃]

theorem competitor : threshold p r μ o z'.2 ≤ newHeight p μ o z' t₀ ZY i := by
  have hs := h.size.suffix
  have he := sign_abs false
  obtain ⟨x,y,τ,ha,hb,hτ,hv⟩ := Routes.Plan.V_attained hs.time hs.space.width
    (RouteScale.whole_of_mem hs h.event he) 0 0 r.d r.q z'.2
  have h₁ := (hτ τ.visits_start).1 0 (Nat.zero_le _) ⟨ha.ge,ha.le.trans (hs.time.reward_lt _).le⟩
  have h₂ := (hτ τ.visits_end).1 r.p.N le_rfl ⟨(hs.time.reward_lt _).le.trans hb.ge,hb.le⟩
  have h₃ := (abs_le.mp (h.upper_price (h.size.output hb h₂))).1
  have h₄ := (abs_le.mp (h.ready.close (h.size.input ha h₁))).1
  have h₅ := h.size.zero_price h.event he
  rw [hv,Pi.zero_apply,Pi.zero_apply,zero_add,add_zero] at h₅
  change r.totalFree (-1) _ - _ ≤ _ at h₅
  unfold threshold
  linarith only [h.lower τ ha hb h₂,h₃,h₄,h₅,h.size.cost,hs.budget,
    h.size.early.room.2,h.size.early.constant]

end Problem
end LPP.TerminalRoute
