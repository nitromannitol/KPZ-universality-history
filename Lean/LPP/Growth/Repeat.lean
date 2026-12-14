module

public import LPP.Growth.PairTail
public import LPP.Growth.Weighted
public import LPP.Growth.Contradiction

/-! # Passing from a single slab to any fixed number of slabs, p. 66 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Growth
open Contradiction

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {m : ℕ → ℤ} {w : ℕ → ℕ}
  {j : ℕ → ℤ} {p q ξ : ℕ → ℝ} {δ β C : ℝ}

/-- For each possible first intermediate block, the probability of a high
score tends to zero. The weighted second moment controls their sum. -/
theorem repeat_tail (hm : ∀ n, 0 < m n) (hw : ∀ n, 0 < w n)
    (hξ : ∀ n, 0 ≤ ξ n) (hδ : 0 < δ)
    (hb : ∀ n, weightedMass μ (hm n) (w n) (j n) (p n) (q n) (2*ξ n) δ ≤ ENNReal.ofReal C)
    (ht : ∀ i, Tendsto (fun n => iid μ {ω | mass (-β) <
      block (hm n) (w n) (j n) (p n) (q n) (ξ n) i ω}) atTop (𝓝 0))
    (r : ℕ) (hr : 0 < r) : ∀ l : ℤ, Tendsto (fun n => iid μ {ω | mass (-β*r) <
      block (mul_pos (Int.natCast_pos.mpr hr) (hm n)) (w n) (r*j n)
        (p n) (q n) (ξ n) l ω}) atTop (𝓝 0) := by
  induction r, hr using Nat.le_induction with
  | base => simpa using ht
  | succ r hr ih =>
    intro l
    let hrm n := mul_pos (Int.natCast_pos.mpr hr) (hm n)
    let u := -β + -β*r
    let f (n : ℕ) (i : ℤ) := pairTail μ (hm n) (hrm n) (w n) (j n) (r*j n)
      (p n) (q n) (ξ n) u l i
    have hbound (n : ℕ) (i : ℤ) :
        mass (2*u + δ*|(i:ℝ)|) * f n i ≤ ENNReal.ofReal C * (ENNReal.ofReal C)^r := by
      have hξ' : 0 ≤ 2*ξ n := mul_nonneg (by norm_num) (hξ n)
      exact (pairTail_weighted μ (hm n) (hrm n) (w n) (j n) (r*j n) (p n) (q n)
        (ξ n) u hδ.le l i).trans (mul_le_mul' (hb n)
          ((weightedMass_mul_le μ (hm n) (hw n) (j n) (p n) (q n) hξ' hδ.le hr).trans
            (pow_le_pow_left' (hb n) r)))
    have hs (i : ℤ) : Tendsto (fun n => f n i) atTop (𝓝 0) := by
      have h := (ht i).add (ih (l-i))
      rw [add_zero] at h
      exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
        (fun _ => zero_le) fun n => pairTail_le μ (hm n) (hrm n) (w n) (j n)
          (r*j n) (p n) (q n) (ξ n) (-β) (-β*r) l i
    have hlim := sum_over_blocks hδ (ENNReal.mul_ne_top ENNReal.ofReal_ne_top
      (ENNReal.pow_ne_top ENNReal.ofReal_ne_top)) hbound hs
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim
      (fun _ => zero_le) fun n => ?_
    have h := block_tail_add μ (hm n) (hrm n) (hw n) (j n) (r*j n)
      (p n) (q n) (hξ n) u l
    simpa only [f,u,Nat.cast_succ,add_mul,one_mul,mul_add,mul_one,
      add_comm (m n),add_comm (j n),add_comm (-β)] using h

end LPP.Growth
