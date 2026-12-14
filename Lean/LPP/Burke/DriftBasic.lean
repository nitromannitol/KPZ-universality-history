module

public import LPP.Burke.Bound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # A linear representation of the drift perturbation -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid Landscape

theorem noise_nonneg : ∀ᵐ x ∂noise, ∀ i : ℤ, 0 ≤ x i := by
  have h : ∀ᵐ r ∂DV.weights, r ∈ Ioi (0:ℝ) := by
    rw [ae_iff]
    change DV.weights (Ioi 0)ᶜ = 0
    rw [measure_compl measurableSet_Ioi (measure_ne_top DV.weights _),measure_univ]
    simp [DV.weights,survival zero_lt_one]
  rw [ae_all_iff]
  intro i
  filter_upwards [(measurePreserving_eval_infinitePi
    (fun _ : ℤ => DV.weights) i).quasiMeasurePreserving.ae h] with x hx
  exact (show 0 < x i from hx).le

theorem walk_mono {x : Row} (h : ∀ i, 0 ≤ x i) : Monotone (walk x) := by
  intro i j hij
  have hs (a b : Finset ℤ) (hab : a ⊆ b) :
      ∑ i ∈ a, x i ≤ ∑ i ∈ b, x i :=
    Finset.sum_le_sum_of_subset_of_nonneg hab (fun i _ _ => h i)
  apply sub_le_sub
  · exact hs _ _ (by intro k; simp only [Finset.mem_Ioc]; omega)
  · exact hs _ _ (by intro k; simp only [Finset.mem_Ioc]; omega)

theorem blend_mono {f : Row} (hf : Monotone f) :
    Monotone (fun u : ℝ => blend u f) := by
  have hb (x : ℝ) : f ⌊x⌋ ≤ blend x f ∧ blend x f ≤ f (⌊x⌋+1) := by
    have hi := hf (show ⌊x⌋ ≤ ⌊x⌋+1 by omega)
    rw [blend]
    constructor
    · nlinarith [Int.floor_le x]
    · nlinarith [Int.lt_floor_add_one x]
  intro x y hxy
  rcases (Int.floor_mono hxy).eq_or_lt with he|he
  · have hi := hf (show ⌊y⌋ ≤ ⌊y⌋+1 by omega)
    simp only [blend,he]
    nlinarith
  · exact (hb x).2.trans ((hf (by omega : ⌊x⌋+1 ≤ ⌊y⌋)).trans (hb y).1)

theorem unitSteps_sub (hp : p ∈ Ioo (0:ℝ) 1) (z : Seeds) (i : ℤ) :
    unitSteps p z i - unitSteps (1/2) z i =
      d p * ((1-p)*z.1 i + p*z.2 i) := by
  have h₀ := hp.1
  have h₁ := sub_pos.mpr hp.2
  unfold unitSteps d
  field_simp
  ring

theorem input_sub (hp : p ∈ Ioo (0:ℝ) 1) (z : Seeds) :
    (fun i => input p z i - input (1/2) z i) =
      fun i => d p * ((1-p)*walk z.1 i + p*walk z.2 i) := by
  apply eq_of_inc
  · simp [input]
  funext i
  have h₁ (r : ℝ) : input r z i - input r z (i-1) = unitSteps r z i :=
    congrFun (inc_walk _) i
  have h₂ (x : Row) : walk x i - walk x (i-1) = x i :=
    congrFun (inc_walk x) i
  simp only [inc]
  calc
    _ = unitSteps p z i - unitSteps (1/2) z i := by rw [← h₁,← h₁]; ring
    _ = _ := by rw [unitSteps_sub hp,← h₂ z.1,← h₂ z.2]; ring

def rescaledWalk (n : ℕ) (z : Row) (x : ℝ) : ℝ :=
  blend (space n 1 * x) (walk z) / space n 1

theorem rescaledWalk_mono (n : ℕ) {z : Row} (h : ∀ i, 0 ≤ z i) :
    Monotone (rescaledWalk n z) := by
  have ht : 0 ≤ space n 1 := by unfold space; positivity
  intro x y hxy
  exact div_le_div_of_nonneg_right
    (blend_mono (walk_mono h) (mul_le_mul_of_nonneg_left hxy ht)) ht

theorem H_shift {n : ℕ} (hn : 0 < n) (m : ℝ) (z : Seeds) (x : ℝ) :
    H n (pn n m) z x - H n (1/2) z x =
      m * ((1-pn n m) * rescaledWalk n z.1 x + pn n m * rescaledWalk n z.2 x) := by
  let p := pn n m
  let y := space n 1 * x
  have he : blend y (input p z) - blend y (input (1/2) z) =
      d p * ((1-p)*blend y (walk z.1) + p*blend y (walk z.2)) := by
    have hs (i : ℤ) := congrFun (input_sub (pn_mem n m) z) i
    have hi (i : ℤ) : input p z i = d p * ((1-p)*walk z.1 i + p*walk z.2 i)
        + input (1/2) z i := (sub_eq_iff_eq_add).mp (hs i)
    simp only [blend,hi]
    ring
  have hs : space n 1 = ((n:ℝ)^(1/3:ℝ))^2 := by
    simp only [space,one_mul,← Real.rpow_mul_natCast (Nat.cast_nonneg n)]
    norm_num
  change blend y (input p z) / scale n 2 - blend y (input (1/2) z) / scale n 2 =
    m * ((1-p)*(blend y (walk z.1) / space n 1) + p*(blend y (walk z.2) / space n 1))
  rw [← sub_div,he,show d p = _ from d_pn_div n m,scale,hs]
  have ht : 0 < (n:ℝ)^(1/3:ℝ) := by positivity
  field_simp

end LPP.Burke
