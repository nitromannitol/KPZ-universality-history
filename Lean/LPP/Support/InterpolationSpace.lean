module

public import LPP.Support.InterpolationCost
public import LPP.Support.QuantileMax
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Ring

/-! # Spatial derivatives in the one-dimensional heat comparison -/

@[expose] public section
noncomputable section
open Set Filter Topology

namespace LPP.Support.Interpolation

/-- The logarithm of a heat evolution of a positive bounded function. -/
structure LogFlow (F : ℝ → ℝ → ℝ) : Prop where
  cont : Continuous (fun p : ℝ × ℝ => F p.1 p.2)
  bound : ∃ M : ℝ, 0 ≤ M ∧ ∀ t x, |F t x| ≤ M
  space : ∀ t, 0 < t → ∀ x, HasDerivAt (F t) (deriv (F t) x) x
  eqn : ∀ t, 0 < t → ∀ x, ∃ v : ℝ, HasDerivAt (deriv (F t)) v x ∧
      HasDerivAt (fun s => F s x) ((v + (deriv (F t) x)^2)/2) t

def gap (F G H : ℝ → ℝ → ℝ) (d t z y : ℝ) :=
  128*(G t z + H t y) - F t (2*z-y) - (1+t)*penalty d z y

variable {F G H : ℝ → ℝ → ℝ} {d t z y : ℝ}

theorem left_grad (hf : LogFlow F) (hg : LogFlow G) (ht : 0 < t)
    (hm : ∀ u, gap F G H d t u y ≤ gap F G H d t z y) :
    128*deriv (G t) z = 2*deriv (F t) (2*z-y) + 2*(1+t)*(z-y) + 2*(1+t)*d*z := by
  have hm' : IsLocalMax (fun u => gap F G H d t u y) z := Filter.Eventually.of_forall hm
  have h := hasDerivAt_id' z
  have hf' := HasDerivAt.comp z (hf.space t ht (2*z-y)) ((h.const_mul 2).sub_const y)
  have hg' := ((hg.space t ht z).add_const (H t y)).const_mul 128
  have hp := (((h.sub_const y).pow 2).add
    ((((h.pow 2).const_add 8).add_const (y^2)).const_mul d)).const_mul (1+t)
  have he := hm'.hasDerivAt_eq_zero ((hg'.sub hf').sub hp)
  norm_num at he
  linarith only [he]

theorem right_grad (hf : LogFlow F) (hh : LogFlow H) (ht : 0 < t)
    (hm : ∀ u, gap F G H d t z u ≤ gap F G H d t z y) :
    128*deriv (H t) y = -deriv (F t) (2*z-y) + -(2*(1+t)*(z-y)) + 2*(1+t)*d*y := by
  have hm' : IsLocalMax (fun u => gap F G H d t z u) y := Filter.Eventually.of_forall hm
  have h := hasDerivAt_id' y
  have hf' := HasDerivAt.comp y (hf.space t ht (2*z-y)) (h.const_sub (2*z))
  have hh' := ((hh.space t ht y).const_add (G t z)).const_mul 128
  have hp := (((h.const_sub z).pow 2).add
    (((h.pow 2).const_add (8+z^2)).const_mul d)).const_mul (1+t)
  have he := hm'.hasDerivAt_eq_zero ((hh'.sub hf').sub hp)
  norm_num at he
  linarith only [he]

/-- Translate both arguments by the same amount to avoid differentiating
the squared distance term. -/
theorem common_curvature (hf : LogFlow F) (hg : LogFlow G) (hh : LogFlow H) (ht : 0 < t)
    {f₂ g₂ h₂ : ℝ} (df : HasDerivAt (deriv (F t)) f₂ (2*z-y))
    (dg : HasDerivAt (deriv (G t)) g₂ z) (dh : HasDerivAt (deriv (H t)) h₂ y)
    (hm : ∀ v w, gap F G H d t v w ≤ gap F G H d t z y) :
    128*(g₂+h₂) - f₂ - 4*(1+t)*d ≤ 0 := by
  let A (u : ℝ) := 128*(G t (z+u) + H t (y+u)) - F t (2*z-y+u) -
    (1+t)*((z-y)^2 + d*(8+(z+u)^2+(y+u)^2))
  let B (u : ℝ) := 128*(deriv (G t) (z+u) + deriv (H t) (y+u)) -
    deriv (F t) (2*z-y+u) - (1+t)*(d*(2*(z+u)+2*(y+u)))
  have hmax : IsLocalMax A 0 := by
    refine Filter.Eventually.of_forall fun u => ?_
    have h := hm (z+u) (y+u)
    simpa only [A,gap,penalty,add_zero,show 2*(z+u)-(y+u) = 2*z-y+u by ring,
      show z+u-(y+u) = z-y by ring] using h
  have ha (u : ℝ) : HasDerivAt A (B u) u := by
    have h := hasDerivAt_id' u
    have h₁ := HasDerivAt.comp u (hg.space t ht (z+u)) (h.const_add z)
    have h₂' := HasDerivAt.comp u (hh.space t ht (y+u)) (h.const_add y)
    have h₃ := HasDerivAt.comp u (hf.space t ht (2*z-y+u)) (h.const_add (2*z-y))
    have hp := (((((((h.const_add z).pow 2).const_add 8).add
      ((h.const_add y).pow 2)).const_mul d).const_add ((z-y)^2)).const_mul (1+t))
    simpa only [A,B,Function.comp_def,mul_one,pow_one,Nat.cast_ofNat, Nat.reduceSub] using!
      ((((h₁.add h₂').const_mul 128).sub h₃).sub hp)
  have hb : HasDerivAt B (128*(g₂+h₂) - f₂ - 4*(1+t)*d) 0 := by
    have h := hasDerivAt_id' (0:ℝ)
    have h₁ := HasDerivAt.comp 0 (show HasDerivAt (deriv (G t)) g₂ (z+0) by simpa) (h.const_add z)
    have h₂' := HasDerivAt.comp 0 (show HasDerivAt (deriv (H t)) h₂ (y+0) by simpa) (h.const_add y)
    have h₃ := HasDerivAt.comp 0 (show HasDerivAt (deriv (F t)) f₂ (2*z-y+0) by simpa) (h.const_add (2*z-y))
    have hp := (((((h.const_add z).const_mul 2).add
      ((h.const_add y).const_mul 2)).const_mul d).const_mul (1+t))
    convert! ((((h₁.add h₂').const_mul 128).sub h₃).sub hp) using 1
    ring
  exact le_of_not_gt fun h => not_localMax_of_second_pos ha hb h hmax

end LPP.Support.Interpolation
