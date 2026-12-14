module

public import LPP.TightGrid.Equicont
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Choosing the spatial and temporal tolerances for moving cuts -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b R θ ψ c B Y U δ η r : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a z a' z' k : Site} {t : ℤ}

/-- The fixed and short-path estimates will be applied in the window of radius 2R. -/
structure Budget (R θ ψ c B Y δ r η : ℝ) : Prop where
  large : 2 ≤ R
  spatial_exp : 0 < θ
  short_exp : 0 < ψ
  penalty : 0 < c
  fixed : 0 ≤ B
  lower : 0 ≤ Y
  tolerance : 0 < δ
  radius : r ∈ Ioc (0:ℝ) 1
  step : η ∈ Ioc (0:ℝ) r
  overlap : η ≤ 1/(4*R)
  space : B*(6*r)^θ ≤ δ/10
  small : B*η^ψ ≤ δ/10
  diameter : (δ/10+(B+B*(2*(2*R))^ψ))*η^ψ ≤ c*r
  connect : Y*η^(1/4:ℝ) ≤ δ/10

private theorem choose_small (B : ℝ) (hθ : 0 < θ) (hδ : 0 < δ) :
    ∃ u : ℝ, 0 < u ∧ ∀ y ∈ Ioc (0:ℝ) u, B*y^θ ≤ δ := by
  have hB : 0 < |B|+1 := by positivity
  refine ⟨(δ/(|B|+1))^(θ⁻¹),by positivity,?_⟩
  intro y hy
  have hy' := hy.1
  refine (mul_le_mul_of_nonneg_right ((le_abs_self B).trans (lt_add_one _).le)
    (by positivity : 0 ≤ y^θ)).trans ?_
  rw [mul_comm,← le_div_iff₀ hB]
  exact (Real.rpow_le_rpow hy'.le hy.2 hθ.le).trans_eq
    (Real.rpow_inv_rpow (by positivity) hθ.ne')

theorem budget_exists (hR : 2 ≤ R) (hθ : 0 < θ) (hψ : 0 < ψ) (hc : 0 < c)
    (hB : 0 ≤ B) (hY : 0 ≤ Y) (hδ : 0 < δ) :
    ∃ r η : ℝ, Budget R θ ψ c B Y δ r η := by
  have hd : 0 < δ/10 := by positivity
  obtain ⟨a,ha,fa⟩ := choose_small B hθ hd
  let r := min 1 (a/6)
  have hr : 0 < r := by unfold r; positivity
  obtain ⟨b,hb,fb⟩ := choose_small B hψ hd
  obtain ⟨x,hx,fx⟩ := choose_small (δ/10+(B+B*(2*(2*R))^ψ)) hψ (mul_pos hc hr)
  obtain ⟨y,hy,fy⟩ := choose_small Y (by norm_num : (0:ℝ) < 1/4) hd
  have hR' : 0 < R := by linarith
  let η := min (min r (1/(4*R))) (min b (min x y))
  have hη : 0 < η := by unfold η; positivity
  have h₁ : η ≤ min r (1/(4*R)) := min_le_left ..
  have h₂ : η ≤ min b (min x y) := min_le_right ..
  simp only [le_min_iff] at h₁ h₂
  refine ⟨r,η,hR,hθ,hψ,hc,hB,hY,hδ,⟨hr,min_le_left ..⟩,⟨hη,h₁.1⟩,h₁.2,
    fa _ ⟨by positivity,?_⟩,fb _ ⟨hη,h₂.1⟩,fx _ ⟨hη,h₂.2.1⟩,fy _ ⟨hη,h₂.2.2⟩⟩
  have : r ≤ a/6 := min_le_right ..
  linarith

end LPP.TightGrid
