module

public import LPP.TerminalRoute.Gap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Eliminating both the old terminal heights and the pin from the threshold -/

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

variable {ZF ZG z₀ ℓ : ℝ}

def tops (p : CommonPrefix.Plan) (z : Data) (k : ℕ) (i : ℤ) :=
  TerminalRoute.price p z 0 0 (if 0 ≤ p.f.X (site i (top p)) then (k:ℤ) else 0) i

def lifts (p : CommonPrefix.Plan) (z : Data) (k : ℕ) (P₀ ZF ZG : ℝ) (i : ℤ) :=
  if 0 ≤ p.f.X (site i (top p)) then TerminalRoute.price p z P₀ ZG k i else TerminalRoute.price p z P₀ ZF 0 i

def q (p : CommonPrefix.Plan) (r : Targets.Frame) (z : Data) (k : ℕ)
    (z₀ : ℝ) (L : Bool → ℤ → ℝ) (ω : ArrayEnv) :=
  (z₀+p.f.d*k)/p.f.A - r.difference (offsets p L) (tops p z k) ω

theorem Sized.right_iff (h : Sized p r) (hb : layer b' = r.p.stop r.p.N)
    (hm : b' ∈ r.p.reward (sign e) r.p.N) :
    (0 ≤ p.f.X (site b'.1 (top p))) ↔ e = true := by
  rw [top,← hb.trans h.finish,site_layer,← h.is_right le_rfl hm,decide_eq_true_eq]

theorem Sized.prices (h : Sized p r) (hb : layer b' = r.p.stop r.p.N)
    (hm : b' ∈ r.p.reward (sign e) r.p.N) (z : Data) (k : ℕ) (P₀ ZF ZG : ℝ) :
    lifts p z k P₀ ZF ZG b'.1 = TerminalRoute.price p z P₀ (if e then ZG else ZF) (if e then k else 0) b'.1 ∧
    tops p z k b'.1 = TerminalRoute.price p z 0 0 (if e then k else 0) b'.1 := by
  cases e <;> simp [lifts,tops,h.right_iff hb hm]

theorem difference_eq (r : Targets.Frame) (P Q : ℤ → ℝ) (ω : ArrayEnv) :
    r.difference P Q ω = val r ω P Q false - val r ω P Q true := by
  rw [Targets.Frame.difference,sub_div]
  rfl

theorem Sized.q_eq (h : Sized p r) (hw : ω ∈ r.S) (z : Data) (k : ℕ)
    (z₀ P₀ ZF ZG : ℝ) (L : Bool → ℤ → ℝ) :
    q p r z k z₀ L ω = binStart p k ZF ZG z₀ -
      r.difference (offsets p L) (lifts p z k P₀ ZF ZG) ω := by
  have he (e : Bool) := h.val_shift hw (offsets p L) (lifts p z k P₀ ZF ZG)
    (tops p z k) e (P₀ - (if e then ZG else ZF)) fun y hy hm => by
      obtain ⟨h₁,h₂⟩ := h.prices hy hm z k P₀ ZF ZG
      rw [h₁,h₂,TerminalRoute.price,TerminalRoute.price]
      ring
  rw [q,binStart,difference_eq,difference_eq,he false,he true]
  simp only [Bool.false_eq_true,↓reduceIte]
  ring

theorem Sized.lift_eq (h : Sized p r) (hw : ω ∈ r.S) (z : Data) (k : ℕ)
    (P₀ ZF ZG : ℝ) (L : Bool → ℤ → ℝ) :
    r.difference (offsets p L) (lifts p z k P₀ ZF ZG) ω =
      V p r z ω P₀ ZF 0 L false - V p r z ω P₀ ZG k L true := by
  have he (e : Bool) := h.val_shift hw (offsets p L) (lifts p z k P₀ ZF ZG)
    (TerminalRoute.price p z P₀ (if e then ZG else ZF) (if e then k else 0)) e 0 fun y hy hm => by
      rw [(h.prices hy hm z k P₀ ZF ZG).1,sub_self]
  rw [difference_eq,he false,he true,zero_div,add_zero,add_zero]
  rfl

theorem Two.bounded (h : Two p r μ o z z' t₀ P₀ ZF ZG k z₀ ℓ) (hl : Lists p μ o z' t₀ P₀ L) :
    r.Bounded (offsets p L) (lifts p z k P₀ ZF ZG) := by
  have hs := h.left.size
  intro σ hσ
  obtain ⟨e,rfl⟩ := exists_sign hσ
  constructor
  · intro i hi
    have ha := hs.input (layer_site ..) hi
    have hh := hs.is_right (Nat.zero_le _) hi
    rw [hs.begin] at hh
    rw [offsets,hh,hl e i ha,abs_mul,abs_of_pos hs.early.cost,hs.scale,mul_comm]
    apply mul_le_mul_of_nonneg_right _ hs.early.cost.le
    exact (h.left.ready.abs_rel ha).trans (by linarith only [hs.cost,hs.early.B_pos])
  intro i hi
  have ha := hs.output (layer_site ..) hi
  have he := (hs.prices (layer_site ..) hi z k P₀ ZF ZG).1
  change lifts _ _ _ _ _ _ i = price _ _ _ _ _ i at he
  rw [he,hs.scale,← div_le_iff₀ hs.early.cost,← abs_of_pos hs.early.cost,← abs_div]
  have h₁ : p.B₀ ≤ r.B := by
    linarith only [hs.cost,hs.early.room.2,hs.early.constant,hs.early.B_pos]
  cases e
  · exact (h.left.upper_price ha).trans h₁
  exact (h.right.upper_price ha).trans h₁

end LPP.TerminalRoute
