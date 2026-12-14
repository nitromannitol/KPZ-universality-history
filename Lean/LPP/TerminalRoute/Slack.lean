module

public import LPP.TerminalRoute.Value
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Comparing the two continuation prices through the exterior rows -/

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

/-- Two old terminal references and one fresh sample, together with
the strict cut information left by the old sample. -/
structure Two (p : CommonPrefix.Plan) (r : Targets.Frame) (μ : Measure ℝ)
    (o : Option Site) (z z' : Data) (t₀ : ℤ) (P₀ ZF ZG : ℝ) (k : ℕ) (z₀ ℓ : ℝ) : Prop where
  left : Problem p r μ o z z' t₀ P₀ ZF 0
  right : Problem p r μ o z z' t₀ P₀ ZG k
  slack : ∃ a b : ℤ,
    |p.f.X (site a (top p))| ≤ r.p.z₂-1 ∧ |p.f.X (site b (top p))| ≤ r.p.z₂-1 ∧
    StrictCut.DataSlack (top p) k a b z₀ ℓ z

def binStart (p : CommonPrefix.Plan) (k : ℕ) (ZF ZG z₀ : ℝ) :=
  (z₀+p.f.d*k-ZF+ZG)/p.f.A

variable {ZF ZG z₀ ℓ : ℝ}

theorem price_sub (p : CommonPrefix.Plan) (z : Data) (k : ℕ) (P₀ ZF ZG : ℝ) (l : ℤ) :
    price p z P₀ ZF 0 l - price p z P₀ ZG k l =
      StrictCut.dataΔ (top p) k l z+p.f.d*k-ZF+ZG := by
  simp only [price,StrictCut.dataΔ,Int.cast_zero,Int.cast_natCast]
  ring

theorem anti {m : ℤ} (ht : t ≤ 0) (z : Data) (hle : l ≤ m)
    (hf : StrictCut.Feasible (-t).toNat k l m) :
    StrictCut.dataΔ t k m z ≤ StrictCut.dataΔ t k l z := by
  rw [StrictCut.dataΔ,StrictCut.dataΔ,rows_eq z ht]
  exact StrictCut.Δ_antitone (σ := embed z) hle hf

theorem Sized.x_mono (h : Sized p r) {m : ℤ} (hle : l ≤ m) :
    p.f.X (site l t) ≤ p.f.X (site m t) := by
  rw [← h.coord,← h.coord,x,x,layer_site,layer_site]
  exact div_le_div_of_nonneg_right (sub_le_sub
    (sub_le_sub (Int.cast_le.mpr hle) le_rfl) le_rfl) h.suffix.space.width.le

theorem Sized.endside (h : Sized p r) (hb : layer b' = r.p.stop r.p.N)
    (hm : b' ∈ r.p.reward (sign e) r.p.N) :
    |p.f.X (site b'.1 (top p))-sign e*r.p.z₂| < 1 := by
  have hl := h.suffix.space.rounded_window hm
  rw [h.coord,Routes.Plan.z_last h.suffix.time.count] at hl
  rw [top,← hb.trans h.finish,site_layer]
  linarith only [hl,h.early.radius.2,h.band]

namespace Two
variable (h : Two p r μ o z z' t₀ P₀ ZF ZG k z₀ ℓ)
include h

theorem left_price (hb : layer b' = r.p.stop r.p.N)
    (hm : b' ∈ r.p.reward (sign false) r.p.N) :
    binStart p k ZF ZG z₀ + ℓ/p.f.A <
      (price p z P₀ ZF 0 b'.1 - price p z P₀ ZG k b'.1) / p.f.A := by
  obtain ⟨a,b,ha,_,hh⟩ := h.slack
  have hs := h.left.size
  have hv := hs.endside hb hm
  simp only [sign,Bool.false_eq_true,↓reduceIte,neg_mul,one_mul] at hv
  have h₁ : b'.1 ≤ a := by
    by_contra! hl
    linarith only [hs.x_mono (t := top p) hl.le,(abs_lt.mp hv).2,(abs_le.mp ha).1]
  have h₂ := order_mem (h.right.feasible (hs.output hb hm))
  have h₃ := hh.feasible.2
  have hf : StrictCut.Feasible (-(top p)).toNat k b'.1 a :=
    ⟨h₂,⟨by have := h₂.1; omega,hh.distinct.le.trans h₃.2⟩⟩
  have hd := hh.left.trans_le (anti h.left.past.le z h₁ hf)
  rw [price_sub,binStart,← add_div]
  exact (div_lt_div_iff_of_pos_right hs.early.cost).mpr (by linarith only [hd])

theorem right_price (hb : layer b' = r.p.stop r.p.N)
    (hm : b' ∈ r.p.reward (sign true) r.p.N) :
    (price p z P₀ ZF 0 b'.1 - price p z P₀ ZG k b'.1) / p.f.A <
      binStart p k ZF ZG z₀ := by
  obtain ⟨a,b,_,hb',hh⟩ := h.slack
  have hs := h.left.size
  have hv := hs.endside hb hm
  simp only [sign,↓reduceIte,one_mul] at hv
  have h₁ : b ≤ b'.1 := by
    by_contra! hl
    linarith only [hs.x_mono (t := top p) hl.le,(abs_lt.mp hv).1,(abs_le.mp hb').2]
  have h₂ := order_mem (h.left.feasible (hs.output hb hm))
  have h₃ := hh.feasible.1
  have hf : StrictCut.Feasible (-(top p)).toNat k b b'.1 :=
    ⟨⟨h₃.1.trans hh.distinct.le,by have := h₂.2; omega⟩,h₂⟩
  have hd := (anti h.left.past.le z h₁ hf).trans_lt hh.right
  rw [price_sub,binStart]
  exact (div_lt_div_iff_of_pos_right hs.early.cost).mpr (by linarith only [hd])

end Two
end LPP.TerminalRoute
