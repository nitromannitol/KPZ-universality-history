module

public import LPP.TerminalRoute.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Only the visible coordinates in the two lists matter -/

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

variable {M : Bool → ℤ → ℝ} {η : ArrayEnv}

def Agrees (p : CommonPrefix.Plan) (L M : Bool → ℤ → ℝ) : Prop :=
  ∀ e i, p.cut p.s₁ (p.side e) i → L e i = M e i

theorem Agrees.symm (h : Agrees p L M) : Agrees p M L := fun e i hi => (h e i hi).symm

theorem Agrees.val_le (hl : Agrees p L M) (h : Sized p r) (hw : ω ∈ r.S)
    (Q : ℤ → ℝ) (e : Bool) :
    val r ω (offsets p L) Q e ≤ val r ω (offsets p M) Q e := by
  have hs := h.suffix
  obtain ⟨x,y,τ,ha,hb,hτ,hv⟩ := Routes.Plan.V_attained hs.time hs.space.width
    (RouteScale.whole_of_mem hs hw (sign_abs e)) (offsets p L) Q r.d r.q ω
  have hx := (hτ τ.visits_start).1 0 (Nat.zero_le _) ⟨ha.ge,ha.le.trans (hs.time.reward_lt _).le⟩
  have he : decide (0 ≤ p.f.X (site x.1 p.s₁)) = e := by
    rw [← ha.trans h.begin,site_layer]
    exact h.is_right (Nat.zero_le _) hx
  have hh : offsets p L x.1 = offsets p M x.1 := by
    rw [offsets,offsets,he,hl _ _ (h.input ha hx)]
  rw [val,val,hv,hh]
  exact div_le_div_of_nonneg_right
    (Routes.Plan.le_V hs.time hs.space.width (offsets p M) Q r.d r.q ω ha hb hτ) hs.long.le

theorem Agrees.q_eq (hl : Agrees p L M) (h : Sized p r) (hw : ω ∈ r.S)
    (z : Data) (k : ℕ) (z₀ : ℝ) : q p r z k z₀ L ω = q p r z k z₀ M ω := by
  have hh (e : Bool) : val r ω (offsets p L) (tops p z k) e =
      val r ω (offsets p M) (tops p z k) e :=
    le_antisymm (hl.val_le h hw _ e) (hl.symm.val_le h hw _ e)
  rw [q,q,difference_eq,difference_eq,hh,hh]

theorem Agrees.refilled {y y' : Data} (hl : Agrees p L M) (h : Sized p r)
    (h₁ : Refill p z y η) (h₂ : Refill p z y' η)
    (hw : η ∈ RewardTrial.test (fresh p) z.2 r.S)
    (hz : Replacement p.f.g p.f.c z z') (k : ℕ) (z₀ : ℝ) :
    q p r z' k z₀ L y.2 = q p r z k z₀ M y'.2 := by
  rw [hl.q_eq h ((h₁.event h).mpr hw),h₁.old_q h hz]
  exact (h₂.old_q h ⟨rfl,fun _ _ => rfl⟩ k z₀ M).symm

end LPP.TerminalRoute
