module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The number and lengths of the disjoint counted blocks, p. 94 -/

@[expose] public section
noncomputable section

namespace LPP.LocalKernel
namespace Schedule

/-- The indexing starts at zero, so the first block uses half the layers. -/
def length (s t : ℤ) (i : ℕ) : ℤ := ⌊((t:ℝ)-s)/(2:ℝ)^(i+1)⌋

def start (s t : ℤ) (i : ℕ) : ℤ := s + ∑ j ∈ Finset.range i, length s t j

/-- The enlarged radius for the block estimates in Lemma 7.2. -/
def radius (R : ℝ) (i : ℕ) : ℝ := 4*R*2^i

variable {s t T : ℤ} {J i k : ℕ} {R : ℝ}

/-- Use the largest J with 4^J ≤ T, so that the last block still
contains an arbitrarily prescribed number of layers for T large. -/
theorem size (hR : 2 ≤ R) (k : ℕ) :
    ∃ T₀ : ℤ, 0 < T₀ ∧ ∀ {T : ℤ}, T₀ ≤ T →
      ∃ J : ℕ, 2 ≤ J ∧ 2*R*((k:ℝ)+1) ≤ (2:ℝ)^J ∧
        ((2:ℝ)^J)^2 ≤ T ∧ (T:ℝ) < 4*((2:ℝ)^J)^2 := by
  let N := 2*R*((k:ℝ)+1)
  have hr : 0 < R := by linarith
  have hn : 4 ≤ N := by
    have h := mul_nonneg hr.le (Nat.cast_nonneg (α := ℝ) k)
    unfold N
    linarith only [h,hR]
  have hm : 1 ≤ 4*N^2 := by nlinarith only [hn]
  refine ⟨⌈4*N^2⌉,?_,?_⟩
  · exact Int.cast_pos (R := ℝ) |>.mp (zero_lt_one.trans_le (hm.trans (Int.le_ceil _)))
  intro T hT
  have ht := (Int.le_ceil _).trans (Int.cast_le.mpr hT : (↑⌈4*N^2⌉:ℝ) ≤ T)
  obtain ⟨J,hj,hj'⟩ := exists_nat_pow_near (hm.trans ht) (by norm_num : (1:ℝ) < 4)
  have he : (4:ℝ)^J = ((2:ℝ)^J)^2 := by rw [← pow_mul,mul_comm,pow_mul]; norm_num
  rw [pow_succ',he] at hj'
  have hl : N ≤ (2:ℝ)^J := by
    have hs := ht.trans_lt hj'
    by_contra! hh
    have hh' := pow_le_pow_left₀ (by positivity) hh.le 2
    linarith only [hs,hh']
  refine ⟨J,?_,hl,he.ge.trans hj,hj'⟩
  by_contra! h
  have hh := pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) (show J ≤ 1 by omega)
  rw [pow_one] at hh
  linarith only [hh,hn,hl]

theorem length_upper (s t : ℤ) (i : ℕ) :
    (length s t i:ℝ) ≤ ((t:ℝ)-s)/(2:ℝ)^(i+1) := Int.floor_le _

theorem start_succ (s t : ℤ) (i : ℕ) :
    start s t (i+1) = start s t i + length s t i := by
  simp only [start,Finset.sum_range_succ,add_assoc]

theorem start_upper (s t : ℤ) (i : ℕ) :
    (start s t i:ℝ) + ((t:ℝ)-s)/(2:ℝ)^i ≤ t := by
  induction i with
  | zero => simp [start]
  | succ i ih =>
    rw [start_succ,Int.cast_add]
    have hh := length_upper s t i
    rw [pow_succ,← div_div] at hh ⊢
    linarith only [ih,hh]

theorem start_bounds (hst : s ≤ t) (i : ℕ) :
    s ≤ start s t i ∧ start s t i + length s t i ≤ t := by
  have hn : 0 ≤ (t:ℝ)-s := sub_nonneg.mpr (Int.cast_le.mpr hst)
  constructor
  · exact le_add_of_nonneg_right (Finset.sum_nonneg fun j _ => Int.floor_nonneg.mpr (by positivity))
  · rw [← start_succ]
    have hh := start_upper s t (i+1)
    exact Int.cast_le (R := ℝ) |>.mp ((le_add_of_nonneg_right (by positivity)).trans hh)

theorem length_bounds (hR : 2 ≤ R) (hk : 2*R*((k:ℝ)+1) ≤ (2:ℝ)^J)
    (hT : ((2:ℝ)^J)^2 ≤ T) (hg : (T:ℝ)/R ≤ (t:ℝ)-s) (hi : i < J) :
    0 < length s t i ∧ (k:ℤ) ≤ length s t i ∧ R ≤ radius R i ∧
      (T:ℝ)/radius R i ≤ length s t i := by
  have hr : 0 < R := by linarith
  have hh := pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) (show i+1 ≤ J from hi)
  have hx : 2*((k:ℝ)+1) ≤ ((t:ℝ)-s)/(2:ℝ)^(i+1) := by
    rw [le_div_iff₀ (by positivity)]
    refine le_trans ?_ hg
    rw [le_div_iff₀ hr]
    have hl := mul_le_mul hk hh (by positivity) (by positivity)
    linarith only [hl,hT]
  have hn : ((k:ℤ)+1) ≤ length s t i := by
    rw [length,Int.le_floor,Int.cast_add,Int.cast_one,Int.cast_natCast]
    linarith only [hx,Nat.cast_nonneg (α := ℝ) k]
  refine ⟨by omega,by omega,?_,?_⟩
  · exact (show R ≤ 4*R by linarith).trans
      (le_mul_of_one_le_right (by positivity) (one_le_pow₀ (by norm_num)))
  · have hw : (T:ℝ)/radius R i = ((T:ℝ)/R/(2:ℝ)^(i+1))/2 := by
      rw [radius,pow_succ]
      field_simp
      ring
    have hu := div_le_div_of_nonneg_right hg (by positivity : 0 ≤ (2:ℝ)^(i+1))
    have hf := Int.lt_floor_add_one (((t:ℝ)-s)/(2:ℝ)^(i+1))
    rw [hw,length]
    linarith only [hu,hx,hf,Nat.cast_nonneg (α := ℝ) k]

end Schedule
end LPP.LocalKernel
