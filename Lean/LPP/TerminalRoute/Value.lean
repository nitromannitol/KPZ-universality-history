module

public import LPP.TerminalRoute.Route
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The terminal formula with arbitrary visible lists -/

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

variable {L : Bool → ℤ → ℝ}

def offsets (p : CommonPrefix.Plan) (L : Bool → ℤ → ℝ) (i : ℤ) :=
  p.f.A * L (decide (0 ≤ p.f.X (site i p.s₁))) i

/-- Agreement is needed only on the two visible output windows. -/
def Lists (p : CommonPrefix.Plan) (μ : Measure ℝ) (o : Option Site) (z' : Data)
    (t₀ : ℤ) (P₀ : ℝ) (L : Bool → ℤ → ℝ) :=
  ∀ e i, p.cut p.s₁ (p.side e) i → L e i = p.rel μ o z' t₀ P₀ e i

def V (p : CommonPrefix.Plan) (r : Targets.Frame) (z : Data) (ω : ArrayEnv)
    (P₀ ZY : ℝ) (i : ℤ) (L : Bool → ℤ → ℝ) (e : Bool) :=
  r.p.V (sign e) (offsets p L) (price p z P₀ ZY i) r.d r.q ω / r.A

theorem Sized.is_right (h : Sized p r) (_hj : j ≤ r.p.N)
    (ha : a' ∈ r.p.reward (sign e) j) :
    decide (0 ≤ p.f.X a') = e := by
  have hs := h.suffix.space
  have he := hs.rounded_window ha
  rw [h.coord] at he
  rw [abs_le] at he
  cases e
  · apply decide_eq_false
    simp only [sign,Bool.false_eq_true,↓reduceIte,neg_mul,one_mul] at he
    linarith only [he.2,hs.gap,hs.z_min j,hs.radius,hs.alpha_le]
  apply decide_eq_true
  simp only [sign,↓reduceIte,one_mul] at he
  linarith only [he.1,hs.gap,hs.z_min j,hs.radius,hs.alpha_le]

theorem Sized.input_height (h : Sized p r) (hl : Lists p μ o z' t₀ P₀ L)
    (ha : layer a' = r.p.start 0) (hm : a' ∈ r.p.reward (sign e) 0) :
    p.U μ o z' t₀ P₀ e + offsets p L a'.1/r.A =
      p.height μ o z' t₀ P₀ (site a'.1 p.s₁) := by
  have he : decide (0 ≤ p.f.X (site a'.1 p.s₁)) = e := by
    rw [← ha.trans h.begin,site_layer]
    exact h.is_right (Nat.zero_le _) hm
  rw [offsets,he,hl _ _ (h.input ha hm),CommonPrefix.Plan.rel,h.scale,mul_comm,
    mul_div_cancel_right₀ _ h.early.cost.ne']
  ring

namespace Problem

variable (h : Problem p r μ o z z' t₀ P₀ ZY i)
include h

theorem lower_V (hl : Lists p μ o z' t₀ P₀ L) (e : Bool) :
    p.U μ o z' t₀ P₀ e + V p r z z'.2 P₀ ZY i L e ≤ newHeight p μ o z' t₀ ZY i := by
  have hs := h.size.suffix
  obtain ⟨x,y,τ,ha,hb,hτ,hv⟩ := Routes.Plan.V_attained hs.time hs.space.width
    (RouteScale.whole_of_mem hs h.event (sign_abs e)) (offsets p L) (price p z P₀ ZY i)
      r.d r.q z'.2
  have h₁ := (hτ τ.visits_start).1 0 (Nat.zero_le _) ⟨ha.ge,ha.le.trans (hs.time.reward_lt _).le⟩
  have h₂ := (hτ τ.visits_end).1 r.p.N le_rfl ⟨(hs.time.reward_lt _).le.trans hb.ge,hb.le⟩
  have h₃ := h.lower τ ha hb h₂
  rw [← h.size.input_height hl ha h₁,← h.size.scale] at h₃
  rw [V,hv,add_div,add_div,← add_assoc,← add_assoc]
  exact h₃

theorem upper_V (hl : Lists p μ o z' t₀ P₀ L) (hπ : Tight μ o z' t₀ t₀ 0 π)
    (he : π 0 = i) (hu : Uses p r π (sign e)) :
    newHeight p μ o z' t₀ ZY i ≤ p.U μ o z' t₀ P₀ e + V p r z z'.2 P₀ ZY i L e := by
  have hs := h.size.suffix
  obtain ⟨τ,hτ,hv⟩ := (h.portion hπ.1).valid.ordinary h.times.2.1.le μ z'.2 r.d r.q r.A
  have hf : r.p.Follows (sign e) τ := (stays_iff τ hτ).mpr hu
  have ha : layer (vertex π p.s₁) = r.p.start 0 := (Walk.layer_vertex ..).trans h.size.begin.symm
  have hb : layer (vertex π (top p)) = r.p.stop r.p.N :=
    (Walk.layer_vertex ..).trans h.size.finish.symm
  have hx := (hf τ.visits_start).1 0 (Nat.zero_le _) ⟨ha.ge,ha.le.trans (hs.time.reward_lt _).le⟩
  have h₁ := Routes.Plan.le_V hs.time hs.space.width (offsets p L) (price p z P₀ ZY i)
    r.d r.q z'.2 ha hb hf
  have h₂ := h.size.input_height hl ha hx
  simp only [Walk.fst_vertex] at h₁ h₂
  refine (h.upper hπ he).trans ?_
  rw [vertex,← h₂,h.size.score,hv,← h.size.scale,add_assoc,add_assoc,← add_assoc
    (offsets p L _ / r.A),← add_div,← add_div]
  exact add_le_add le_rfl (div_le_div_of_nonneg_right h₁ hs.long.le)

theorem formula (hl : Lists p μ o z' t₀ P₀ L) :
    newHeight p μ o z' t₀ ZY i =
      max (p.U μ o z' t₀ P₀ false + V p r z z'.2 P₀ ZY i L false)
        (p.U μ o z' t₀ P₀ true + V p r z z'.2 P₀ ZY i L true) := by
  refine le_antisymm ?_ (max_le (h.lower_V hl false) (h.lower_V hl true))
  have ht := h.times
  obtain ⟨π,hπ,he⟩ := exists_tight (μ := μ) (o := o) (z := z') (le_refl t₀)
    (by omega : t₀ ≤ 0) i
  obtain ⟨e,hu⟩ := h.route hπ he
  refine (h.upper_V hl hπ he hu).trans ?_
  cases e
  · exact le_max_left ..
  exact le_max_right ..

end Problem
end LPP.TerminalRoute
