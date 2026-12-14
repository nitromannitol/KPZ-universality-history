module

public import LPP.TestLayers.Central
public import LPP.ReportAges.Truncation
public import LPP.ReportLaw.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Polynomial union and change of measure at selected cells, pp. 116–119 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial ReportGrid ReportAges SeparationLaw
open Stationary LowerTail Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v K D : ℝ} {n k : ℕ} {g : Grid}
    {ν : ProbabilityMeasure State} {o : Source}

/-- The retained age window allows a small enlargement to contain whole cells. -/
theorem kept_age (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : g.Valid) (ht : 16*g.T ≤ (n:ℤ))
    (ho : kept g n K o) : o.1 ≤ ⌊(n:ℝ)^(K+1)⌋₊ := by
  obtain ⟨z,hz,he⟩ := Grid.mem_retained.mp ho
  obtain ⟨_,h₁,_⟩ := Grid.mem_rectangle.mp hz
  have hh := abs_le.mp (hg.s_le_T he)
  have hi := abs_le.mp (hg.s_le_T (show point o ∈ g.cell (g.locate (point o)) from rfl))
  unfold Grid.s at hh hi
  rw [layer_point] at hi
  have ht' : o.1 ≤ ⌊(n:ℝ)^K⌋₊+n := by omega
  refine ht'.trans (Nat.le_floor ?_)
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hpow := Real.self_le_rpow_of_one_le (by linarith only [hn'] : (1:ℝ) ≤ n) hK
  rw [Nat.cast_add,Real.rpow_add (by positivity),Real.rpow_one]
  have h₀ := Nat.floor_le (show 0 ≤ (n:ℝ)^K by positivity)
  linarith only [h₀,hpow,mul_le_mul_of_nonneg_left hn' (by positivity : 0 ≤ (n:ℝ)^K)]

theorem actual_bound (hν : RecoveringLaw (iidLaw μ) ν) (E : Set ArrayEnv) :
    (ν : Measure State).real {s | halfTurn 0 (weights s) ∈ E} ≤ (iid μ).real E := by
  have hf : MeasurePreserving (fun s => halfTurn 0 (weights s)) (ν : Measure State) (iid μ) :=
    (iid_halfTurn μ 0).comp (hν.weights_preserving rfl)
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  rw [← measure_toMeasurable E]
  rw [← hf.measure_preimage (measurableSet_toMeasurable _ E).nullMeasurableSet]
  exact measure_mono fun _ he => subset_toMeasurable _ E he

theorem source_bound (hν : RecoveringLaw (iidLaw μ) ν) (k : ℕ) (o : Source)
    (E : Set ArrayEnv) :
    (displaced μ ν k).real {x | x.1 = o ∧ halfTurn 0 (weights x.2) ∈ E} ≤ (iid μ).real E := by
  apply le_trans _ (actual_bound hν E)
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  simpa only [mem_ofPred_eq,Finset.mem_singleton,Finset.card_singleton,Nat.cast_one,one_mul] using
    finite_bound μ ν k {o} {s | halfTurn 0 (weights s) ∈ E}

theorem candidates_bound (hn : 2 ≤ n) (hK : 1 ≤ K)
    {Ω : Type*} [MeasurableSpace Ω] (ν : Measure Ω) [IsFiniteMeasure ν]
    {E : Set Ω} {F : Source → Set Ω}
    (hs : ∀ᵐ x ∂ν, x ∈ E → ∃ o ∈ candidates ⌊(n:ℝ)^(K+1)⌋₊, x ∈ F o)
    (h : ∀ o, ν.real (F o) ≤ (n:ℝ)^(-(D+2*(K+1)))) :
    ν.real E ≤ 4*(n:ℝ)^(-D) := by
  let H := ⌊(n:ℝ)^(K+1)⌋₊
  have he : E ≤ᵐ[ν] ⋃ o ∈ candidates H, F o := by
    filter_upwards [hs] with x hx
    intro he
    obtain ⟨o,ho,hh⟩ := hx he
    exact mem_iUnion₂.mpr ⟨o,ho,hh⟩
  apply le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae he))
  apply le_trans (measureReal_biUnion_finset_le _ _)
  apply le_trans (Finset.sum_le_sum fun o _ => h o)
  rw [Finset.sum_const,nsmul_eq_mul,card_candidates,Nat.cast_pow,Nat.cast_add,Nat.cast_one]
  have hn' : (1:ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hn₀ := zero_lt_one.trans_le hn'
  have hu : (H:ℝ)+1 ≤ 2*(n:ℝ)^(K+1) :=
    (add_le_add (Nat.floor_le (by positivity)) (Real.one_le_rpow hn' (by linarith))).trans_eq
      (two_mul _).symm
  refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) hu 2)
    (by positivity)).trans_eq ?_
  rw [mul_pow,show (2:ℝ)^2 = 4 by norm_num,mul_assoc,sq,← Real.rpow_add hn₀,← Real.rpow_add hn₀]
  congr 2
  ring

end LPP.TestLayers
