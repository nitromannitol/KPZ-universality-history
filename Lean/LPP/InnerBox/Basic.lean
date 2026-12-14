module

public import LPP.Walk.Basic
public import LPP.Layer.Kernel
public import LPP.Layer.Basic

/-! # The auxiliary ordinary array and the two cuts of the inner interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox
open BlockDensity

/-- The two outer and two inner cuts use absolute layer coordinates. -/
structure Cuts where
  l : ℤ
  u : ℤ
  v : ℤ
  r : ℤ
  lu : l < u
  uv : u < v
  vr : v < r

/-- Communication for every pair in the unit windows. -/
def Reach (X : Site → ℝ) (s t : ℤ) : Prop :=
  ∀ a b : Site, layer a = s → layer b = t → |X a| ≤ 1 → |X b| ≤ 1 → a ≤ b

/-- Part (a) of the auxiliary event for a single interval. -/
def Inside (X : Site → ℝ) (s t : ℤ) (C : ℝ) (ω : ArrayEnv) : Prop :=
  ∀ a b : Site, layer a = s → layer b = t → |X a| ≤ 1 → |X b| ≤ 1 →
    ∀ π : Path a b, π.IsGeodesic ω → ∀ y, π.Visits y → |X y| ≤ C

/-- Part (b), including all pairs in either short end piece. -/
def Ends (X : Site → ℝ) (w : Cuts) (z : ℝ) (ω : ArrayEnv) : Prop :=
  ∀ a b : Site, layer a = w.l → layer b = w.r → |X a| ≤ 1 → |X b| ≤ 1 →
    ∀ π : Path a b, π.IsGeodesic ω → ∀ x y, π.Visits x → π.Visits y →
      (layer x ≤ w.u ∧ layer y ≤ w.u) ∨ (w.v ≤ layer x ∧ w.v ≤ layer y) →
      |X x-X y| < z/4

/-- Part (c) in a form invariant under subtraction of the plane. -/
def Flat (X : Site → ℝ) (s t : ℤ) (z : ℝ) (ω : ArrayEnv) : Prop :=
  ∀ a b x y : Site, layer a = s → layer b = s → layer x = t → layer y = t →
    |X a| ≤ 3*z → |X b| ≤ 3*z → |X x| ≤ 3*z → |X y| ≤ 3*z →
    ∀ (h₁ : a ≤ x) (h₂ : a ≤ y) (h₃ : b ≤ x) (h₄ : b ≤ y),
      arrival ω h₁ + arrival ω h₄ = arrival ω h₂ + arrival ω h₃

structure Auxiliary (X : Site → ℝ) (w : Cuts) (C z : ℝ) (ω : ArrayEnv) : Prop where
  full : Inside X w.l w.r C ω
  inner : Inside X w.u w.v C ω
  short : Ends X w z ω
  add : Flat X w.u w.v z ω
  reach : Reach X w.u w.v


private theorem geometric {a b : Site} (π : Path a b) (P : Prop) :
    MeasurableSet {ω | π.IsGeodesic ω → P} := by
  by_cases hp : P
  · simp [hp]
  · simp only [hp,imp_false]
    exact (measurableSet_isGeodesic π).compl

theorem measurableSet_inside (X : Site → ℝ) (s t : ℤ) (C : ℝ) :
    MeasurableSet {ω | Inside X s t C ω} := by
  simp only [Inside,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact geometric _ _

theorem measurableSet_ends (X : Site → ℝ) (w : Cuts) (z : ℝ) :
    MeasurableSet {ω | Ends X w z ω} := by
  simp only [Ends,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact geometric _ _

theorem measurableSet_flat (X : Site → ℝ) (s t : ℤ) (z : ℝ) :
    MeasurableSet {ω | Flat X s t z ω} := by
  simp only [Flat,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_eq_fun ((measurable_arrival _).add (measurable_arrival _))
    ((measurable_arrival _).add (measurable_arrival _))

theorem measurableSet_auxiliary (X : Site → ℝ) (w : Cuts) (C z : ℝ) :
    MeasurableSet {ω | Auxiliary X w C z ω} := by
  by_cases h : Reach X w.u w.v
  · have he : {ω | Auxiliary X w C z ω} = {ω | Inside X w.l w.r C ω} ∩
        {ω | Inside X w.u w.v C ω} ∩ {ω | Ends X w z ω} ∩ {ω | Flat X w.u w.v z ω} := by
      ext ω
      exact ⟨fun a => ⟨⟨⟨a.full,a.inner⟩,a.short⟩,a.add⟩,
        fun a => ⟨a.1.1.1,a.1.1.2,a.1.2,a.2,h⟩⟩
    rw [he]
    exact (((measurableSet_inside ..).inter (measurableSet_inside ..)).inter
      (measurableSet_ends ..)).inter (measurableSet_flat ..)
  · rw [show {ω | Auxiliary X w C z ω} = ∅ from
      eq_empty_of_forall_notMem fun _ hx => h (Auxiliary.reach hx)]
    exact MeasurableSet.empty

end LPP.InnerBox

