module

public import LPP.Routes.Side
import Mathlib.Tactic.Linarith

/-! # A geometric obstruction to crossing and exiting, p. 107 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Routes.Plan.Spatial
open Layer LocalKernel Connection BlockDensity RewardTubes

variable {p : Plan} {zmin L σ d q F : ℝ} {j : ℕ} {i k : ℤ} {ω : ArrayEnv}

theorem diam_exit (h : p.Spatial zmin L) (_hσ : |σ| = 1)
    (hi : i ∈ p.input σ j) {b : Site} {π : Path (site i (p.stop j)) b}
    (hπ : ¬ Stays (p.link σ j) π) : p.g/2 ≤ diam p.v p.W π := by
  by_contra! hd
  apply hπ
  intro a ha
  rw [link,tube,mem_ofPred_eq,linkOrigin,x_origin _ _ _ h.width]
  have h₁ := (abs_sub_le _ _ _).trans
    (add_le_add (abs_sub_le_diam p.v p.c p.W π ha π.visits_start) (h.input_half hi))
  linarith only [h₁,hd]

theorem diam_cross (h : p.Spatial zmin L) (hσ : |σ| = 1)
    (hi : i ∈ p.input σ j) (hk : k ∈ p.output (-σ) j)
    (π : Path (site i (p.stop j)) (site k (p.start (j+1)))) :
    p.g/2 ≤ diam p.v p.W π := by
  refine h.diam_exit hσ hi ?_
  intro hπ
  exact Set.disjoint_left.mp (h.link_disjoint hσ j) (hπ π.visits_end)
    (h.output_link (by rwa [abs_neg]) hk)

theorem escape (h : p.Spatial zmin L) (hσ : |σ| = 1) (hj : j < p.N)
    (hbad : ∀ {a b : Site} (π : Path a b), layer a = p.stop j →
      layer b = p.start (j+1) → |x p.v p.c p.W a| ≤ L+p.g/2 → p.g/2 ≤ diam p.v p.W π →
      π.centeredArrival ω d q < -3*F) :
    (p.side σ j).Escape (p.stop j) (p.start (j+1)) d q F ω := by
  intro i hi k _ π hπ
  exact hbad π (layer_site ..) (layer_site ..) (h.input_abs hσ hj.le hi)
    (h.diam_exit hσ hi hπ)

end LPP.Routes.Plan.Spatial
