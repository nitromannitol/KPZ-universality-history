module

public import LPP.OrderedTests.Most
public import LPP.ReportMartingale.Formula
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Translating the ordinary density cutoff to ordered reports -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.OrderedTests
open ReportGrid ReportRadius Reports ReportAges ReportRatio Frequency Stationary
open Passing
open SeparationLaw (Sample)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ}
    {P : Finset ℕ} {G : ℕ → Grid} {V : ℕ → Set Report}
    {i k : ℕ} {ε M d U B : ℝ}

/-- G is already ordered from the coarsest grid to the finest. -/
def upper (x : Model μ) (G : ℕ → Grid) (P : Finset ℕ) (U : ℝ) (i : ℕ) :
    Set Report :=
  {y | y.1.1 = false ∧ (x.pair (G i) y).1 ≤
    ENNReal.ofReal U * ENNReal.ofReal (x.ℓ/F μ x.r.p (level P i))}

theorem measurable_upper (x : Model μ) (G : ℕ → Grid) (P : Finset ℕ) (U : ℝ) (i : ℕ) :
    MeasurableSet (upper x G P U i) := by
  have h : MeasurableSet {y : Report | y.1.1 = false} :=
    measurableSet_eq_fun measurable_fst.fst measurable_const
  exact h.inter (measurableSet_le (x.measurable_pair _).fst measurable_const)

theorem obs_plain (g : Grid) {s : State} (hs : s ∉ flag x.root x.n x.k x.K) :
    (x.obs g s).1.1 = false := by
  have hu := hs
  simp only [flag,mem_ofPred_eq,not_not] at hu
  obtain ⟨o,hm,hk⟩ := hu
  rw [Model.obs,Function.comp_apply,observe_kept hm hk]

theorem cutoff_eq (x : Model μ) (hU : 0 ≤ U) (j : ℕ) :
    ENNReal.ofReal (2*U)*ENNReal.ofReal (x.ℓ/F μ x.r.p j) =
      2*(ENNReal.ofReal (U/F μ x.r.p j)*ENNReal.ofReal x.ℓ) := by
  have hf := F_pos x.hμ x.r.label_gt j
  rw [ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 2), ENNReal.ofReal_ofNat,
    mul_assoc,← ENNReal.ofReal_mul hU,← ENNReal.ofReal_mul (div_nonneg hU hf.le),
    div_mul_eq_mul_div,mul_div_assoc]

/-- Off the flag, the density cutoff differs by precisely the factor
two used in the resampling test. -/
theorem upper_iff {s : State} (hs : s ∉ flag x.root x.n x.k x.K)
    (hU : 0 ≤ U) (G : ℕ → Grid) (P : Finset ℕ) (i : ℕ) :
    x.obs (G i) s ∉ upper x G P (2*U) i ↔
      s ∈ ReportMartingale.adverse μ x.root (G i) x.n x.k x.K x.ℓ
        (ENNReal.ofReal (U/F μ x.r.p (level P i))*ENNReal.ofReal x.ℓ) := by
  have hf := obs_plain (G i) hs
  change ¬ ((x.obs (G i) s).1.1 = false ∧ _) ↔
    ((x.obs (G i) s).1.1 = false ∧ _)
  rw [and_iff_right hf,and_iff_right hf,not_le,cutoff_eq x hU,Model.pair,ite_eq_right]
  · rfl
  simp only [hf,Bool.false_eq_true,not_false_eq_true]

theorem many_upper_subset (hU : 0 ≤ U) (hr : x.root = G 0) (P : Finset ℕ) (ε : ℝ) :
    many P.card (fun i => x.obs (G i)) (upper x G P (2*U)) ε ⊆
      flag x.root x.n x.k x.K ∪
        ReportMartingale.highDensity μ x.r.p P G x.n x.k x.K x.ℓ U ε := by
  intro s hs
  by_cases hf : s ∈ flag x.root x.n x.k x.K
  · exact Or.inl hf
  right
  unfold ReportMartingale.highDensity
  rw [mem_ofPred_eq,ReportMartingale.count]
  simp only [many,mem_ofPred_eq] at hs
  refine hs.trans_le (Nat.cast_le.mpr (Finset.card_le_card ?_))
  intro i hi
  obtain ⟨hm,hi⟩ := Finset.mem_filter.mp hi
  have h := (upper_iff hf hU G P i).mp hi
  rw [hr] at h
  exact Finset.mem_filter.mpr ⟨hm,h⟩

theorem upper_probability {a b : ℝ} (hU : 0 ≤ U) (hr : x.root = G 0)
    (hf : (x.r.ν : Measure State).real (flag x.root x.n x.k x.K) ≤ a)
    (hd : (x.r.ν : Measure State).real
      (ReportMartingale.highDensity μ x.r.p P G x.n x.k x.K x.ℓ U ε) ≤ b) :
    (x.r.ν : Measure State).real
      (many P.card (fun i => x.obs (G i)) (upper x G P (2*U)) ε) ≤ a+b :=
  (measureReal_mono (many_upper_subset hU hr P ε)).trans
    ((measureReal_union_le ..).trans (add_le_add hf hd))

end LPP.OrderedTests

