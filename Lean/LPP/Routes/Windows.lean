module

public import LPP.Routes.Centers
public import LPP.Routes.Time
import Mathlib.Tactic.Linarith

/-! # Input and output windows on the connections, pp. 105–106 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Routes.Plan
open LocalKernel RewardTubes Layer

variable {p : Plan} {zmin L σ : ℝ} {a : Site} {j : ℕ} {i k : ℤ}

theorem mem_input (hW : 0 < p.W) : i ∈ p.input σ j ↔
    |x p.v p.c p.W (site i (p.stop j)) - σ*p.z j| ≤ 2*p.α := by
  rw [input,mem_band hW,linkOrigin,tube,mem_ofPred_eq,x_origin _ _ _ hW]

theorem mem_output (hW : 0 < p.W) : k ∈ p.output σ j ↔
    |x p.v p.c p.W (site k (p.start (j+1))) - σ*p.z (j+1)| ≤ 2*p.α := by
  rw [output,mem_band hW,linkOrigin,tube,mem_ofPred_eq,x_origin _ _ _ hW]

namespace Spatial

theorem input_ne (h : p.Spatial zmin L) (σ : ℝ) (j : ℕ) : (p.input σ j).Nonempty := by
  refine ⟨line p.v (p.linkOrigin σ j) (p.stop j),(mem_band h.width).mpr ?_⟩
  exact (line_x _ _ h.width _).trans (h.rounding.trans (by linarith only [h.alpha_pos]))

theorem output_ne (h : p.Spatial zmin L) (σ : ℝ) (j : ℕ) : (p.output σ j).Nonempty := by
  refine ⟨line p.v (p.linkOrigin σ (j+1)) (p.start (j+1)),(mem_band h.width).mpr ?_⟩
  exact (line_x _ _ h.width _).trans (h.rounding.trans (by linarith only [h.alpha_pos]))

theorem rounded_window (h : p.Spatial zmin L) (ha : a ∈ p.reward σ j) :
    |x p.v p.c p.W a - σ*p.z j| ≤ 2*p.α := by
  change |x p.v (p.rewardOrigin σ j) p.W a| ≤ p.α at ha
  rw [rewardOrigin,x_origin _ _ _ h.width] at ha
  rw [two_mul]
  exact (abs_sub_le _ _ _).trans ((add_le_add ha
    ((rounded_error p.v p.c h.width _ _).trans h.rounding)))

theorem reward_input (h : p.Spatial zmin L) (ha : a ∈ p.reward σ j)
    (ht : layer a = p.stop j) : a.1 ∈ p.input σ j := by
  rw [mem_input h.width,← ht,site_layer]
  exact h.rounded_window ha

theorem reward_output (h : p.Spatial zmin L) (ha : a ∈ p.reward σ (j+1))
    (ht : layer a = p.start (j+1)) : a.1 ∈ p.output σ j := by
  rw [mem_output h.width,← ht,site_layer]
  exact h.rounded_window ha

theorem input_half (h : p.Spatial zmin L) (hi : i ∈ p.input σ j) :
    |x p.v p.c p.W (site i (p.stop j)) - σ*p.z j| ≤ p.g/2 :=
  ((mem_input h.width).mp hi).trans h.alpha_le

theorem output_half (h : p.Spatial zmin L) (hσ : |σ| = 1) (hk : k ∈ p.output σ j) :
    |x p.v p.c p.W (site k (p.start (j+1))) - σ*p.z j| ≤ p.g/2 :=
  (abs_sub_le _ (σ*p.z (j+1)) _).trans
    ((add_le_add ((mem_output h.width).mp hk) (h.distance hσ j)).trans h.drift)

theorem input_link (h : p.Spatial zmin L) (hi : i ∈ p.input σ j) :
    site i (p.stop j) ∈ p.link σ j := by
  rw [link,tube,mem_ofPred_eq,linkOrigin,x_origin _ _ _ h.width]
  exact (h.input_half hi).trans (half_le_self h.radius.le)

theorem output_link (h : p.Spatial zmin L) (hσ : |σ| = 1) (hk : k ∈ p.output σ j) :
    site k (p.start (j+1)) ∈ p.link σ j := by
  rw [link,tube,mem_ofPred_eq,linkOrigin,x_origin _ _ _ h.width]
  exact (h.output_half hσ hk).trans (half_le_self h.radius.le)

theorem input_abs (h : p.Spatial zmin L) (hσ : |σ| = 1) (hj : j ≤ p.N)
    (hi : i ∈ p.input σ j) : |x p.v p.c p.W (site i (p.stop j))| ≤ L+p.g/2 := by
  have hu := (h.abs_center hσ j).le.trans (h.z_max hj)
  exact sub_le_iff_le_add'.mp ((abs_sub_abs_le_abs_sub ..).trans
    (h.input_half hi)) |>.trans (add_le_add_left hu _)

end Spatial
end LPP.Routes.Plan
