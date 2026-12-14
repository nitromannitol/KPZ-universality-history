module

public import LPP.Routes.Windows
public import LPP.Connection.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Reading the connection windows in their own units, pp. 106–107 -/

@[expose] public section
noncomputable section

namespace LPP.Routes.Plan
open Layer LocalKernel RewardTubes Connection

def side (p : Plan) (σ : ℝ) (j : ℕ) : Side := ⟨p.input σ j,p.output σ j,p.link σ j⟩

variable {p : Plan} {zmin L σ u ν Q : ℝ} {i k : ℤ} {j : ℕ}

theorem Spatial.sites_disjoint (h : p.Spatial zmin L) (hσ : |σ| = 1) (j : ℕ) :
    Disjoint ((p.side σ j).sites (p.stop j) (p.start (j+1)))
      ((p.side (-σ) j).sites (p.stop j) (p.start (j+1))) :=
  (h.link_disjoint hσ j).mono Set.inter_subset_left Set.inter_subset_left

theorem scaled_distance (hW : 0 < p.W) (hu : 0 < u) (σ : ℝ) (j : ℕ) (z : ℝ) (a : Site) :
    |x p.v (p.linkOrigin σ j) u a - (z-σ*p.z j)*p.W/u| =
      |x p.v p.c p.W a-z| * p.W/u := by
  have he : x p.v (p.linkOrigin σ j) u a - (z-σ*p.z j)*p.W/u =
      (x p.v p.c p.W a-z)*p.W/u := by
    unfold x linkOrigin origin
    field_simp
    ring
  rw [he,abs_div,abs_mul,abs_of_pos hW,abs_of_pos hu]

theorem Spatial.fits (h : p.Spatial zmin L) (hσ : |σ| = 1) (j : ℕ) (hu : 0 < u)
    (hstep : L/p.N ≤ u/p.W) (hν : 2*p.α*p.W/u ≤ min 1 ν) (hQ : 2 ≤ Q) :
    (p.side σ j).Fits (p.stop j) (p.start (j+1)) p.v u Q ν := by
  let z := (σ*p.z (j+1)-σ*p.z j)*p.W/u
  have hz : |z| ≤ 1 := by
    unfold z
    rw [abs_div,abs_mul,abs_of_pos h.width,abs_of_pos hu]
    exact div_le_one_of_le₀ ((le_div_iff₀ h.width).mp ((h.distance hσ j).trans hstep)) hu.le
  have aux (a : Site) (x₀ : ℝ) (h₁ : |(x₀-σ*p.z j)*p.W/u| ≤ 1)
      (h₂ : |x p.v p.c p.W a-x₀| ≤ 2*p.α) :
      |x p.v (p.linkOrigin σ j) u a| ≤ Q ∧
      |x p.v (p.linkOrigin σ j) u a - (x₀-σ*p.z j)*p.W/u| ≤ ν := by
    have hh : |x p.v (p.linkOrigin σ j) u a - (x₀-σ*p.z j)*p.W/u| ≤ min 1 ν := by
      rw [scaled_distance h.width hu]
      exact (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right h₂ h.width.le) hu.le).trans hν
    have h₃ := (abs_sub_abs_le_abs_sub ..).trans (hh.trans (min_le_left ..))
    exact ⟨by linarith only [h₁,h₃,hQ],hh.trans (min_le_right ..)⟩
  refine ⟨h.input_ne σ j,h.output_ne σ j,p.linkOrigin σ j,
    (σ*p.z j-σ*p.z j)*p.W/u,z,?_,?_⟩
  · intro i hi
    exact aux _ _ (by simp) ((mem_input h.width).mp hi)
  intro k hk
  exact aux _ _ hz ((mem_output h.width).mp hk)

end LPP.Routes.Plan
