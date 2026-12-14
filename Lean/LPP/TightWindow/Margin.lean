module

public import LPP.TightWindow.Corners
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Uniform margins for the cells meeting a compact subset of the domain -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.TightWindow
open Landscape TightGrid Contact Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R θ B η δ ε : ℝ}
    {ω : Site → ℝ} {N : ℕ} {a z : Site} {p q : Domain} {K : Set Domain}

def InBox (R : ℝ) (p : ℝ × ℝ) : Prop := |p.1|+1 ≤ R ∧ |p.2|+1 ≤ R

structure Margin (K : Set Domain) (R : ℝ) : Prop where
  large : 2 ≤ R
  first : ∀ p ∈ K, InBox R p.val.1
  last : ∀ p ∈ K, InBox R p.val.2
  gap : ∀ p ∈ K, 2/R ≤ p.val.2.1-p.val.1.1

theorem margin (hK : IsCompact K) : ∃ R : ℝ, Margin K R := by
  let f (p : Domain) :=
    max (max (|p.val.1.1|+1) (|p.val.1.2|+1))
      (max (max (|p.val.2.1|+1) (|p.val.2.2|+1)) (2/(p.val.2.1-p.val.1.1)))
  have hf : Continuous f := by
    have hg (p : Domain) : p.val.2.1-p.val.1.1 ≠ 0 := (sub_pos.mpr p.property).ne'
    unfold f
    fun_prop (disch := exact hg _)
  obtain ⟨r,hr⟩ := hK.bddAbove_image hf.continuousOn
  have h (p : Domain) (hp : p ∈ K) : f p ≤ max 2 r :=
    (hr (mem_image_of_mem _ hp)).trans (le_max_right ..)
  refine ⟨max 2 r,le_max_left ..,fun p hp => ?_,fun p hp => ?_,fun p hp => ?_⟩
  · exact max_le_iff.mp (max_le_iff.mp (h p hp)).1
  · exact max_le_iff.mp (max_le_iff.mp (max_le_iff.mp (h p hp)).2).1
  have ht := (max_le_iff.mp (max_le_iff.mp (h p hp)).2).2
  rw [div_le_iff₀ (sub_pos.mpr p.property),mul_comm] at ht
  exact (div_le_iff₀ (by positivity)).mpr ht

structure Fine (N : ℕ) (v β R : ℝ) : Prop where
  steps : 0 < N
  positive : 0 < β
  error : (1+|v|)/space N β ≤ 1
  long : 2 ≤ (N:ℝ)/R

theorem Fine.inside (h : Fine N v β R) {x : ℝ × ℝ} (hx : InBox R x) (ha : Near N v β x a) :
    Inside N v β R a := by
  have h₁ := mul_le_mul_of_nonneg_left hx.1 (Nat.cast_nonneg (α:=ℝ) N)
  have hn : (1:ℝ) ≤ N := by exact_mod_cast h.steps
  have h₂ := abs_sub_abs_le_abs_sub (layer a:ℝ) (N*x.1)
  rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg N : (0:ℝ) ≤ N)] at h₂
  exact ⟨by linarith only [h₁,h₂,hn,ha.1],by
    linarith only [abs_sub_abs_le_abs_sub (pos N v β a) x.2,
      (ha.error h.steps h.positive).trans h.error,hx.2]⟩

theorem Fine.pair (h : Fine N v β R) (hm : Margin K R) (hp : p ∈ K)
    (ha : Near N v β p.val.1 a) (hz : Near N v β p.val.2 z) :
    Inside N v β R a ∧ Inside N v β R z ∧ (N:ℝ)/R ≤ (layer z:ℝ)-layer a := by
  refine ⟨h.inside (hm.first _ hp) ha,h.inside (hm.last _ hp) hz,?_⟩
  have ht := mul_le_mul_of_nonneg_left (hm.gap _ hp) (Nat.cast_nonneg (α:=ℝ) N)
  rw [← mul_div_assoc,mul_comm (N:ℝ),mul_div_assoc] at ht
  linarith only [ht,h.long,(abs_le.mp ha.1).2,(abs_le.mp hz.1).1]

theorem bounded (h : Fine N v β R) (hm : Margin K R) (hp : p ∈ K)
    (hf : Fixed N v α β d b R θ B ω) :
    |interpolant N v α β d b ω p| ≤ B := by
  rw [← sub_zero (interpolant N v α β d b ω p)]
  refine corners fun a z ha hz => ?_
  obtain ⟨hx,hy,ht⟩ := h.pair hm hp ha hz
  rw [sub_zero]
  exact hf.score hx hy ht

end LPP.TightWindow
