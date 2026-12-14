module

public import LPP.Landscape.Regularity
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # The deterministic growth prediction and the scaling identities in §1.4 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Landscape
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}

/-- Replacing the passage time by the shape and subtracting the initial
height at the terminal station leaves a maximum over m = j − i. -/
def growth (f : ℝ → ℝ) (d : ℝ) (n : ℕ) :=
  sSup ((fun m : ℕ => f ((m:ℝ)/n) - d*((m:ℝ)/n)) '' Iic n)

theorem growth_term (f : ℝ → ℝ) (d : ℝ) (j : ℤ) (m n : ℕ) (hn : 0 < n) :
    (d*((j:ℝ)-m) + n*f ((m:ℝ)/n) - d*j)/n = f ((m:ℝ)/n) - d*((m:ℝ)/n) := by
  field_simp
  ring

theorem growth_limit (hμ : ConditionB μ) (d : ℝ) :
    Tendsto (growth (simplex μ) d) atTop (𝓝 (intercept (simplex μ) d)) := by
  have hm := intercept_max hμ d
  obtain ⟨x,hx,he⟩ := hm.1
  let m (n : ℕ) := ⌊(n:ℝ)*x⌋₊
  have hmn (n : ℕ) : m n ≤ n := by
    have hn : (0:ℝ) ≤ n := by positivity
    exact_mod_cast (Nat.floor_le (mul_nonneg hn hx.1)).trans (mul_le_of_le_one_right hn hx.2)
  have hmem {n k : ℕ} (h : k ≤ n) : (k:ℝ)/n ∈ Icc (0:ℝ) 1 := by
    by_cases hn : n = 0
    · simp [hn]
    exact ⟨by positivity, (div_le_one (by positivity : 0 < (n:ℝ))).mpr (by exact_mod_cast h)⟩
  have hc : ContinuousOn (fun u => simplex μ u - d*u) (Icc 0 1) :=
    (continuousOn_simplex hμ).sub (continuousOn_const.mul continuousOn_id)
  have hl := (hc x hx).tendsto.comp (tendsto_nhdsWithin_iff.mpr
    ⟨floor_ratio hx.1,Eventually.of_forall (fun n => hmem (hmn n))⟩)
  change simplex μ x - d * x = intercept (simplex μ) d at he
  rw [he] at hl
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le hl tendsto_const_nhds ?_ ?_
  · intro n
    exact le_csSup ((finite_Iic n).image _).bddAbove ⟨m n,hmn n,rfl⟩
  · intro n
    refine csSup_le (nonempty_Iic.image _) ?_
    rintro _ ⟨k,hk,rfl⟩
    exact hm.2 ⟨(k:ℝ)/n,hmem hk,rfl⟩

/-- The predicted height coefficient Γ and the equilibrium variance
after rescaling follow from the proved curvature formula. -/
theorem growth_constants (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) :
    let d := deriv (simplex μ) v
    let b := intercept (simplex μ)
    let D := ReportRatio.D μ d
    let l := curvature μ v
    deriv b d = -v ∧ deriv (deriv b) d = 1/l ∧
      1/2 * |deriv (deriv b) d| * D^2 = alpha D l ^ 3 ∧
      beta D l * D / alpha D l ^ 2 = 2 := by
  have hD := ProfileRate.D_pos hμ (deriv (simplex μ) v)
  have hl := (shape_regular hμ).curvature_pos hv
  dsimp only
  rw [(Contact.hasDerivAt_intercept hμ _).deriv,Curvature.velocity_deriv_simplex hμ hv,
    inverse_curvature hμ hv,one_div,abs_of_pos (inv_pos.mpr hl),alpha_cube hD hl,
    beta_mul_D hD hl,mul_div_cancel_right₀ _ (pow_ne_zero 2 (alpha_pos hD hl).ne')]
  exact ⟨rfl,rfl,by ring,rfl⟩

end LPP.Landscape
