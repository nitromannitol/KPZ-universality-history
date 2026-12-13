module

public import LPP.Landscape.Interpolation
public import LPP.Landscape.Scales
public import Mathlib.Probability.Independence.Basic

/-!
# The reference law and the last implication of Theorem 1.1

The Airy sheet law is supplied in the normalization on page 2. Existence and
uniqueness are inputs from DOV22. The coupling for the rational operators is
a *conclusion* of DZ25 whose hypotheses still need to be established in §14.
DV26 supplies the one-point law. No part of this file postulates tightness
or the needed comparison as global axioms.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology

namespace LPP.Landscape

abbrev Sheet := C(ℝ × ℝ, ℝ)

def atTimes {s t : ℝ} (h : s < t) (xy : ℝ × ℝ) : Domain :=
  ⟨((s, xy.1), (t, xy.2)), h⟩

theorem continuous_atTimes {s t : ℝ} (h : s < t) : Continuous (atTimes h) := by
  unfold atTimes
  fun_prop

def slice {s t : ℝ} (h : s < t) (M : Field) : Sheet :=
  M.comp ⟨atTimes h, continuous_atTimes h⟩

theorem continuous_slice {s t : ℝ} (h : s < t) : Continuous (slice h) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact continuous_fst.eval ((continuous_atTimes h).comp continuous_snd)

def scaleSheet (h : ℝ) (S : Sheet) : Sheet :=
  ⟨fun p => h ^ ((1 : ℝ)/3) * S (h ^ ((-2 : ℝ)/3) * p.1, h ^ ((-2 : ℝ)/3) * p.2),
    by fun_prop⟩

theorem continuous_scaleSheet (h : ℝ) : Continuous (scaleSheet h) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  unfold Function.uncurry scaleSheet
  simp only [ContinuousMap.coe_mk]
  fun_prop

/-- The maximum must be attained and the inequality must hold for every z. -/
def Composition (M : Field) : Prop :=
  ∀ ⦃s r t : ℝ⦄ (hsr : s < r) (hrt : r < t) (x y : ℝ),
    IsGreatest (range fun z => M (atTimes hsr (x,z)) + M (atTimes hrt (z,y)))
      (M (atTimes (hsr.trans hrt) (x,y)))

theorem Composition.lower {M : Field} (h : Composition M) : CompositionLower M := by
  intro s r t hsr hrt x z y
  exact (h (Rat.cast_lt.mpr hsr) (Rat.cast_lt.mpr hrt) x y).2 ⟨z, rfl⟩

/-- The three defining properties on pp. 2–3, already time-first. -/
structure IsLandscape (airy : ProbabilityMeasure Sheet) (P : ProbabilityMeasure Field) : Prop where
  sheet : ∀ {s t : ℝ} (hst : s < t), P.map (slice hst) = airy.map (scaleSheet (t - s))
  independent : ∀ {n : ℕ} (s t : Fin n → ℝ) (hst : ∀ i, s i < t i),
    Pairwise (fun i j => Disjoint (Ioo (s i) (t i)) (Ioo (s j) (t j))) →
    iIndepFun (fun i => slice (hst i)) (P : Measure Field)
  composition : ∀ᵐ M ∂(P : Measure Field), Composition M

/-- DOV22, Definition 10.1 and Theorem 10.9, with the Airy sheet law as input. -/
def DOVInput (airy : ProbabilityMeasure Sheet) : Prop :=
  ∃! P, IsLandscape airy P

variable {airy : ProbabilityMeasure Sheet}

def DOVInput.reference (h : DOVInput airy) : ProbabilityMeasure Field :=
  h.exists.choose

theorem DOVInput.spec (h : DOVInput airy) : IsLandscape airy h.reference :=
  h.exists.choose_spec

theorem DOVInput.intermediate (h : DOVInput airy) :
    ∀ᵐ M ∂(h.reference : Measure Field), ∀ ⦃s r t : ℚ⦄ (hsr : s ≤ r) (hrt : r < t) (f g : NW),
      g.value ≤ operator M hsr f → operator M hrt.le g ≤ operator M (hsr.trans hrt.le) f := by
  filter_upwards [h.spec.composition] with M hM
  exact fun _ _ _ hsr hrt _ _ => operator_intermediate M hM.lower hsr hrt

/-- The internal comparison proof must establish the hypotheses of DZ25
and thus produce this joint representation for each limiting law. -/
def RepresentedLimits (airy : ProbabilityMeasure Sheet) (P : ℕ → ProbabilityMeasure Field) : Prop :=
  ∀ (k : ℕ → ℕ), Tendsto k atTop atTop → ∀ ν : ProbabilityMeasure Field,
    Tendsto (fun n => P (k n)) atTop (𝓝 ν) →
      ∃ L : ProbabilityMeasure Field, IsLandscape airy L ∧ DZRepresentation ν L

theorem DOVInput.convergence (h : DOVInput airy) {P : ℕ → ProbabilityMeasure Field}
    (ht : IsTightMeasureSet (range fun n => (P n : Measure Field)))
    (hrep : RepresentedLimits airy P) :
    Tendsto P atTop (𝓝 h.reference) := by
  apply field_tendsto ht
  intro k hk ν hν
  obtain ⟨L, hL, he⟩ := hrep k hk ν hν
  exact (h.unique hL h.spec) ▸ he

/-- The final GUE implication, including centering, the even subsequence and
the orientation of arrival weights. The two hypotheses ht and hrep remain
internal tasks. The input GUE must have the matrix normalization of page 3. -/
theorem gue_of_tight_represented {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {f : ℝ → ℝ} {D lam : ℝ} {GUE : ProbabilityMeasure ℝ}
    (hDOV : DOVInput airy) (hDV : DVOnePoint hDOV.reference GUE)
    (hf : ConcaveOn ℝ (Icc 0 1) f) (hsymm : ∀ u ∈ Icc (0 : ℝ) 1, f (1 - u) = f u)
    (hdiff : DifferentiableAt ℝ f (1 / 2))
    (ht : IsTightMeasureSet (range fun n =>
      (fieldLaw μ (1/2) (alpha D lam) (beta D lam) (deriv f (1/2))
        (intercept f (deriv f (1/2))) n : Measure Field)))
    (hrep : RepresentedLimits airy (fieldLaw μ (1/2) (alpha D lam) (beta D lam)
      (deriv f (1/2)) (intercept f (deriv f (1/2))))) :
    Tendsto (fun n => ProbabilityMeasure.map ⟨iid μ, inferInstance⟩
      (diagonalScore n (alpha D lam) (f (1/2)))) atTop (𝓝 GUE) := by
  have hlim := hDOV.convergence ht hrep
  rw [deriv_half_eq_zero hf hsymm hdiff, intercept_zero hf hsymm] at hlim
  exact diagonalScore_tendsto hlim hDV

end LPP.Landscape
