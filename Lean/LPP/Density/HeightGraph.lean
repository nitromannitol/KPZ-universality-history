module

public import LPP.Density.PerturbWeights

/-! # Finite geometry and stable events for the local comparison, pp. 60–62 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.Density

/-- A finite piece of the space-time lattice with two marked sites.
The second coordinate is time. -/
structure HeightGraph (ι : Type*) where
  pos : ι → ℤ × ℤ
  inj : Function.Injective pos
  i : ι
  j : ι
  ne : i ≠ j
  next : (pos j).1 = (pos i).1 + 1
  same : (pos i).2 = (pos j).2
  adj : ι → ι → Prop
  symm : ∀ ⦃u v⦄, adj u v → adj v u
  step : ∀ ⦃u v⦄, adj u v → |(pos u).1-(pos v).1| ≤ 2 ∧ |(pos u).2-(pos v).2| ≤ 1

variable {ι : Type*}

namespace HeightGraph

variable (g : HeightGraph ι)

def time (k : ι) : ℤ := (g.pos k).2

def marks : Set ι := {g.i,g.j}

theorem marked : ∀ k ∈ g.marks,
    |(g.pos k).1-(g.pos g.i).1| ≤ 1 ∧ |(g.pos k).2-(g.pos g.i).2| ≤ 1 := by
  rintro k (hk | hk)
  · simp [show k = g.i from hk]
  · simp [show k = g.j from hk,g.next,g.same]

theorem adj_dist {u v : ι} (e : g.adj u v) :
    |(g.pos u).1-(g.pos v).1| ≤ 2 ∧ |(g.pos u).2-(g.pos v).2| ≤ 2 :=
  ⟨(g.step e).1,(g.step e).2.trans (by decide)⟩

def SameOrder (y y' : ι → ℝ) : Prop :=
  ∀ ⦃u v⦄, g.adj u v → g.time u = g.time v → (y' u ≤ y' v ↔ y u ≤ y v)

def Stable (E : Set (ι → ℝ)) : Prop :=
  ∀ ⦃y y'⦄, g.SameOrder y y' → y ∈ E → y' ∈ E

/-- In the first variable layer the maximum comes from a fixed lower
boundary. Everywhere else it comes from two adjacent predecessors. -/
def Parents (base : ι → (ι → ℝ) → ℝ) (k : ι) : Prop :=
  ∃ u v, g.adj k u ∧ g.adj k v ∧ g.adj u v ∧
    g.time k = g.time u + 1 ∧ g.time k = g.time v + 1 ∧
    ∀ y, base k y = max (y u) (y v)

structure Valid (R : ℕ) (base : ι → (ι → ℝ) → ℝ) : Prop where
  equal : ∀ y, base g.i y = base g.j y
  layers : ∀ k, g.Parents base k ∨
    (¬ InCutoffBall g.adj g.marks (R+1) k ∧ ∀ y y', base k y = base k y')

variable {g} {R : ℕ} {base : ι → (ι → ℝ) → ℝ}

theorem Parents.common {k : ι} (hp : g.Parents base k) {y y' : ι → ℝ}
    (ho : g.SameOrder y y') :
    ∃ v, g.adj k v ∧ g.time k = g.time v + 1 ∧ base k y = y v ∧ base k y' = y' v := by
  obtain ⟨u,v,hu,hv,he,tu,tv,h⟩ := hp
  rcases le_total (y u) (y v) with hl | hl
  · exact ⟨v,hv,tv,(h y).trans (max_eq_right hl),(h y').trans (max_eq_right
      ((ho he (by omega)).mpr hl))⟩
  · exact ⟨u,hu,tu,(h y).trans (max_eq_left hl),(h y').trans (max_eq_left
      ((ho (g.symm he) (by omega)).mpr hl))⟩

namespace Valid

variable (hb : g.Valid R base)
include hb

theorem measurable (k : ι) : Measurable (base k) := by
  rcases hb.layers k with ⟨u,v,_,_,_,_,_,h⟩ | ⟨_,h⟩
  · rw [funext h]
    exact (measurable_pi_apply u).max (measurable_pi_apply v)
  · rw [show base k = fun _ => base k 0 from funext fun y => h y 0]
    exact measurable_const

theorem earlier (k : ι) (y z : ι → ℝ)
    (hy : ∀ j, g.time j < g.time k → y j = z j) : base k y = base k z := by
  rcases hb.layers k with ⟨u,v,_,_,_,hu,hv,h⟩ | ⟨_,h⟩
  · rw [h,h,hy u (by omega),hy v (by omega)]
  · exact h y z

theorem near {k : ι} (hk : InCutoffBall g.adj g.marks (R+1) k) : g.Parents base k :=
  (hb.layers k).resolve_right fun h => h.1 hk

end Valid
end HeightGraph
end LPP.Density
