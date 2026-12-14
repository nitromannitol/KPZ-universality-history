module

public import LPP.Density.PerturbEdges
public import LPP.Density.PerturbScale
public import LPP.Density.EdgeLength
public import LPP.Density.Marked
import Mathlib.Tactic.Linarith

/-!
# The effect of the actual perturbation on one parent edge, p. 62

Take the difference of the child and its original maximizing parent.
For a zero-length edge the two cutoffs agree. On a positive edge the
displacement of the difference is bounded by both relevant scales.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density

variable {R : ℕ} {τ c₀ U a : ℝ}

namespace PerturbScale

variable (hs : PerturbScale τ c₀ U R)
include hs

theorem mesh_pos : 0 < (R:ℝ)^(-5:ℝ) := by
  have := hs.R_pos
  positivity

theorem τ_pos : 0 < τ := (mul_pos (by norm_num) hs.mesh_pos).trans_le hs.mesh

theorem addition_lt : c₀*(R:ℝ)^(-9:ℝ)/8 < τ := by
  have h₁ : (1:ℝ) ≤ R := by exact_mod_cast hs.R_pos
  have h₂ := le_mul_of_one_le_right hs.θ_mem.1.le h₁
  linarith only [hs.move_gap, h₂, hs.θ_mem.1]

end PerturbScale

variable {ι : Type*} [Fintype ι] {A : ι → ι → Prop} {M : Set ι}
  {len : (ι → ℝ) → ι → ι → ℝ} {z u v : ι} {anchor y : ι → ℝ}

namespace Retained

variable (h : Retained A M R len z anchor y)
include h

/-- Outside the enlarged ball neither endpoint of the edge can move. -/
theorem unchanged_edge (e : A u v) (hu : ¬ InCutoffBall A M (R+1) u) (θ : ℝ) :
    let y' := y + perturb A M R len z anchor θ y
    y' u - y' v = y u - y v := by
  have hu' : ¬ InCutoffBall A M R u := by
    rintro ⟨p,hp⟩
    exact hu ⟨p,hp.trans (Nat.le_succ _)⟩
  have hv' : ¬ InCutoffBall A M R v := by
    rintro ⟨p,hp⟩
    exact hu ⟨p.step (h.adj_symm e),Nat.succ_le_succ hp⟩
  simp only [Pi.add_apply, perturb_eq_zero hu', perturb_eq_zero hv', add_zero]

variable (hs : PerturbScale τ c₀ U R)
include hs

/-- At a marked child, a zero-length edge uses the full compression
factor. The positive-edge estimate holds for any exceptional mesh. -/
theorem marked_change {E : Set ℝ} (e : A u v) (hu : u ∈ M)
    (hl : len y u v = parentLen τ ((R:ℝ)^(-5:ℝ)) E (y u-y v))
    (ha : anchor u - anchor v = a)
    (hw : y u-y v ∈ Ioo (0:ℝ) (1 + c₀*(R:ℝ)^(-9:ℝ)/8)) :
    let θ := c₀*(R:ℝ)^(-9:ℝ)
    let y' := y + perturb A M R len z anchor θ y
    y' u-y' v ∈ Icc (τ/2) (1-τ/2) ∨ y' u-y' v = (1-θ)*(y u-y v) + θ*a := by
  dsimp only
  rcases (h.nonneg y e).eq_or_lt with he | hp
  · right
    have heq := h.edge_eq e he.symm (c₀*(R:ℝ)^(-9:ℝ))
    dsimp only at heq
    rwa [χ_mark (h.nonneg y) R hu, mul_one, ha] at heq
  · left
    have hmid := (parentLen_pos_imp hs.τ_pos hs.mesh_pos hs.addition_lt
      hw (hp.trans_eq hl)).1
    have hmove := abs_le.mp ((h.move_le hs.θ_mem.1.le u v).trans hs.move_gap.le)
    constructor <;> linarith only [hmid.1,hmid.2,hmove]

/-- The density alternatives for an unmarked child. In fact the argument
also works at a marked child if its original weight lies in (0,1). -/
theorem unmarked_change {μ : Measure ℝ} (e : A u v)
    (hl : len y u v = parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y u-y v))
    (ha : anchor u - anchor v = a) (hw : y u-y v ∈ Ioo (0:ℝ) 1) :
    let θ := c₀*(R:ℝ)^(-9:ℝ)
    let y' := y + perturb A M R len z anchor θ y
    (y u-y v ∈ Icc τ (1-τ) ∧ y u-y v ∉ badMesh μ τ R ∧
      |(y' u-y' v) - (y u-y v)| ≤ (R:ℝ)^(-5:ℝ)) ∨
      ∃ r ∈ Icc (0:ℝ) θ, y' u-y' v = (1-r)*(y u-y v) + r*a := by
  dsimp only
  rcases (h.nonneg y e).eq_or_lt with he | hp
  · right
    refine ⟨_,⟨mul_nonneg hs.θ_mem.1.le (χ_nonneg A M R (len y) u),
      mul_le_of_le_one_right hs.θ_mem.1.le (χ_le_one (h.nonneg y) M R u)⟩, ?_⟩
    rw [← ha]
    exact h.edge_eq e he.symm _
  · left
    have hw₀ : y u-y v ∈ Ioo (0:ℝ) (1+0) := by simpa using hw
    obtain ⟨hw',hg⟩ := parentLen_pos_imp hs.τ_pos hs.mesh_pos hs.τ_pos hw₀ (hp.trans_eq hl)
    exact ⟨hw',hg,(h.move_le hs.θ_mem.1.le u v).trans hs.move_mesh.le⟩

theorem unmarked_f₀ {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
    (ha : 0 < a) (hF : cdf μ a = Real.exp (-(R:ℝ)))
    (e : A u v)
    (hl : len y u v = parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y u-y v))
    (he : anchor u - anchor v = a) (hw : a ≤ y u-y v) :
    let θ := c₀*(R:ℝ)^(-9:ℝ)
    let y' := y + perturb A M R len z anchor θ y
    Real.exp (-((R:ℝ)^(-3:ℝ) + θ*R)) * f₀ μ (y u-y v) ≤ f₀ μ (y' u-y' v) := by
  dsimp only
  by_cases hv : y u-y v ∈ Ioo (0:ℝ) 1
  · exact f₀_unmarked hμ hs.τ_pos hs.mesh_pos hs.mesh (by positivity) ha hF
      (Nat.cast_nonneg _) hs.θ_mem.1.le (hs.θ_mem.2.trans_lt (by norm_num)) hw hv.2
      (h.unmarked_change hs e hl he hv)
  · rw [f₀_zero hv, mul_zero]
    exact f₀_nonneg hμ _

end Retained

end LPP.Density
