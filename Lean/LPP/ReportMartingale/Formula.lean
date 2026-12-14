module

public import LPP.ReportMartingale.Strips
import Mathlib.Tactic.Linarith

/-! # Uniform input margins for the ordinary upper bound -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p D R θ K ξ a γ α ζ : ℝ}
  {P Q : Finset ℕ} {n k J l j i m : ℕ}

def highDensity (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (P : Finset ℕ)
    (G : ℕ → Grid) (n k : ℕ) (K ℓ U ξ : ℝ) : Set State :=
  {σ | ξ*P.card < count P.card (fun i => adverse μ (G 0) (G i)
    n k K ℓ (ENNReal.ofReal (U/F μ p (level P i))*ENNReal.ofReal ℓ)) σ}

theorem uniform_lag (hγ : γ ∈ Ioc (0:ℝ) 1) (ha : 0 < a) (hξ : 0 < ξ)
    (I m : ℕ) :
    ∀ᶠ n : ℕ in atTop, ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α ζ : ℝ}
      {P Q : Finset ℕ} {L : ℕ}, Bands μ p α γ ζ (Nat.log 2 n) L P Q →
      a*Nat.log 2 n ≤ (P.card:ℝ) →
      2*m ≤ P.card ∧ (m:ℝ) ≤ ξ*P.card/4 ∧
        ∀ i ∈ P, I ≤ i ∧ i ≤ Nat.log 2 n ∧ i ∈ records μ p α := by
  let u := max ((2:ℝ)*m/a) (max (4*m/(ξ*a)) (8*I/γ))
  filter_upwards [eventually_ge_atTop (2^⌈u⌉₊:ℕ)] with n hn μ _ p α ζ P Q L hb hP
  let N := Nat.log 2 n
  have hu : u ≤ (N:ℝ) :=
    (Nat.le_ceil _).trans (Nat.cast_le.mpr (Nat.le_log_of_pow_le (by decide) hn))
  obtain ⟨h₁,h₂,h₃⟩ := (show 2*m/a ≤ (N:ℝ) ∧ 4*m/(ξ*a) ≤ (N:ℝ) ∧
      8*I/γ ≤ (N:ℝ) by simpa only [u,max_le_iff] using hu)
  refine ⟨?_,?_,?_⟩
  · exact_mod_cast ((div_le_iff₀' ha).mp h₁).trans hP
  · have ht := (div_le_iff₀' (mul_pos hξ ha)).mp h₂
    rw [mul_assoc] at ht
    exact (le_div_iff₀' (by norm_num : (0:ℝ)<4)).mpr
      (ht.trans (mul_le_mul_of_nonneg_left hP hξ.le))
  intro i hi
  obtain ⟨hu,hl⟩ := hb.high i hi
  change γ/4*(N:ℝ) ≤ (i:ℝ) at hu
  change (i:ℝ) ≤ 9*γ/20*(N:ℝ) at hl
  refine ⟨?_,?_,hb.record _ (Finset.mem_union_left _ hi)⟩
  · have hh := (div_le_iff₀' hγ.1).mp h₃
    exact_mod_cast (by linarith only [hu,hh,mul_nonneg hγ.1.le ((Nat.cast_nonneg N : (0:ℝ) ≤ N))]
      : (I:ℝ) ≤ (i:ℝ))
  have hh := mul_le_mul_of_nonneg_right hγ.2 (Nat.cast_nonneg N)
  exact_mod_cast (by linarith only [hl,hh,(Nat.cast_nonneg N : (0:ℝ) ≤ N)] : (i:ℝ) ≤ (N:ℝ))

theorem exponent_radius (hh : Hierarchy μ p P Q J l j D R θ)
    (hD : 8^j ≤ D) (hr : i ∈ P) :
    (grids μ p P J l j D R (velocity μ p) i).D ∈ Icc (8^j) D := by
  have h := hh.radius_at (velocity μ p) hD (rank_lt hr)
  unfold ordered at h
  rwa [level_rank hr] at h

theorem inside_rank (hh : Hierarchy μ p P Q J l j D R θ)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hi : i < P.card) (hi' : 0 < i) :
    let G := ordered μ p P J l j D R (velocity μ p)
    let Z := grids μ p P J l j D R (velocity μ p)
    16*(G 0).T ≤ n → ∀ c ∈ (G i).retainedBelow (G 0) (region n K),
      Controls.Inside n K Z (level P i) c := by
  intro G Z ht c hc
  obtain ⟨hl,hu⟩ := descendant_time hn hK (hh.valid_at _ (hi'.trans hi))
    (hh.valid_at _ hi) (hh.nested_at _ hi hi') ht hc
  exact ⟨hl.le,hu.le⟩

end LPP.ReportMartingale
