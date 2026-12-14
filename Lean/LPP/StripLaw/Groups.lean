module

public import LPP.StripLaw.Resample
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Independence of groups with disjoint strips, p. 149 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StripLaw

open Landscape TightGrid LimitCut

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b h r y : ℝ}
  {N : ℕ} {S : Finset ℝ}

def zones (r : ℝ) (G : Set ↥S) : Set ℝ :=
  ⋃ y ∈ G, Icc ((y:ℝ)-r) ((y:ℝ)+r)

def keys (N : ℕ) (v β h r : ℝ) (G : Set ↥S) : Set Site :=
  ⋃ y ∈ G, range (key N v β h r (some y))

def group (G : Set ↥S) (M : Family S) : (↥G → Landscape.Field) :=
  fun y => M (some y.val)

theorem continuous_group (G : Set ↥S) : Continuous (group G) :=
  continuous_pi fun _ => continuous_apply _

private theorem overlap {y z : S} {a : Site}
    (hr : 0 ≤ r) (he : source N v β h r (some y) a = source N v β h r (some z) a) :
    ∃ x : ℝ, x ∈ Icc ((y:ℝ)-r) ((y:ℝ)+r) ∧ x ∈ Icc ((z:ℝ)-r) ((z:ℝ)+r) := by
  by_cases hy : a ∈ strip N v β h r y
  · have hz : a ∈ strip N v β h r z := by
      by_contra hn
      simp [source,hy,hn] at he
    change |pos N v β a / h^(2/3:ℝ) - y| ≤ r at hy
    change |pos N v β a / h^(2/3:ℝ) - z| ≤ r at hz
    refine ⟨pos N v β a / h^(2/3:ℝ),?_,?_⟩
    · obtain ⟨h₁,h₂⟩ := abs_le.mp hy
      exact ⟨by linarith only [h₁],by linarith only [h₂]⟩
    obtain ⟨h₁,h₂⟩ := abs_le.mp hz
    exact ⟨by linarith only [h₁],by linarith only [h₂]⟩
  have hyz : y = z := by
    by_cases hz : a ∈ strip N v β h r z
    · simp [source,hy,hz] at he
    simpa only [source,ite_eq_right hy,ite_eq_right hz,Option.some.injEq] using he
  subst z
  exact ⟨y,⟨sub_le_self _ hr,le_add_of_nonneg_right hr⟩,
    ⟨sub_le_self _ hr,le_add_of_nonneg_right hr⟩⟩

theorem keys_disjoint {G H : Set ↥S} (hr : 0 ≤ r)
    (hd : Disjoint (zones r G) (zones r H)) :
    Disjoint (keys N v β h r G) (keys N v β h r H) := by
  refine disjoint_left.mpr ?_
  intro w hw hw'
  obtain ⟨y,hy,a,rfl⟩ := mem_iUnion₂.mp hw
  obtain ⟨z,hz,b,hb⟩ := mem_iUnion₂.mp hw'
  have he := (address S).injective hb
  have hb' : b = a := congrArg Prod.snd he
  subst b
  obtain ⟨x,h₁,h₂⟩ := overlap hr (congrArg Prod.fst he)
  exact disjoint_left.mp hd (mem_iUnion₂.mpr ⟨y,hy,h₂⟩) (mem_iUnion₂.mpr ⟨z,hz,h₁⟩)

theorem group_independent {ι : Type*} (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (N : ℕ) (v α β d b h : ℝ) (hr : 0 ≤ r) (G : ι → Set ↥S)
    (hd : Pairwise (fun i j => Disjoint (zones r (G i)) (zones r (G j)))) :
    iIndepFun (fun i => group (G i) ∘ copies N v α β d b h r S) (iid μ) := by
  refine FieldIndep.independent_of_reads (fun i => keys N v β h r (G i))
    (fun _ _ h => keys_disjoint hr (hd h)) _
    (fun i => (continuous_group _).measurable.comp (measurable_copies ..)) ?_
  intro i ω η he
  funext y
  unfold Function.comp group copies
  refine congrArg (interpolant N v α β d b) (funext fun a => ?_)
  exact he (mem_iUnion₂.mpr ⟨y.val,y.property,a,rfl⟩)

end LPP.StripLaw
