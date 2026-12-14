module

public import LPP.TwoSided.Grouped
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Uniform coarse grids of a truncated Gaussian walk -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

theorem agree_steps {f g : ℤ → ℝ} (h0 : f 0 = g 0)
    (h : ∀ j : Edge n, f (j.val+1) - f j.val = g (j.val+1) - g j.val)
    (i : Index n) : f i.val = g i.val := by
  have aux (k : ℕ) (hk : k ≤ n) : f k = g k ∧ f (-(k:ℤ)) = g (-(k:ℤ)) := by
    induction k with
    | zero => simpa using h0
    | succ k ih =>
      obtain ⟨h₁,h₂⟩ := ih (by omega)
      constructor
      · have he := h ⟨k,Finset.mem_Ico.mpr (by omega)⟩
        simpa only [Nat.cast_succ,h₁,sub_left_inj] using he
      · have he := h ⟨-((k+1:ℕ):ℤ),Finset.mem_Ico.mpr (by omega)⟩
        simpa only [show -((k+1:ℕ):ℤ)+1 = -(k:ℤ) by omega,h₂,sub_right_inj] using he
  have hi := Finset.mem_Icc.mp i.property
  by_cases hp : 0 ≤ i.val
  · simpa only [Int.toNat_of_nonneg hp] using (aux i.val.toNat (by omega)).1
  · simpa only [Int.toNat_of_nonneg (show 0 ≤ -i.val by omega),neg_neg] using
      (aux (-i.val).toNat (by omega)).2

def blocks (N n m : ℕ) (j : Edge n) : Finset (Edge N) :=
  edges N (j.val*m) ((j.val+1)*m)

theorem blocks_pairwise (N n m : ℕ) :
    Pairwise (fun i j => Disjoint (blocks N n m i) (blocks N n m j)) := by
  intro i j h
  apply Finset.disjoint_left.mpr
  intro k hi hj
  have hi' := mem_edges.mp hi
  have hj' := mem_edges.mp hj
  rcases lt_or_gt_of_ne (mt Subtype.ext h : i.val ≠ j.val) with hlt|hlt
  · exact not_lt_of_ge hj'.1 (hi'.2.trans_le
      (mul_le_mul_of_nonneg_right (by omega) (Int.natCast_nonneg _)))
  · exact not_lt_of_ge hi'.1 (hj'.2.trans_le
      (mul_le_mul_of_nonneg_right (by omega) (Int.natCast_nonneg _)))

theorem blocks_card {m : ℕ} (h : n*m ≤ N) (j : Edge n) :
    (blocks N n m j).card = m := by
  obtain ⟨h₁,h₂⟩ := Finset.mem_Ico.mp j.property
  have he : (n:ℤ)*m ≤ N := by exact_mod_cast h
  have h₃ := mul_le_mul_of_nonneg_right h₁ (Int.natCast_nonneg m)
  have h₄ := mul_le_mul_of_nonneg_right (show j.val+1 ≤ (n:ℤ) by omega) (Int.natCast_nonneg m)
  rw [neg_mul] at h₃
  rw [blocks,card_edges (by omega) (h₄.trans he),add_mul,one_mul]
  omega

theorem blocks_W (N n m : ℕ) (x : Edge N → ℝ) (i : Index n) :
    W N (i.val*m) x = W n i.val (grouped (blocks N n m) x) := by
  refine agree_steps (f:=fun i => W N (i*m) x)
    (g:=fun i => W n i (grouped (blocks N n m) x)) (by simp) ?_ i
  intro j
  rw [W_step,W_sub _ (mul_le_mul_of_nonneg_right (by omega) (Int.natCast_nonneg m))]
  rfl

theorem blocks_map {m : ℕ} (h : n*m ≤ N) (L : ℝ) :
    (normal (Edge N)).map (fun x (i : Index n) => W N (i.val*m) x / Real.sqrt L) =
    (normal (Edge n)).map (fun x (i : Index n) => Real.sqrt (m/L) * W n i.val x) := by
  have hi : (fun x (i : Index n) => W N (i.val*m) x / Real.sqrt L) =
      walk L n ∘ grouped (blocks N n m) := by
    funext x i
    rw [Function.comp_apply,walk,blocks_W N n m]
  rw [hi,← Measure.map_map (measurable_walk ..) (measurable_grouped _),
    grouped_map _ (blocks_pairwise ..) (blocks_card h),Measure.map_map (measurable_walk ..)
      (by fun_prop)]
  congr 1
  funext x i
  rw [Function.comp_apply,walk,W,W,Real.sqrt_div (by positivity),Finset.mul_sum,
    Finset.sum_div]
  exact Finset.sum_congr rfl fun _ _ => by ring

end LPP.TwoSided
