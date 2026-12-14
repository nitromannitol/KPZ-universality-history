module

public import LPP.Landscape.Reference
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # The variational evolution and a uniform compact interval of maximizers -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

abbrev Curve := C(ℝ,ℝ)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

def input (m : ℝ) (w : Curve) : Curve :=
  ⟨fun x => Real.sqrt 2 * w x + m*x,by fun_prop⟩

@[simp] theorem input_apply (m : ℝ) (w : Curve) (x : ℝ) :
    input m w x = Real.sqrt 2 * w x + m*x := rfl

@[fun_prop] theorem continuous_input (m : ℝ) : Continuous (input m) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  simp only [input_apply]
  fun_prop

def score (hh : 0 < h) (f : Curve) (M : Landscape.Field) (x y : ℝ) : ℝ :=
  f x + slice hh M (x,y)

@[fun_prop] theorem continuous_score {Ω : Type*} [TopologicalSpace Ω]
    {F : Ω → Curve} {G : Ω → Landscape.Field} {X Y : Ω → ℝ}
    (hh : 0 < h) (hf : Continuous F) (hg : Continuous G)
    (hx : Continuous X) (hy : Continuous Y) :
    Continuous fun z => score hh (F z) (G z) (X z) (Y z) :=
  (hf.eval hx).add (((continuous_slice hh).comp hg).eval (hx.prodMk hy))

def value (hh : 0 < h) (f : Curve) (M : Landscape.Field) (y : ℝ) : ℝ :=
  sSup (range fun x => score hh f M x y)

def Localized (hh : 0 < h) (f : Curve) (M : Landscape.Field) : Prop :=
  ∀ n : ℕ, ∃ l : ℕ, ∀ y : ℝ, |y| ≤ n → ∀ x : ℝ, l ≤ |x| →
    score hh f M x y ≤ score hh f M 0 y - 1

theorem Localized.window (hl : Localized hh f M) (R : ℝ) :
    ∃ L : ℝ, 1 ≤ L ∧ ∀ y : ℝ, |y| ≤ R → ∀ x : ℝ, L ≤ |x| →
      score hh f M x y ≤ score hh f M 0 y - 1 := by
  obtain ⟨n,hn⟩ := exists_nat_gt R
  obtain ⟨l,ht⟩ := hl n
  exact ⟨max 1 l,le_max_left ..,fun y hy x hx =>
    ht y (hy.trans hn.le) x ((le_max_right ..).trans hx)⟩

/-- A common compact interval contains all maximizers on bounded output sets. -/
theorem Localized.attainment (hl : Localized hh f M) (R : ℝ) :
    ∃ L : ℝ, 1 ≤ L ∧ ∀ y : ℝ, |y| ≤ R →
      (∃ x ∈ Icc (-L) L, score hh f M x y = value hh f M y) ∧
      (∀ x, score hh f M x y ≤ value hh f M y) ∧
      ∀ x, L ≤ |x| → score hh f M x y ≤ value hh f M y - 1 := by
  obtain ⟨L,hL,h⟩ := hl.window R
  have hl' := zero_le_one.trans hL
  have hz : (0:ℝ) ∈ Icc (-L) L := ⟨neg_nonpos.mpr hl',hl'⟩
  refine ⟨L,hL,?_⟩
  intro y hy
  have hc : Continuous (fun x => score hh f M x y) := by fun_prop
  obtain ⟨x,hx,hm⟩ := isCompact_Icc.exists_isMaxOn ⟨0,hz⟩ hc.continuousOn
  have hu (z) : score hh f M z y ≤ score hh f M x y := by
    rcases le_total |z| L with ht | ht
    · exact hm (abs_le.mp ht)
    exact (h y hy z ht).trans ((sub_le_self _ zero_le_one).trans (hm hz))
  have he : IsGreatest (range fun z => score hh f M z y) (score hh f M x y) :=
    ⟨mem_range_self _, by rintro _ ⟨z,rfl⟩; exact hu z⟩
  rw [value,he.csSup_eq]
  exact ⟨⟨x,hx,rfl⟩,hu,fun z ht => (h y hy z ht).trans (sub_le_sub (hu 0) le_rfl)⟩

end LPP.Evolution
