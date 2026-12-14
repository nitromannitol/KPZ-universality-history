module

public import LPP.ProfileCompare.Sites
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Approximation of finite real lists on a growing lattice, p. 150 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.ProfileCompare
open GaussianMax RecoveryBox Profile Stationary
open BrownianGrid (Edge)
open Shape (simplex)

variable {ι κ Ω : Type} [Fintype ι] [Fintype κ] [Nonempty ι] [Nonempty κ]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v d L R u C γ : ℝ} {n : ℕ}

def points (L : ℝ) (x : ι → ℝ) (i : ι) := (⌊L*x i⌋:ℝ)/L

omit [Fintype ι] [Nonempty ι] in
theorem points_limit {l : ℕ → ℝ} (hl : Tendsto l atTop atTop) (x : ι → ℝ) :
    Tendsto (fun n => points (l n) x) atTop (𝓝 x) := by
  refine tendsto_pi_nhds.mpr fun i => ?_
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_
    ((tendsto_const_nhds (x := (1:ℝ))).div_atTop hl)
  filter_upwards [hl.eventually (eventually_gt_atTop 0)] with n hn
  rw [points,Real.norm_eq_abs,div_sub' hn.ne',abs_div,abs_of_pos hn]
  refine div_le_div_of_nonneg_right ?_ hn.le
  rw [abs_le]
  constructor <;> linarith only [Int.floor_le (l n*x i),Int.lt_floor_add_one (l n*x i)]

omit [Nonempty ι] in
theorem approx (x : ι → ℝ) :
    ∃ K : ℝ, 0 < K ∧ ∀ L : ℝ, 1 ≤ L →
      ∃ n : ℕ, 1 ≤ n ∧ n ≤ K*L ∧ ∃ p : ι → Index n, sites L p = points L x := by
  let B := ∑ i, |x i|
  have hB : 0 ≤ B := Finset.sum_nonneg fun _ _ => abs_nonneg _
  refine ⟨B+2,by positivity,?_⟩
  intro L hL
  have hL' := zero_lt_one.trans_le hL
  let n := ⌈B*L⌉₊ + 1
  have hn : (n:ℝ) = ⌈B*L⌉₊ + (1:ℝ) := by simp [n]
  refine ⟨n,Nat.succ_pos _,?_,?_⟩
  · linarith only [hn,hL,Nat.ceil_lt_add_one (mul_nonneg hB hL'.le)]
  have hmem (i : ι) : ⌊L*x i⌋ ∈ Finset.Icc (-(n:ℤ)) n := by
    have hx : |x i| ≤ B :=
      Finset.single_le_sum (f := fun i => |x i|) (fun j _ => abs_nonneg _) (Finset.mem_univ i)
    have h : |L*x i| ≤ (n:ℝ)-1 := by
      rw [abs_mul,abs_of_pos hL']
      exact (mul_le_mul_of_nonneg_left hx hL'.le).trans (by
        linarith only [hn,Nat.le_ceil (B*L)])
    have hl : -(n:ℝ) ≤ ⌊L*x i⌋ := by
      linarith only [(abs_le.mp h).1,Int.lt_floor_add_one (L*x i)]
    have hu : (⌊L*x i⌋:ℝ) ≤ n := by
      linarith only [(abs_le.mp h).2,Int.floor_le (L*x i)]
    rw [Finset.mem_Icc]
    exact_mod_cast And.intro hl hu
  exact ⟨fun i => ⟨_,hmem i⟩,rfl⟩

theorem bound {K : ℝ} (hK : 0 < K) (hL : 0 < L) (hC : 0 < C)
    (hγ : γ ∈ Ioo (0:ℝ) (1/2)) (hn : (n:ℝ) ≤ K*L) :
    C*(n:ℝ)^(1/2-γ) / Real.sqrt L ≤ (C*K^(1/2-γ))*L^(-γ) := by
  refine (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (by positivity) hn (sub_nonneg.mpr hγ.2.le)) hC.le)
    (Real.sqrt_nonneg _)).trans_eq ?_
  rw [Real.mul_rpow hK.le hL.le,Real.sqrt_eq_rpow,← mul_assoc,mul_div_assoc,
    ← Real.rpow_sub hL,show 1/2-γ-1/2 = -γ by ring]

end LPP.ProfileCompare
