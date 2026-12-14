module

public import LPP.EdgeTests.Pieces
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-! # Separating the two outer groups from the middle group -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family Coupled zones)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε u v : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

/-- The left and right cuts each have room for the half-radius
neighborhood used in the local change. -/
structure Cuts (r : ℝ) (x a b y : S) (u v : ℝ) : Prop where
  xu : (x:ℝ)+r/2 ≤ u
  ua : u ≤ (a:ℝ)-r/2
  bv : (b:ℝ)+r/2 ≤ v
  vy : v ≤ (y:ℝ)-r/2

theorem cuts_low (hw : Window r O x a b y) : Cuts r x a b y (x+r) (y-r) := by
  constructor <;> linarith only [hw.left,hw.right,hw.radius]

theorem cuts_high (hw : Window r O x a b y) : Cuts r x a b y (a-r) (b+r) := by
  constructor <;> linarith only [hw.left,hw.right,hw.radius]

private theorem separated {G H : Set ↥S}
    (hd : ∀ i ∈ G, ∀ j ∈ H, (i:ℝ)+r < (j:ℝ)-r) :
    Disjoint (zones r G) (zones r H) := by
  refine Set.disjoint_left.mpr ?_
  intro t ht ht'
  obtain ⟨i,hi,hi'⟩ := mem_iUnion₂.mp ht
  obtain ⟨j,hj,hj'⟩ := mem_iUnion₂.mp ht'
  exact (hd i hi j hj).not_ge (hj'.1.trans hi'.2)

def regions (r : ℝ) (O : Finset ↥S) (x y : S) (u v : ℝ) (i : Fin 3) :=
  piece (![x.val-r,v,u] i) (![u,y.val+r,v] i) (![{x},{y},(O:Set ↥S)] i)

@[fun_prop] theorem measurable_regions (r : ℝ) (O : Finset ↥S) (x y : S) (u v : ℝ)
    (i : Fin 3) : Measurable (regions r O x y u v i) := measurable_piece ..

theorem independent_regions (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q)
    (hw : Window r O x a b y) (hc : Cuts r x a b y u v) :
    iIndepFun (regions r O x y u v) (joint W Q) := by
  have hr := hw.radius
  have hab := (hw.inside a hw.start).2
  have huv : u ≤ v := by linarith only [hr,hab,hc.ua,hc.bv]
  have h₁ : Disjoint (zones r {x}) (zones r {y}) := by
    refine separated fun _ hi _ hj => ?_
    rw [mem_singleton_iff.mp hi,mem_singleton_iff.mp hj]
    linarith only [hr,hab,hw.left,hw.right]
  have h₂ : Disjoint (zones r {x}) (zones r (O:Set ↥S)) := by
    refine separated fun _ hi j hj => ?_
    rw [mem_singleton_iff.mp hi]
    linarith only [hr,hw.left,(hw.inside j hj).1]
  have h₃ : Disjoint (zones r (O:Set ↥S)) (zones r {y}) := by
    refine separated fun i hi _ hj => ?_
    rw [mem_singleton_iff.mp hj]
    linarith only [hr,hw.right,(hw.inside i hi).2]
  refine independent_pieces (l := ![x.val-r,v,u]) (t := ![u,y.val+r,v]) hW hQ
      ?intervals ?separate ![{x},{y},(O:Set ↥S)] ?groups
  case groups =>
    intro i j hij
    fin_cases i <;> fin_cases j <;> first
      | exact (hij rfl).elim
      | exact h₁
      | exact h₁.symm
      | exact h₂
      | exact h₂.symm
      | exact h₃
      | exact h₃.symm
  · intro i
    fin_cases i <;> simp <;> linarith only [hr,hc.xu,hc.vy,huv]
  · intro i j hij
    fin_cases i <;> fin_cases j <;> first
      | exact (hij rfl).elim
      | exact Or.inl le_rfl
      | exact Or.inr le_rfl
      | exact Or.inl huv
      | exact Or.inr huv

end LPP.EdgeTests
