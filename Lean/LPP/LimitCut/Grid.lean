module

public import LPP.LimitCut.Point
public import LPP.TightGrid.CutScore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform confinement of maximizing intermediate stations, p. 147 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LimitCut
open Landscape Layer Shape Contact TightGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure Landscape.Field}
  {v α β d b R θ ψ c B s t u x y z : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a i w : Site}

def bound (R B ψ c : ℝ) : ℝ := R + (B*(2*R)^ψ+B+B*(2*R)^ψ)*(2*R)^ψ/c

/-- All sites at the specified middle layer are allowed. Only the maximizing
station has to lie in a fixed compact interval. -/
theorem bounded_cut (hN : 0 < N) (hR : 2 ≤ R) (hψ : 0 < ψ) (hc : 0 < c) (hB : 1 ≤ B)
    (hf : Fixed N v α β d b R θ B ω) (hs : Short N v α β d b R ψ c B ω)
    (ha : Inside N v β R a) (hw : Inside N v β R w)
    (hg : (N:ℝ)/R ≤ (layer w:ℝ)-layer a) {m : ℤ} (hm : layer a < m) (hm' : m < layer w) :
    ∃ i : Site, layer i = m ∧ |pos N v β i| ≤ bound R B ψ c ∧
      value N α d b ω a i + value N α d b ω i w = value N α d b ω a w := by
  obtain ⟨j,hj,haj,hjw,he⟩ := cut_value N α d b ω (hf.le ha hw hg) hm hm'
  have h₁ : layer a < layer j := hj.symm ▸ hm
  have h₂ : layer j < layer w := hj.symm ▸ hm'
  have h₃ : |(layer j:ℝ)| ≤ R*N := abs_le.mpr
    ⟨(abs_le.mp ha.1).1.trans (Int.cast_le.mpr h₁.le),
      (Int.cast_le.mpr h₂.le).trans (abs_le.mp hw.1).2⟩
  have hl := (abs_le.mp (hf.score ha hw hg)).1
  have hB' := zero_le_one.trans hB
  have hR' := zero_le_two.trans hR
  have hu := hs.global hN hc hB' hψ h₃ hw.1 h₂ (Or.inr hw.2) hjw
  have hl' : -(B+B*(2*R)^ψ) ≤ value N α d b ω a j := by linarith only [he,hl,hu]
  have hd : (layer j:ℝ)-layer a ≤ 2*R*N := by
    linarith only [(abs_le.mp ha.1).1,(abs_le.mp h₃).2]
  have ht : 0 < (layer j:ℝ)-layer a := sub_pos.mpr (Int.cast_lt.mpr h₁)
  have hdist := (short_distance ht (Nat.cast_pos.mpr hN) hc (by positivity : 0 ≤ B+B*(2*R)^ψ)
    hB' hψ hd le_rfl ((le_of_eq (show (B*(2*R)^ψ+(B+B*(2*R)^ψ))*(2*R)^ψ =
      c*((B*(2*R)^ψ+B+B*(2*R)^ψ)*(2*R)^ψ/c) by
      rw [mul_div_cancel₀ _ hc.ne']; ring)))
    hl' (hs.endpoint hc ha.1 h₃ h₁ (Or.inl ha.2) haj) (abs_nonneg _)).2
  refine ⟨j,hj,?_,he.symm⟩
  apply le_trans _ (add_le_add ha.2 hdist)
  simpa only [sub_sub_cancel] using abs_sub (pos N v β a) (pos N v β a-pos N v β j)

variable {k : ℕ → ℕ}

theorem inside_eventually (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (v : ℝ) (hs : |s| < R) (hx : |x| < R) :
    ∀ᶠ n in atTop, Inside (k n) v β R (snap (k n) v β s x) := by
  filter_upwards [hk.eventually (eventually_gt_atTop 0),
    (tendsto_time hk v β s x).abs.eventually (gt_mem_nhds hs),
    (tendsto_pos hk hβ v s x).abs.eventually (gt_mem_nhds hx)] with n hn hl hp
  have hn' : 0 < (k n:ℝ) := Nat.cast_pos.mpr hn
  rw [abs_div,abs_of_pos hn',div_lt_iff₀ hn'] at hl
  exact ⟨hl.le,hp.le⟩

theorem gap_eventually (hk : Tendsto k atTop atTop) (v β : ℝ)
    (hg : 1/R < t-s) (x y : ℝ) :
    ∀ᶠ n in atTop, (k n:ℝ)/R ≤
      (layer (snap (k n) v β t y):ℝ)-layer (snap (k n) v β s x) := by
  filter_upwards [hk.eventually (eventually_gt_atTop 0),
    ((tendsto_time hk v β t y).sub (tendsto_time hk v β s x)).eventually
      (lt_mem_nhds hg)] with n hn h
  rw [← sub_div,lt_div_iff₀ (Nat.cast_pos.mpr hn)] at h
  rw [div_mul_eq_mul_div,one_mul] at h
  exact h.le

end LPP.LimitCut
