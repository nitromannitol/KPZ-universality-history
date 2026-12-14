module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.List.Nodup
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.ConditionallyCompleteLattice.Finset

/-!
# Walks from marked vertices in the finite graph on p. 61

The edge relation is kept abstract. Symmetry is only needed to compare
the two orientations of a zero-length edge. A walk records its terminal
vertex in the type, so extension by an adjacent edge is immediate.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Density

variable {ι : Type*}

/-- A walk from the set M of marked vertices, possibly with repeated vertices. -/
inductive CutoffPath (A : ι → ι → Prop) (M : Set ι) : ι → Type _ where
  | mark {v : ι} (hv : v ∈ M) : CutoffPath A M v
  | step {u v : ι} (p : CutoffPath A M u) (e : A u v) : CutoffPath A M v

namespace CutoffPath

variable {A : ι → ι → Prop} {M : Set ι} {u v : ι} {len len' : ι → ι → ℝ} {δ : ℝ}

def length : {v : ι} → CutoffPath A M v → ℕ
  | _, .mark _ => 0
  | _, .step p _ => p.length + 1

/-- The final vertex comes first. This order makes deletion of a terminal
loop a truncation of the walk at a previously visited vertex. -/
def vertices : {v : ι} → CutoffPath A M v → List ι
  | v, .mark _ => [v]
  | v, .step p _ => v :: p.vertices

def Simple (p : CutoffPath A M v) : Prop := p.vertices.Nodup

def cost : {v : ι} → CutoffPath A M v → (ι → ι → ℝ) → ℝ
  | _, .mark _, _ => 0
  | v, .step (u := u) p _, len => p.cost len + len u v

/-- Each edge has length strictly below one. This is the second exclusion
on p. 61 when restricted to simple paths of the prescribed length. -/
def Light : {v : ι} → CutoffPath A M v → (ι → ι → ℝ) → Prop
  | _, .mark _, _ => True
  | v, .step (u := u) p _, len => p.Light len ∧ len u v < 1

@[simp] theorem vertices_length (p : CutoffPath A M v) : p.vertices.length = p.length + 1 := by
  induction p with
  | mark => simp [vertices,length]
  | step p e ih => simp [vertices,length,ih]

@[simp] theorem simple_step (p : CutoffPath A M u) (e : A u v) :
    (p.step e).Simple ↔ v ∉ p.vertices ∧ p.Simple := by
  simp only [Simple,vertices,List.nodup_cons]

theorem cost_nonneg (p : CutoffPath A M v) (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y) :
    0 ≤ p.cost len := by
  induction p with
  | mark => exact le_rfl
  | step p e ih => exact add_nonneg ih (hn e)

theorem light_of_cost_lt_one (p : CutoffPath A M v)
    (hn : ∀ ⦃x y⦄, A x y → 0 ≤ len x y) (h : p.cost len < 1) : p.Light len := by
  induction p with
  | mark => trivial
  | step p e ih =>
    rw [cost] at h
    exact ⟨ih ((le_add_of_nonneg_right (hn e)).trans_lt h),
      (le_add_of_nonneg_left (p.cost_nonneg hn)).trans_lt h⟩

theorem cost_lipschitz (p : CutoffPath A M v)
    (h : ∀ ⦃x y⦄, A x y → |len x y - len' x y| ≤ δ) :
    |p.cost len - p.cost len'| ≤ (p.length:ℝ)*δ := by
  induction p with
  | mark => simp [cost,length]
  | step p e ih =>
    rw [cost,cost,length,add_sub_add_comm,Nat.cast_add,Nat.cast_one,add_mul,one_mul]
    exact (abs_add_le _ _).trans (add_le_add ih (h e))

/-- Finiteness uses only the finite vertex set, with no choice of a
decidable adjacency relation or an enumeration of paths. -/
theorem finite_le [Finite ι] (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (v : ι) :
    {p : CutoffPath A M v | p.length ≤ R}.Finite := by
  induction R generalizing v with
  | zero =>
    apply Set.Subsingleton.finite
    intro p hp q hq
    cases p <;> cases q <;> simp [length] at hp hq ⊢
  | succ R ih =>
    have h := Set.finite_iUnion (fun u : ι => Set.finite_iUnion (fun e : A u v =>
      (ih u).image (fun p => p.step e)))
    refine ((ih v).union h).subset ?_
    intro p hp
    cases p with
    | mark hv => exact Or.inl (by simp [length])
    | @step u _ p e =>
      exact Or.inr (Set.mem_iUnion.mpr ⟨u,Set.mem_iUnion.mpr ⟨e,p,
        Nat.le_of_succ_le_succ hp,rfl⟩⟩)

end CutoffPath

/-- Graph distance from some marked vertex is at most R. -/
def InCutoffBall (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (v : ι) : Prop :=
  ∃ p : CutoffPath A M v, p.length ≤ R

/-- Complement of the second exclusion on p. 61. -/
def NoLightPath (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (len : ι → ι → ℝ) : Prop :=
  ∀ ⦃v⦄ (p : CutoffPath A M v), p.length = R → p.Simple → ¬p.Light len

end LPP.Density
