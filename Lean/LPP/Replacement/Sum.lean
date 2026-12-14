module

public import LPP.Replacement.Step
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Summing the one-step errors without subtracting infinite integrals, p. 168 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Replacement
open Landscape Evolution ProfileMeasure Cylinder
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}

variable {F G : Curve → ℝ≥0∞} {u v δ t : ℝ}


/-- We use two inequalities to avoid any cancellation of extended reals. -/
def Close (x y e : ℝ≥0∞) : Prop := x ≤ y + e ∧ y ≤ x + e

theorem Close.trans {x y z a b : ℝ≥0∞} (h : Close x y a) (h' : Close y z b) :
    Close x z (a+b) := by
  constructor
  · exact h.1.trans ((add_le_add_left h'.1 a).trans_eq (by ac_rfl))
  exact h'.2.trans ((add_le_add_left h.2 b).trans_eq (by ac_rfl))

theorem sum_steps {Z : ℝ → ℝ → ℝ≥0∞} {ε : ℝ} (hε : 0 ≤ ε) (hδ : 0 ≤ δ)
    (hs : ∀ u v : ℝ, 0 ≤ u → 0 ≤ v → u + δ + v = t →
      Close (Z u (δ+v)) (Z (u+δ) v) (ENNReal.ofReal (ε*δ)))
    (n : ℕ) (hu : 0 ≤ u) (he : u+n*δ = t) :
    Close (Z u (n*δ)) (Z t 0) (ENNReal.ofReal (ε*(n*δ))) := by
  induction n generalizing u with
  | zero =>
    simp only [Nat.cast_zero,zero_mul,add_zero] at he
    simp [Close,he]
  | succ n ih =>
    push_cast at he ⊢
    have h₁ := hs u (n*δ) hu (by positivity) (by linarith)
    have h₂ := ih (add_nonneg hu hδ) (by linarith)
    rw [show ((n:ℝ)+1)*δ = δ + n*δ by ring,mul_add ε,ENNReal.ofReal_add
      (mul_nonneg hε hδ) (by positivity)]
    exact h₁.trans h₂

/-- The short-time error is o(δ), uniformly over admissible split times. -/
def Small (Z : ℝ → ℝ → ℝ≥0∞) (t : ℝ) :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ δ in 𝓝[>] (0:ℝ),
    ∀ u v : ℝ, 0 ≤ u → 0 ≤ v → u + δ + v = t →
      Close (Z u (δ+v)) (Z (u+δ) v) (ENNReal.ofReal (ε*δ))

theorem Small.eq {Z : ℝ → ℝ → ℝ≥0∞} (hs : Small Z t) (ht : 0 < t) :
    Z 0 t = Z t 0 := by
  have hd : Tendsto (fun n : ℕ => t/n) atTop (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.mpr
      ⟨tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop,by
        filter_upwards [eventually_gt_atTop 0] with n hn
        exact div_pos ht (by positivity)⟩
  have h₁ : ∀ᶠ ε in 𝓝[>] (0:ℝ), Close (Z 0 t) (Z t 0) (ENNReal.ofReal (ε*t)) := by
    filter_upwards [self_mem_nhdsWithin] with ε hε
    obtain ⟨n,hs',hn⟩ := ((hd.eventually (hs ε hε)).and (eventually_gt_atTop 0)).exists
    have he : (n:ℝ)*(t/n) = t := mul_div_cancel₀ _ (by positivity)
    have hsum := sum_steps (le_of_lt hε) (by positivity : 0 ≤ t/(n:ℝ)) hs' n
      (le_refl 0) (by rw [zero_add,he])
    rwa [he] at hsum
  have h₂ : Tendsto (fun ε => ENNReal.ofReal (ε*t)) (𝓝[>] (0:ℝ)) (𝓝 0) := by
    simpa only [Function.comp_def,id_eq,zero_mul,ENNReal.ofReal_zero] using
      (ENNReal.continuous_ofReal.tendsto _).comp
        ((show Tendsto id (𝓝[>] (0:ℝ)) (𝓝 0) from nhdsWithin_le_nhds).mul_const t)
  have ha (x : ℝ≥0∞) : Tendsto (fun ε => x + ENNReal.ofReal (ε*t))
      (𝓝[>] (0:ℝ)) (𝓝 x) := by simpa using h₂.const_add x
  exact le_antisymm (ge_of_tendsto (ha _) (h₁.mono fun _ h => h.1))
    (ge_of_tendsto (ha _) (h₁.mono fun _ h => h.2))

end LPP.Replacement
