module

public import LPP.Drift.Maximum
public import LPP.Drift.Convergence
public import LPP.Drift.Transfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Uniform control of maximizers for a finite list of outputs, p. 151 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.Drift
open Landscape Profile Stationary TightGrid StationaryOutput Contact Shape
open ProfileIdentify (Curve Law)
open ReportRatio (D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b m h y : ℝ}
    {N : ℕ} {k : ℕ → ℕ} {W : Law}

open StartLaw (array start Feasible)
open InputSlab (slab)
open Evolution (Localized out score input)
variable {R ε : ℝ} {i : ℤ} {u : ℝ} {ι : Type} [Fintype ι]

theorem test_eq (hN : 0 < N) (hα : 0 < α) (hβ : 0 < β) (ht : 0 < ⌊(N:ℝ)*h⌋)
    (hi : Feasible ⌊(N:ℝ)*h⌋ (terminal N v β h y) i) (s : State) (m d b : ℝ) :
    test (pair N v α β d b h m s) (i/space N β) (location N v β h y) =
      (Z d i s + Layer.K (array s) d b hi) / scale N α := by
  rw [test,pair,location,initial_grid hN hα hβ,InputSlab.slab_grid hN hβ ht (array s) hi,
    add_div]

theorem prob_good (r : Realization μ u) (hN : 0 < N) (hα : 0 < α) (hβ : 0 < β)
    (ht : 0 < ⌊(N:ℝ)*h⌋) (v d b m y R : ℝ) :
    (r.ν : Measure State).real {s | ¬Good N v α β d b h m y R s} ≤
    (r.ν : Measure State).real {s |
      R*space N β < |(start ⌊(N:ℝ)*h⌋ (terminal N v β h y) s:ℝ)|} := by
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  refine measure_mono_ae ?_
  filter_upwards [output_max r hN hα d b ht (terminal N v β h y)] with s hs
  intro hf
  by_contra hn
  obtain ⟨⟨hi,he⟩,hbest⟩ := hs
  have hw := space_pos hN hβ
  refine hf ⟨⟨_,?_,(test_eq hN hα hβ ht hi s m d b).trans he.symm⟩,?_⟩
  · rw [mem_Icc,← abs_le,abs_div,abs_of_pos hw,div_le_iff₀ hw]
    exact le_of_not_gt hn
  · intro i hi
    exact (test_eq hN hα hβ ht hi s m d b).trans_le (hbest i hi)

theorem joint_bound {r : ℕ → ProbabilityMeasure State} {A : ℕ → ι → ℝ → State → Prop}
    (h : ∀ i, ∀ ε : ℝ, 0 < ε → ∃ R : ℝ, ∀ᶠ n in atTop,
      (r n : Measure State).real {s | ¬A n i R s} ≤ ε) (hε : 0 < ε) :
    ∃ R : ι → ℝ, ∀ᶠ n in atTop,
      (r n : Measure State).real {s | ¬∀ i, A n i (R i) s} ≤ ε := by
  let m : ℝ := Fintype.card ι
  have hm : 0 ≤ m := by unfold m; positivity
  have hp : 0 < m+1 := by positivity
  choose R hR using fun i => h i (ε/(m+1)) (by positivity)
  refine ⟨R,?_⟩
  filter_upwards [eventually_all.mpr hR] with n hn
  simp only [not_forall,ofPred_exists]
  refine (measureReal_iUnion_fintype_le _).trans ((Finset.sum_le_sum
    (fun i _ => hn i)).trans ?_)
  rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  change m*(ε/(m+1)) ≤ ε
  rw [← mul_div_assoc,div_le_iff₀ hp]
  linarith

end LPP.Drift
