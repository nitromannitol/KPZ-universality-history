module

public import LPP.SeparationPosition.Secant
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A dyadic envelope for the oscillation bootstrap, pp. 112–113 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SeparationPosition

/-- Exponent of the comparison envelope, with slopes a and 1 on the two
sides of the retained record. -/
def shape (a : ℝ) (r p : ℕ) : ℝ := max (a*((p:ℝ)-r)) ((p:ℝ)-r)

def size (W a : ℝ) (r p : ℕ) : ℝ := W * (2:ℝ)^(shape a r p)

/-- An integral upper bound on half the binary logarithm of the largest
normalized displacement. -/
def Bound (x : ℕ → ℝ) (W a : ℝ) (r n b : ℕ) : Prop :=
  ∀ p ≤ n, ∀ i ≤ 2*2^p, |x i| ≤ ((2:ℝ)^b)^2 * size W a r p

variable {W a C : ℝ} {x : ℕ → ℝ} {r n b : ℕ}

theorem size_pos (hW : 0 < W) (a : ℝ) (r p : ℕ) : 0 < size W a r p := by
  unfold size
  positivity

theorem size_growth (hW : 0 < W) (ha : a ∈ Ioc (0:ℝ) 1) (r p : ℕ) :
    size W a r p ≤ (2:ℝ)^(-a) * size W a r (p+1) := by
  have h : shape a r p ≤ -a + shape a r (p+1) := by
    unfold shape
    rw [Nat.cast_add,Nat.cast_one]
    refine max_le ?_ ?_
    · apply le_trans _ (add_le_add_right (le_max_left ..) _)
      exact le_of_eq (by ring)
    apply le_trans _ (add_le_add_right (le_max_right ..) _)
    linarith only [ha.2]
  rw [size,size,mul_left_comm,← Real.rpow_add (by norm_num : (0:ℝ)<2)]
  exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le (by norm_num) h) hW.le

theorem exists_bound (hW : 0 < W) (ha : 0 < a) (r n : ℕ) (x : ℕ → ℝ)
    (hD : ∃ D : ℝ, ∀ i ≤ 2*2^n, |x i| ≤ D) (k : ℕ) :
    ∃ b ≥ k, Bound x W a r n b := by
  obtain ⟨D,hD⟩ := hD
  obtain ⟨j,hj⟩ := pow_unbounded_of_one_lt (D/size W a r 0) (by norm_num : (1:ℝ)<2)
  refine ⟨max j k,le_max_right ..,?_⟩
  intro p hp i hi
  have hg : size W a r 0 ≤ size W a r p := by
    unfold size shape
    apply mul_le_mul_of_nonneg_left _ hW.le
    apply Real.rpow_le_rpow_of_exponent_le (by norm_num)
    exact max_le_max (mul_le_mul_of_nonneg_left (sub_le_sub_right (by simp) _) ha.le)
      (sub_le_sub_right (by simp) _)
  have hs := size_pos hW a r 0
  apply (hD i (hi.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) hp)))).trans
  apply ((div_lt_iff₀ hs).mp hj).le.trans
  rw [← pow_mul]
  exact mul_le_mul (pow_le_pow_right₀ (by norm_num) (by omega : j ≤ max j k * 2))
    hg hs.le (by positivity)

