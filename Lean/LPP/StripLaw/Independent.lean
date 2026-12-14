module

public import LPP.StripLaw.Groups
public import LPP.FieldIndep.Weak
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Independence of strip groups passes to the joint limit, p. 149 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StripLaw

open Landscape TightGrid LimitCut

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b h r y : ℝ}
  {N : ℕ} {S : Finset ℝ}

section

variable {Ω Y ι : Type*} [MeasurableSpace Ω] [TopologicalSpace Y]
  [MeasurableSpace Y] [OpensMeasurableSpace Y] {P : ProbabilityMeasure Ω}
  {Q : ProbabilityMeasure Y}

theorem independent_map_limit {E : ι → Type*} [∀ i, TopologicalSpace (E i)]
    [∀ i, MeasurableSpace (E i)] [∀ i, BorelSpace (E i)] [∀ i, TopologicalSpace.MetrizableSpace (E i)]
    [∀ i, SecondCountableTopology (E i)]
    {f : ℕ → Ω → Y} (hf : ∀ n, Measurable (f n))
    (ht : Tendsto (fun n => P.map (f n)) atTop (𝓝 Q))
    (X : ∀ i, Y → E i) (hx : ∀ i, Continuous (X i))
    (hi : ∀ n, iIndepFun (fun i => X i ∘ f n) (P : Measure Ω)) :
    iIndepFun X (Q : Measure Y) := by
  rw [iIndepFun_iff_finset]
  intro I
  let x (i : I) := X i
  have hx' (i : I) : Continuous (x i) := hx i
  have hj := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht
    (continuous_pi hx')
  have hm : Tendsto (fun n (i : I) => (P.map (f n)).map (x i)) atTop
      (𝓝 (fun i : I => Q.map (x i))) :=
    tendsto_pi_nhds.mpr fun i =>
      ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht (hx' i)
  have hp := (ProbabilityMeasure.continuous_pi.tendsto _).comp hm
  have he (n : ℕ) : (P.map (f n)).map (fun y i => x i y) =
      ProbabilityMeasure.pi (fun i => (P.map (f n)).map (x i)) := by
    rw [FieldIndep.map_map (hf n) (continuous_pi hx').measurable]
    have hh (i : I) := FieldIndep.map_map (P:=P) (hf n) (hx' i).measurable
    simp_rw [hh]
    exact ProbabilityMeasure.toMeasure_injective
      (((hi n).restrict I).map_fun_eq_pi_map
        (fun i => ((hx' i).measurable.comp (hf n)).aemeasurable))
  have hu : Q.map (fun y i => x i y) = ProbabilityMeasure.pi (fun i => Q.map (x i)) :=
    tendsto_nhds_unique hj (hp.congr' (Eventually.of_forall fun n => (he n).symm))
  change iIndepFun x (Q : Measure Y)
  rw [iIndepFun_iff_map_fun_eq_pi_map (fun i => (hx' i).measurable.aemeasurable)]
  exact congrArg (fun m : ProbabilityMeasure (∀ i : I, E i) => m.toMeasure) hu

end

theorem independent_limit {k : ℕ → ℕ} {Q : ProbabilityMeasure (Family S)}
    (hQ : Tendsto (fun n => joint μ (k n) v α β d b h r S) atTop (𝓝 Q))
    (hr : 0 ≤ r) {ι : Type*} (G : ι → Set ↥S)
    (hd : Pairwise (fun i j => Disjoint (zones r (G i)) (zones r (G j)))) :
    iIndepFun (fun i => group (G i)) (Q : Measure (Family S)) := by
  classical
  let : ∀ i, Countable ↥(G i) := fun i => (G i).toFinite.countable
  refine independent_map_limit (P:=⟨iid μ,inferInstance⟩)
    (f:=fun n => copies (k n) v α β d b h r S) (fun _ => measurable_copies ..)
    hQ _ (fun _ => continuous_group _) ?_
  exact fun n => group_independent μ (k n) v α β d b h hr G hd

end LPP.StripLaw
