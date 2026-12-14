module

public import LPP.Truncated.Shift
public import LPP.Truncated.Decay
public import LPP.Truncated.Identity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Approximation by the restricted stationary maximum, p. 141 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Truncated
open Stationary Layer Shape Landscape LowerTail Contact NeighborWidth StartLaw
open Profile (H pinned Row Realization)
open GaussianMax (peak)
open RecoveryBox (Index)
open BlockDensity (ArrayEnv)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T j : ℤ} {a : ℕ} {s : State}
  {d e p r v R B C c z n : ℝ}

private theorem estimate {E D : ℝ} (hD : 0 < D) (hB : 0 < B) (hC : 0 < C)
    (hn : 1 ≤ n) (hr : 0 < r) (hrn : r^2*n = 1) (hT : (T:ℝ) ≤ B*n^2)
    (hE : E ∈ Icc (0:ℝ) (D/n^3 * (C*T))) {x : ℝ} (hx : |x| ≤ 1) (hp : |p| ≤ 2) :
    |r*E - p*r^2*x| ≤ (D*C*B+2)*r^2 := by
  have hn' := zero_lt_one.trans_le hn
  have hr' : r^2 ≤ 1 := (le_mul_of_one_le_right (sq_nonneg _) hn).trans_eq hrn
  have hr₁ : r ≤ 1 := by nlinarith only [hr']
  have he : E ≤ D*C*B*r^2 := by
    refine hE.2.trans ((mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hT hC.le)
      (by positivity : 0 ≤ D/n^3)).trans_eq ?_)
    rw [show r^2 = 1/n from (eq_div_iff hn'.ne').mpr hrn]
    field_simp
  rw [add_mul]
  refine (abs_sub ..).trans (add_le_add ?_ ?_)
  · rw [abs_of_nonneg (mul_nonneg hr.le hE.1)]
    exact (mul_le_of_le_one_left hE.1 hr₁).trans he
  rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg r)]
  exact (mul_le_of_le_one_right (by positivity) hx).trans (mul_le_mul_of_nonneg_right hp (sq_nonneg _))

theorem truncation (hμ : ConditionB μ) (hR : 0 ≤ R) (hC : 0 < C) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ n : ℝ in atTop,
    ∀ d : ℝ, |d| ≤ R → ∀ r : ℝ, 0 < r → r^2*n = 1 →
      let T := Slab.height μ (label μ d) n
      ∀ j : ℤ, |(j:ℝ)-velocity μ d*T| ≤ 1 → ∃ hf : Fits T j (radius n),
      ∀ p : ℝ, |p| ≤ 2 → ∀ {v} (law : Realization μ v), law.C ≤ C →
        deriv (simplex μ) v = d+r*p →
        |Br μ d r T p - r *
          (∫ ω, ∫ s, peak (offset μ d (d+r*p) hf ω) (fun i => Profile.Z (d+r*p) i s)
            ∂(law.ν : Measure State) ∂iid μ)| ≤ K*r^2 := by
  obtain ⟨B,M,hB,hM,hw⟩ := shifted_window hμ hR
  obtain ⟨D,hD,hd⟩ := discarded hμ (show 0 ≤ R+2 by positivity) hC hM
  let F := 2*C+(R+2)+2
  have hF : 0 < F := by unfold F; positivity
  have hb := zero_lt_one.trans_le hB
  refine ⟨D*F*B+2,by positivity,?_⟩
  filter_upwards [hw,hd,eventually_ge_atTop (1:ℝ)] with n hu hl hn d hds r hr hrn T j hj
  obtain ⟨ht,h⟩ := hu d hds r hr hrn
  obtain ⟨hf,hf'⟩ := h j hj
  refine ⟨hf,?_⟩
  intro p hp v law hcl he
  have hT : 0 < T := Slab.height_pos ..
  obtain ⟨h₁,h₂,h₃⟩ := hf' p hp
  obtain ⟨hi,h₀,hm⟩ := loss_mean hμ law hcl (he.symm ▸ h₁) d (d+r*p) hT hf
  have h₄ := hl law hcl (d+r*p) he h₁ hT h₂ j h₃
  change |Br μ d r T p - r * average law d (d+r*p) hf| ≤ _
  rw [exact_formula hμ law he hf hi]
  exact estimate hD hb hF hn hr hrn ht ⟨h₀,hm.trans
    (mul_le_mul_of_nonneg_right h₄ (mul_nonneg hF.le (Int.cast_pos.mpr hT).le))⟩ hj hp

end LPP.Truncated
