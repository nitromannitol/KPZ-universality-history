module

public import LPP.Priced.Law
public import Mathlib.Probability.Independence.Integration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A first-moment comparison with a symmetric random walk, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deficit
open ProbabilityTheory
open scoped Classical


variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {X Y : Ω → ℝ} {c : ℝ}

theorem abs_shift (hi : Integrable Y P) (he : (∫ ω, Y ω ∂P) = 0) (x : ℝ) :
    |x| ≤ ∫ ω, |Y ω+x| ∂P := by
  have h := abs_integral_le_integral_abs (μ:=P) (f:=fun ω => Y ω+x)
  rwa [integral_add hi (integrable_const x),integral_const,probReal_univ,one_smul,
    he,zero_add] at h

/-- At each step, adding an independent centered increment with first
absolute moment at least 2c dominates adding a fair choice of ±c for
every translate of the absolute value. -/
theorem shift_step (hc : 0 ≤ c) (hi : Integrable Y P) (he : (∫ ω, Y ω ∂P) = 0)
    (ha : 2*c ≤ ∫ ω, |Y ω| ∂P) (x : ℝ) :
    |x+c| + |x-c| ≤ 2*(∫ ω, |Y ω+x| ∂P) := by
  have hx := abs_shift hi he x
  have ht := integral_mono hi.abs (((hi.fun_add (integrable_const x)).abs).add
    (integrable_const |x|)) (fun ω => show |Y ω| ≤ |Y ω+x| + |x| by
      simpa using abs_sub (Y ω+x) x)
  simp only [Pi.add_apply] at ht
  rw [integral_add (hi.fun_add (integrable_const x)).abs (integrable_const |x|),
    integral_const,probReal_univ,one_smul] at ht
  rcases le_total 0 (x+c) with h | h <;> rcases le_total 0 (x-c) with k | k
  · rw [abs_of_nonneg h,abs_of_nonneg k]
    linarith only [hx,le_abs_self x]
  · rw [abs_of_nonneg h,abs_of_nonpos k]
    linarith only [ha,hx,ht]
  · rw [abs_of_nonpos h,abs_of_nonneg k]
    linarith only [hc,abs_nonneg x,hx]
  · rw [abs_of_nonpos h,abs_of_nonpos k]
    linarith only [hx,neg_le_abs x]

theorem independent_step (hc : 0 ≤ c) (hi : Integrable X P) (hj : Integrable Y P)
    (hx : Measurable X) (hy : Measurable Y) (hind : IndepFun X Y P)
    (he : (∫ ω, Y ω ∂P) = 0) (ha : 2*c ≤ ∫ ω, |Y ω| ∂P) (x : ℝ) :
    (∫ ω, |X ω + (x+c)| ∂P) + (∫ ω, |X ω + (x-c)| ∂P) ≤
      2*(∫ ω, |X ω+Y ω+x| ∂P) := by
  let f := fun z : ℝ × ℝ => |z.1 + z.2 + x|
  have hf : Measurable f := by unfold f; fun_prop
  have hmap : MeasurePreserving (fun ω => (X ω,Y ω)) P ((P.map X).prod (P.map Y)) :=
    ⟨hx.prodMk hy,hind.map_prod_eq_prod_map_map hx.aemeasurable hy.aemeasurable⟩
  have hfi : Integrable f ((P.map X).prod (P.map Y)) :=
    (hmap.integrable_comp hf.aestronglyMeasurable).mp
      (((hi.add hj).add (integrable_const x)).abs)
  have h := integral_map_of_stronglyMeasurable (μ:=P) hmap.measurable hf.stronglyMeasurable
  rw [hmap.map_eq,integral_prod _ hfi] at h
  have hk := hfi.integral_prod_left
  rw [integral_map hx.aemeasurable hk.aestronglyMeasurable] at h
  change _ ≤ 2*(∫ ω, f (X ω, Y ω) ∂P)
  rw [← h,← integral_const_mul,← integral_add (hi.fun_add (integrable_const _)).abs
    (hi.fun_add (integrable_const _)).abs]
  refine integral_mono (((hi.fun_add (integrable_const _)).abs).add
      (hi.fun_add (integrable_const _)).abs) ((hk.comp_measurable hx).const_mul 2) ?_
  intro ω
  dsimp only
  have hm : StronglyMeasurable (fun y => f (X ω,y)) :=
    (hf.comp (measurable_const.prodMk measurable_id)).stronglyMeasurable
  rw [integral_map_of_stronglyMeasurable hy hm]
  dsimp only [f]
  have ht := shift_step hc hj he ha (X ω+x)
  rw [add_assoc,add_sub_assoc] at ht
  simpa only [add_assoc,add_left_comm,add_comm] using ht

end LPP.Deficit