/-- Improving the envelope by one dyadic step avoids having to choose a
maximizing scale. At each scale the preceding envelope consumes at most
the fraction 2⁻ᵃ of the new one. -/
theorem improve (hW : 0 < W) (ha : a ∈ Ioc (0:ℝ) 1)
    (hc : C ≤ (1-(2:ℝ)^(-a))*2^b)
    (h₀ : ∀ i ≤ 2, |x i| ≤ C * size W a r 0)
    (hosc : ∀ m ∈ Icc 1 n, ∀ i ∈ Icc (2^m) (2*2^m),
      |x i-x (2^m)| ≤ C * 2^b * size W a r m) :
    Bound x W a r n b := by
  have h₂ : 1 ≤ (2:ℝ)^b := one_le_pow₀ (by norm_num)
  have h₃ : C ≤ ((2:ℝ)^b)^2 := by
    have h₄ : 0 < (2:ℝ)^(-a) := by positivity
    nlinarith only [hc,h₂,h₄,mul_nonneg h₄.le (zero_le_one.trans h₂)]
  intro p hp
  induction p with
  | zero =>
    intro i hi
    exact (h₀ i (by simpa using hi)).trans
      (mul_le_mul_of_nonneg_right h₃ (size_pos hW a r _).le)
  | succ p ih =>
    intro i hi
    have hs := (size_pos hW a r (p+1)).le
    have hold (j : ℕ) (hj : j ≤ 2^(p+1)) :
        |x j| ≤ ((2:ℝ)^b)^2 * ((2:ℝ)^(-a) * size W a r (p+1)) := by
      rw [pow_succ'] at hj
      apply (ih (Nat.le_of_succ_le hp) j hj).trans
      exact mul_le_mul_of_nonneg_left (size_growth hW ha _ _) (sq_nonneg _)
    rcases le_or_gt i (2^(p+1)) with h|h
    · apply (hold _ h).trans
      exact mul_le_mul_of_nonneg_left
        (mul_le_of_le_one_left hs (Real.rpow_le_one_of_one_le_of_nonpos
          (by norm_num) (neg_nonpos.mpr ha.1.le))) (sq_nonneg _)
    have hn := hosc (p+1) ⟨Nat.succ_pos p,hp⟩ i ⟨h.le,hi⟩
    have htri := abs_sub_le (x i) (x (2^(p+1))) 0
    simp only [sub_zero] at htri
    apply htri.trans
    apply (add_le_add hn (hold _ le_rfl)).trans
    rw [← mul_assoc (((2:ℝ)^b)^2),← add_mul]
    apply mul_le_mul_of_nonneg_right _ hs
    linarith only [mul_le_mul_of_nonneg_right hc (zero_le_one.trans h₂)]

/-- Taking the oscillation estimates on each shorter dyadic interval gives
a uniform estimate through eight times the record duration. This is the
last bootstrap in the proof of Lemma 9.1. -/
theorem envelope_bound (ha : a ∈ Ioc (0:ℝ) 1) (C : ℝ) :
    ∃ K : ℝ, 0 < K ∧ ∀ {W : ℝ}, 0 < W → ∀ (x : ℕ → ℝ) (r n : ℕ), r+2 ≤ n →
      (∀ i ≤ 2, |x i| ≤ C * size W a r 0) →
      (∀ b : ℕ, Bound x W a r n (b+1) →
        ∀ m ∈ Icc 1 n, ∀ i ∈ Icc (2^m) (2*2^m),
          |x i-x (2^m)| ≤ C * 2^b * size W a r m) →
      ∀ i ≤ 8*2^r, |x i| ≤ K*W := by
  have hd : 0 < 1-(2:ℝ)^(-a) :=
    sub_pos.mpr (Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (neg_lt_zero.mpr ha.1))
  obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (C/(1-(2:ℝ)^(-a))) (by norm_num : (1:ℝ)<2)
  refine ⟨((2:ℝ)^k)^2 * (2:ℝ)^(2:ℝ),by positivity,?_⟩
  intro W hW x r n hr h₀ hosc i hi
  have hD : ∃ D : ℝ, ∀ j ≤ 2*2^n, |x j| ≤ D := by
    let S := Finset.range (2*2^n+1)
    refine ⟨S.sup' ⟨0,Finset.mem_range.mpr (Nat.succ_pos _)⟩ (fun j => |x j|),?_⟩
    exact fun j hj => Finset.le_sup' (fun j => |x j|) (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))
  obtain ⟨m,hm,hb⟩ := exists_bound hW ha.1 r n x hD k
  have hdwn (l : ℕ) (hl : l ≤ m) (hkl : k ≤ l) : Bound x W a r n l := by
    induction hl using Nat.decreasingInduction with
    | self => exact hb
    | of_succ l _ ih =>
      have he := hk.trans_le (pow_le_pow_right₀ (by norm_num) hkl)
      have hc := (div_lt_iff₀ hd).mp he
      rw [mul_comm] at hc
      exact improve hW ha hc.le h₀ (hosc l (ih (Nat.le_succ_of_le hkl)))
  have hg : shape a r (r+2) = 2 := by
    unfold shape
    rw [Nat.cast_add,Nat.cast_ofNat,add_sub_cancel_left,max_eq_right]
    linarith only [ha.2]
  have hti : i ≤ 2*2^(r+2) := by
    rw [pow_add]
    omega
  exact (hdwn k hm le_rfl _ hr _ hti).trans_eq (by rw [size,hg]; ac_rfl)

end LPP.SeparationPosition
