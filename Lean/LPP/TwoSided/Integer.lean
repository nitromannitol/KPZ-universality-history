module

public import LPP.TwoSided.Grouped
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Independence of disjoint Brownian increments on a grid -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

variable {ι : Type*} [Fintype ι]

private theorem finite_grid (h : IsBrownian ν) (hL : 0 < L) (a b : ι → Index n)
    (ha : ∀ i, (a i).val ≤ (b i).val)
    (hd : Pairwise (fun i j => (b i).val ≤ (a j).val ∨ (b j).val ≤ (a i).val)) :
    iIndepFun (fun i w => grid L n w (b i) - grid L n w (a i))
      (ν : Measure C(ℝ,ℝ)) := by
  let S (i : ι) := edges n (a i).val (b i).val
  have hs : Pairwise (fun i j => Disjoint (S i) (S j)) := by
    intro i j h
    refine Finset.disjoint_left.mpr (fun p hi hj => ?_)
    obtain ⟨h₁,h₂⟩ := mem_edges.mp hi
    obtain ⟨h₃,h₄⟩ := mem_edges.mp hj
    rcases hd h with h'|h' <;> omega
  let F := fun i (z : Index n → ℝ) => z (b i) - z (a i)
  have hm (i : ι) : Measurable (F i) := by unfold F; fun_prop
  have hi : iIndepFun (fun i => F i ∘ walk L n) (normal (Edge n)) := by
    have hi := (grouped_indep S hs).comp
      (fun i (z : S i → ℝ) => (∑ j, z j)/Real.sqrt L) (by intro; fun_prop)
    convert hi using 1
    funext i x
    simp only [Function.comp_apply,F,walk,← sub_div,W_sub n (ha i)]
    exact congrArg (fun u => u / Real.sqrt L) (Finset.sum_attach (S i) x).symm

  have he (i : ι) : (ν : Measure C(ℝ,ℝ)).map (F i ∘ grid L n) =
      (normal (Edge n)).map (F i ∘ walk L n) := by
    rw [← Measure.map_map (hm i) (measurable_grid ..),h hL n,
      Measure.map_map (hm i) (measurable_walk ..)]
  have hjoint : Measurable (fun z i => F i z) := Measurable.of_eval hm
  change iIndepFun (fun i => F i ∘ grid L n) _
  rw [iIndepFun_iff_map_fun_eq_pi_map
    (fun i => ((hm i).comp (measurable_grid ..)).aemeasurable)]
  simp_rw [he]
  refine Eq.trans ?_ (hi.map_fun_eq_pi_map
    (fun i => ((hm i).comp (measurable_walk ..)).aemeasurable))
  change (ν : Measure C(ℝ,ℝ)).map ((fun z i => F i z) ∘ grid L n) = _
  rw [← Measure.map_map hjoint (measurable_grid ..),h hL n,
    Measure.map_map hjoint (measurable_walk ..)]
  rfl

theorem IsBrownian.integer_increments (h : IsBrownian ν) (hL : 0 < L) (a b : ι → ℤ)
    (ha : ∀ i, a i ≤ b i) (hd : Pairwise (fun i j => b i ≤ a j ∨ b j ≤ a i)) :
    iIndepFun (fun i (w : C(ℝ,ℝ)) => w (b i/L) - w (a i/L)) (ν : Measure C(ℝ,ℝ)) := by
  let B (i : ι) := max (a i).natAbs (b i).natAbs
  let n := Finset.univ.sup B
  have hh (i : ι) : B i ≤ n := Finset.le_sup (f:=B) (Finset.mem_univ i)
  let u (i : ι) : Index n := ⟨a i,Finset.mem_Icc.mpr (by
    have h' := hh i
    unfold B at h'
    omega)⟩
  let v (i : ι) : Index n := ⟨b i,Finset.mem_Icc.mpr (by
    have h' := hh i
    unfold B at h'
    omega)⟩
  exact finite_grid h hL u v ha hd

end LPP.TwoSided
