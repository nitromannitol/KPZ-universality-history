module

public import LPP.PlanChoice.LevelData
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Two observation bands with uniform principal constants -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open ReportGrid ReportRadius LowerTail Slab Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ ζ ξ D R b : ℝ}
    {n m J l j i k I : ℕ} {N : ℤ} {P Q : Finset ℕ}

/-- All lower thresholds can be imposed after the radii, the plan
parameters and the bin exponent have been fixed. -/
theorem levels_eventually (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hγ : γ ∈ Ioc (0:ℝ) 1) (hζ : ζ ∈ Ioo (0:ℝ) (γ/16))
    (hrecord : ∀ p ∈ Icc p₀ p₁, ∀ {i}, i ∈ records μ p α →
      IsRecord μ p (dyadic_pos i) α B)
    (hb : 0 ≤ b) (I : ℕ) (N : ℤ) :
    ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ {P Q : Finset ℕ} {m J l j : ℕ}
      {D R ξ : ℝ}, Bands μ p α γ ζ (Nat.log 2 n) m P Q →
      Hierarchy μ p P Q J l j D R ξ → 3 ≤ m → J ∈ P → (∀ i ∈ P, J ≤ i) →
      8^j ≤ D → Levels μ p α B γ ζ ξ D R b n m l j J I N P Q := by
  obtain ⟨H,_,hh⟩ := costScale_large hμ hp₀ hI 1
  obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (max N H) (by norm_num : (1:ℤ)<2)
  let M := max I k
  filter_upwards [eventually_ge_atTop (2^16:ℕ),
    eventually_ge_atTop (2^⌈(M:ℝ)/ζ⌉₊:ℕ)] with n hn hn' p hp
  intro P Q m J l j D R ξ hs h hgap hJ hleast hD
  have hmin : (M:ℝ) ≤ ζ*Nat.log 2 n := by
    rw [mul_comm,← div_le_iff₀ hζ.1]
    exact (Nat.le_ceil _).trans (Nat.cast_le.mpr (Nat.le_log_of_pow_le (by decide) hn'))
  have hindex (i) (hi : i ∈ P ∪ Q) : I ≤ i ∧ k ≤ i :=
    max_le_iff.mp (Nat.cast_le.mp
      (hmin.trans (BoundaryData.band_exponents hγ.1 hζ hs hi).1))
  have hheight (i) (hi : i ∈ P ∪ Q) : N ≤ (2:ℤ)^i ∧ H ≤ (2:ℤ)^i :=
    max_le_iff.mp (hk.le.trans (pow_le_pow_right₀ (by norm_num) (hindex i hi).2))
  have htime (i) (hi : i ∈ P ∪ Q) :
      128*(familyGrid μ p P J l j D R i).T ≤ (n:ℤ) ∧ i ≤ Nat.log 2 n :=
    BoxChecks.scale hn hγ.2 hs hi
  refine ⟨hs,h,hgap,hJ,hleast,hD,fun i hi => hrecord p hp (hs.record i hi),
    fun i hi => (hindex i hi).1,fun i hi => (htime i hi).2,
    fun i hi => (hheight i hi).1,fun i hi => (htime i hi).1,?_⟩
  intro i hi
  have hn₁ : (1:ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  exact (Real.rpow_le_one_of_one_le_of_nonpos hn₁ (neg_nonpos.mpr hb)).trans
    (hh p hp (dyadic_pos i) (hheight i hi).2).le

/-- Principal count and principal radius cutoff are fixed before ζ.
The lower thresholds I and N can be taken as the maxima of the
thresholds required by the two bands. -/
theorem levels_choice (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) (1/3)) (hγ : γ ∈ Ioc (0:ℝ) 1)
    (hξ : 0 < ξ) (hrecord : ∀ p ∈ Icc p₀ p₁, ∀ {i}, i ∈ records μ p α →
      IsRecord μ p (dyadic_pos i) α B) :
    ∃ (m : ℕ) (a : ℝ), 3 ≤ m ∧ 0 < a ∧ ∀ {l j : ℕ}, 1 ≤ l →
      4*(2:ℝ)^l+10 ≤ 8^j → ∃ D : ℝ, 8^j ≤ D ∧ ∀ ζ ∈ Ioo (0:ℝ) (γ/16),
      ∃ c : ℝ, 0 < c ∧ ∀ {R b : ℝ}, 4*(2:ℝ)^l+10 ≤ R → 0 ≤ b →
      ∀ (I : ℕ) (N : ℤ), ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁,
      ∃ (P Q : Finset ℕ) (J : ℕ), a*Nat.log 2 n ≤ (P.card:ℝ) ∧
        c*Nat.log 2 n ≤ (Q.card:ℝ) ∧ Levels μ p α B γ ζ ξ D R b n m l j J I N P Q := by
  obtain ⟨m,a,hm,ha,h⟩ := nested_uniform hμ hp₀ hI hα hγ.1 hξ
  refine ⟨m,a,hm,ha,?_⟩
  intro l j hl hj
  obtain ⟨D,hD,h'⟩ := h hl hj
  refine ⟨D,hD,?_⟩
  intro ζ hζ
  obtain ⟨c,hc,h''⟩ := h' ζ hζ
  refine ⟨c,hc,?_⟩
  intro R b hR hb I N
  obtain ⟨M,hM⟩ := eventually_atTop.mp (h'' hR)
  filter_upwards [levels_eventually hμ hp₀ hI hγ hζ hrecord hb I N,
      eventually_ge_atTop (2^M:ℕ)] with n hn hn' p hp
  obtain ⟨P,Q,hP,hQ,hs,J,hJ,hJ',hh⟩ :=
    hM (Nat.log 2 n) (Nat.le_log_of_pow_le (by decide) hn') p hp
  exact ⟨P,Q,J,hP,hQ,hn p hp hs hh hm hJ hJ' hD⟩

end LPP.PlanChoice

