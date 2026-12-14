module

public import LPP.ProfileRate.Basic
public import LPP.Directional.BracketCross
import Mathlib.Tactic.Linarith

/-! # Monotonicity of the entire layer increment on common weights -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ReportRatio
open Profile Stationary Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R ρ C v c A B d : ℝ}

open Directional
variable {w : ℝ} {s : Realization μ w} {r : Realization μ v}

theorem contact_of_realization (hμ : ConditionB μ) (r : Realization μ v) :
    v ∈ simplexContacts μ (Shape.slope μ r.p) := by
  rw [r.slope_eq]
  exact deriv_contact hμ r.interior ((simplex_regular hμ).1 v r.interior)

theorem direction_order (hμ : ConditionB μ) (r : Realization μ v) (s : Realization μ w)
    (hd : deriv (simplex μ) v < deriv (simplex μ) w) : w ≤ v := by
  have hr := contact_of_realization hμ r
  have hs := contact_of_realization hμ s
  rw [r.slope_eq] at hr
  rw [s.slope_eq] at hs
  have h₁ := (intercept_max hμ (deriv (simplex μ) v)).2 ⟨w,hs.1,rfl⟩
  have h₂ := (intercept_max hμ (deriv (simplex μ) w)).2 ⟨v,hr.1,rfl⟩
  by_contra! hv
  linarith only [hr.2,hs.2,h₁,h₂,mul_pos (sub_pos.mpr hd) (sub_pos.mpr hv)]

def target (v : ℝ) (n : ℕ) : Site := site ⌊(n:ℝ)*v⌋₊ n

theorem target_tendsto (hμ : ConditionB μ) (r : Realization μ v) :
    Tendsto (target v) atTop (contactFilter μ r.p) := by
  refine tendsto_inf.mpr ⟨tendsto_comap_iff.mpr ?_,tendsto_comap_iff.mpr ?_⟩
  · simpa [Function.comp_def,target] using (tendsto_natCast_atTop_atTop (R:=ℤ))
  refine Tendsto.mono_right ?_ (nhds_le_nhdsSet (contact_of_realization hμ r))
  simpa [Function.comp_def,stepFraction,target,site,layer] using floor_ratio r.interior.1.le

theorem target_northwest (h : w ≤ v) (n : ℕ) : Northwest (target w n) (target v n) := by
  have hl : ⌊(n:ℝ)*w⌋₊ ≤ ⌊(n:ℝ)*v⌋₊ :=
    Nat.floor_mono (mul_le_mul_of_nonneg_left h (Nat.cast_nonneg _))
  simp [Northwest,target,site,hl]
  omega

theorem B_mono (hμ : ConditionB μ) (r : Realization μ v) (s : Realization μ w)
    (hd : deriv (simplex μ) v < deriv (simplex μ) w) {x y : Site} (hxy : Northwest x y) :
    ∀ᵐ ω ∂iid μ, r.B ω x y ≤ s.B ω x y := by
  have ht := target_tendsto hμ r
  have hu := target_tendsto hμ s
  filter_upwards [r.represents.2.2.1,s.represents.2.2.1] with ω hr hs
  refine le_of_tendsto_of_tendsto ((hr x y).comp ht) ((hs x y).comp hu) ?_
  filter_upwards [ht.eventually (eventually_reachable hμ r.label_gt x),
    hu.eventually (eventually_reachable hμ s.label_gt y)] with n hx hy
  exact passage_difference_antitone ω hxy (target_northwest (direction_order hμ r s hd) n) hx hy

def common (r : Realization μ v) (k : ℕ) (ω : Site → ℝ) : ℝ :=
  r.B ω (-(site k 0)) 0 - deriv (simplex μ) v*k

theorem law_common (r : Realization μ v) (k : ℕ) :
    IdentDistrib (common r k) (Z (deriv (simplex μ) v) k) (iid μ) (r.ν : Measure State) := by
  have he := (identDistrib_B_increment r.law r.represents (-(site k 0)) 0).comp
    (measurable_id.sub_const (deriv (simplex μ) v*k))
  have h : (fun σ => increment σ (-(site k 0)) 0 - deriv (simplex μ) v*k) =
      Z (deriv (simplex μ) v) k := by
    funext σ
    simp [Z,H]
  rw [← h]
  exact he

end LPP.ReportRatio
