module

public import LPP.EdgeTests.Sections
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Lemma 14.2 for arbitrary local copies on an interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution TwoSided
open StripLaw (Family Interval)

variable {ν τ : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r C c C' c' : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}

private theorem three_costs {p q v w n D d : ℝ}
    (hr : 0 ≤ r) (hn : 0 ≤ n) (hC : 0 ≤ C) (hD : 0 ≤ D) (hC' : 0 ≤ C')
    (hp : |p - q| ≤ n * (C * Real.exp (-c*r)))
    (hm : |q - v| ≤ n * (D * Real.exp (-d*r)))
    (hw : |w - v| ≤ n * (C' * Real.exp (-c'*r))) :
    |p - w| ≤ n * ((C+D+C') * Real.exp (-(min (min c d) c')*r)) := by
  have h₁ := relax hC ((min_le_left (min c d) c').trans (min_le_left _ _)) hr
  have h₂ := relax hD ((min_le_left (min c d) c').trans (min_le_right _ _)) hr
  have h₃ := relax hC' (min_le_right (min c d) c') hr
  rw [add_mul, add_mul, mul_add, mul_add]
  rw [abs_sub_comm w v] at hw
  exact (abs_sub_le p v w).trans (add_le_add
    ((abs_sub_le p q v).trans (add_le_add
      (hp.trans (mul_le_mul_of_nonneg_left h₁ hn))
      (hm.trans (mul_le_mul_of_nonneg_left h₂ hn))))
    (hw.trans (mul_le_mul_of_nonneg_left h₃ hn)))

/-- Both models can first be compared using only the original kernels, with the same
spatial cutoff and clipping as the local changes. -/
theorem base_comparison (hW : IsBrownian W) (ht : LimitProperties ν) (hu : LimitProperties τ) :
    ∃ A a₀ : ℝ, 0 < A ∧ 0 < a₀ ∧
    ∀ {h r : ℝ} (hh : 0 < h) {S : Finset ℝ} {O : Finset ↥S} {x a b y : S},
      Window r O x a b y → ∀ {G : Set (Data O)}, MeasurableSet G →
      |baseProb W ν hh r O x a b y G - baseProb W τ hh r O x a b y G| ≤
        O.card * (A * Real.exp (-a₀*r)) := by
  obtain ⟨C,c,h₁⟩ := LocalChange.controls hW ht.t2 ht.t4 5
  obtain ⟨C',c',h₂⟩ := LocalChange.controls hW hu.t2 hu.t4 5
  obtain ⟨D,d,hD,hd,he⟩ := lemma14_2 hW ht hu h₁.pos h₁.rate h₂.pos h₂.rate
  refine ⟨C+D+C',min (min c d) c',add_pos (add_pos h₁.pos hD) h₂.pos,
    lt_min (lt_min h₁.rate hd) h₂.rate,?_⟩
  intro h r hh S O x a b y hw G hG
  obtain ⟨Q,hQ⟩ := h₁.couple hh hw.radius S
  obtain ⟨Q',hQ'⟩ := h₂.couple hh hw.radius S
  have hr := zero_le_one.trans hw.radius
  have hp := (coupled_agrees hQ.strip).bound hw W hG
  have hp' := (coupled_agrees hQ'.strip).bound hw W hG
  rw [abs_sub_comm] at hp hp'
  exact three_costs hr (Nat.cast_nonneg _) h₁.pos.le hD.le h₂.pos.le hp
    (he hQ hQ' hw hG) hp'

/-- Lemma 14.2, with the paper's radius. The local functions at each site are
defined only on the interval [-r/4,r/4]. Each family may be coupled to its
normalized kernel on an arbitrary probability space, independently of B.
No joint dependence assumptions beyond the stated one-site error rates
are required for this transfer. -/
theorem lemma14_2_local (hW : IsBrownian W) (ht : LimitProperties ν) (hu : LimitProperties τ)
    (hC : 0 < C) (hc : 0 < c) (hC' : 0 < C') (hc' : 0 < c') :
    ∃ A a₀ : ℝ, 0 < A ∧ 0 < a₀ ∧
    ∀ {h r : ℝ} {hh : 0 < h} {S : Finset ℝ}
      {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
      {P : Measure Ω} {P' : Measure Ω'} [IsProbabilityMeasure P] [IsProbabilityMeasure P']
      {K : Ω → Sheet} {K' : Ω' → Sheet}
      {Y : ↥S → Ω → C(Interval (r/2),ℝ)} {Y' : ↥S → Ω' → C(Interval (r/2),ℝ)},
      Agrees ν hh (C * Real.exp (-c*(r/2))) P K Y →
      Agrees τ hh (C' * Real.exp (-c'*(r/2))) P' K' Y' →
      ∀ {O : Finset ↥S} {x a b y : S}, Window (r/2) O x a b y →
      ∀ {G : Set (Data O)}, MeasurableSet G →
      |((W : Measure Curve).prod P).real (localData Y O x a b y ⁻¹' G) -
        ((W : Measure Curve).prod P').real (localData Y' O x a b y ⁻¹' G)| ≤
        O.card * (A * Real.exp (-a₀*r)) := by
  obtain ⟨D,d,hD,hd,he⟩ := base_comparison hW ht hu
  refine ⟨C+D+C',min (min c d) c'/2,by positivity,by positivity,?_⟩
  intro h r hh S Ω Ω' _ _ P P' _ _ K K' Y Y' hp hp' O x a b y hw G hG
  rw [show -(min (min c d) c'/2)*r = -(min (min c d) c')*(r/2) by ring]
  exact three_costs (zero_le_one.trans hw.radius) (Nat.cast_nonneg _)
    hC.le hD.le hC'.le (hp.bound hw W hG) (he hh hw hG) (hp'.bound hw W hG)

end LPP.EdgeTests
