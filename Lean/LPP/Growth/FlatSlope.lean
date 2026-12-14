module

public import LPP.Growth.FlatSeq
import Mathlib.Tactic.Linarith

/-! # Geometric separation of the selected slopes, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology
namespace LPP.Growth
open LowerTail Shape

namespace FlatSeq
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} (f : FlatSeq μ p₀ p₁)

def slope (n j : ℕ) := scaleSlope μ (f.p n) ((f.b n).hm j)

theorem inside_idx (i : ℤ) (k : ℕ) :
    ∀ᶠ n in atTop, k ≤ f.idx i n ∧ f.idx i n + k ≤ 2 * f.r n := by
  filter_upwards [f.hr.eventually (eventually_ge_atTop (k + i.natAbs))] with n hn
  change k + i.natAbs ≤ f.r n at hn
  unfold idx
  omega

theorem idx_top (i : ℤ) : Tendsto (f.idx i) atTop atTop :=
  tendsto_atTop.2 fun k => (f.inside_idx i k).mono fun _ h => h.1

theorem separation (n j k : ℕ) (hj : j + k ≤ 2 * f.r n) :
    (2 : ℝ)^k * f.slope n (j+k) ≤ f.slope n j := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ,mul_assoc]
    refine le_trans (mul_le_mul_of_nonneg_left ?_ (by positivity)) (ih (by omega))
    have hh := (f.b n).half (j+k) (show j+k < 2*f.r n by omega)
    rw [← Nat.add_assoc]
    rw [mul_comm]
    exact (le_div_iff₀ (by norm_num : (0:ℝ) < 2)).mp hh

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem slope_pos (n j : ℕ) : 0 < f.slope n j :=
  scaleSlope_pos hμ (f.label hp₀ n) _

omit hμ hp₀ in
theorem slope_bound {n j k : ℕ} (hjk : j ≤ k) (hk : k ≤ 2 * f.r n) :
    (2 : ℝ)^(k-j) * f.slope n k ≤ f.slope n j := by
  simpa only [Nat.add_sub_of_le hjk] using
    f.separation n j (k-j) (by omega)

theorem slope_anti {n j k : ℕ} (hjk : j ≤ k) (hk : k ≤ 2 * f.r n) :
    f.slope n k ≤ f.slope n j :=
  (le_mul_of_one_le_left (f.slope_pos hμ hp₀ n k).le
    (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2))).trans (f.slope_bound hjk hk)

/-- Every fixed multiple of every fixed shift eventually lies in the block. -/
theorem inside (i : ℤ) {t : ℝ} (ht : 0 < t) :
    ∀ᶠ n in atTop, t * f.S i n ∈ Icc (f.slope n (2*f.r n)) (f.slope n 0) := by
  obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (max t t⁻¹) (by norm_num : (1:ℝ) < 2)
  filter_upwards [f.inside_idx i k] with n hn
  have hle : f.idx i n ≤ 2*f.r n := by omega
  have hs := f.slope_pos hμ hp₀ n (f.idx i n)
  have hpow := fun {a : ℕ} (h : k ≤ a) =>
    hk.le.trans (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) h)
  constructor
  · rw [← inv_mul_le_iff₀ ht]
    exact (mul_le_mul_of_nonneg_right ((le_max_right ..).trans
        (hpow (show k ≤ 2*f.r n - f.idx i n by omega)))
      (f.slope_pos hμ hp₀ n _).le).trans (f.slope_bound hle le_rfl)
  · exact (mul_le_mul_of_nonneg_right ((le_max_left ..).trans (hpow hn.1)) hs.le).trans
      (by simpa only [Nat.zero_add] using f.separation n 0 (f.idx i n) (by omega))

theorem earlier (i : ℕ) : ∀ᶠ n in atTop,
    f.height (-(i:ℤ)) n ≤ f.m n ∧ f.S 0 n ≤ f.S (-(i:ℤ)) n ∧
    f.K ^ i * costScale μ (f.p n) (f.hpos (-(i:ℤ)) n) ≤ 4 * f.A n ∧
    f.A n ≤ 4 * f.K ^ i * costScale μ (f.p n) (f.hpos (-(i:ℤ)) n) := by
  filter_upwards [f.hr.eventually (eventually_ge_atTop i)] with n hn
  change i ≤ f.r n at hn
  have he : f.idx (-(i:ℤ)) n + i = f.idx 0 n := by unfold idx; omega
  have hl : f.idx 0 n ≤ 2*f.r n := by rw [idx_zero]; omega
  have hi : f.idx (-(i:ℤ)) n ≤ f.idx 0 n := by omega
  refine ⟨(f.b n).mono hi hl,f.slope_anti hμ hp₀ hi hl,?_⟩
  have hg := (f.b n).growth _ i (he.le.trans hl)
  rw [he] at hg
  exact hg

end FlatSeq
end LPP.Growth
