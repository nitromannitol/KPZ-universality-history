module

public import LPP.Walk.Line
public import LPP.Ancestors.Score
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Excluding an exit on a short backward stationary path, p. 117 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory Layer LowerTail Directional Contact Slab
open Real (log)
open Stationary Ancestors
open scoped Classical

abbrev environment (σ : State) := halfTurn 0 (weights σ)
abbrev velocity (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) := fraction (ρ μ p)
abbrev coord (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {U : ℤ}
    (hU : 0 < U) (c : ℝ) := x (velocity μ p) c (width μ p hU)

/-- Normalized modulus on the larger window in (7.5). -/
def Modulus (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {U : ℤ}
    (hU : 0 < U) (l : ℤ) (c R η Y : ℝ) (σ : State) :=
  ∀ a, inWindow (velocity μ p) c (width μ p hU) R l U a →
    ∀ z, inWindow (velocity μ p) c (width μ p hU) R l U z →
      |Z μ p (costScale μ p hU) z σ - Z μ p (costScale μ p hU) a σ| ≤
        Y*(delta (velocity μ p) c (width μ p hU) U a z)^η

def retreat (σ : State) (a : Site) : Trace := fun t => (back σ a t).1

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c X Y d θ η R r G : ℝ}
    {l U s t : ℤ} {hU : 0 < U} {σ : State} {a : Site}

theorem retreat_vertex (σ : State) (ht : t ≤ layer a) :
    vertex (retreat σ a) t = back σ a t := by
  exact (show site (back σ a t).1 t = back σ a t by
    simpa only [layer_back σ ht] using site_layer (back σ a t))

theorem retreat_station (hs : ∀ w, Update w σ) (ht : t ≤ layer a) :
    ∃ π : Path (back σ a t) a,
      π.arrival (environment σ) = increment σ (-a) (-(back σ a t)) ∧
      EqOn (station π) (retreat σ a) (Icc t (layer a)) := by
  obtain ⟨π,hπ,hv⟩ := back_path hs a t ht
  refine ⟨π,hπ,?_⟩
  intro i hi
  have h := hv _ (visits_station π ((layer_back σ ht).trans_le hi.1) hi.2)
  rw [layer_site] at h
  exact congrArg Prod.fst h

theorem retreat_valid (hs : ∀ w, Update w σ) (ht : t ≤ layer a) :
    Valid none t (layer a) (retreat σ a) := by
  obtain ⟨π,_,he⟩ := retreat_station hs ht
  have h := station_valid π
  rw [layer_back σ ht] at h
  exact h.congr he

theorem retreat_step (hs : ∀ w, Update w σ) (ht : t+1 ≤ layer a)
    (hv : |velocity μ p| ≤ 1) (hw : 1 ≤ (width μ p hU:ℝ)) (c : ℝ) :
    |coord μ p hU c (back σ a t)-coord μ p hU c (back σ a (t+1))| ≤ 2 := by
  have he := step_x ((retreat_valid hs (by omega : t ≤ layer a)).sub le_rfl ht)
    hv c (zero_lt_one.trans_le hw)
  rw [retreat_vertex σ (by omega : t ≤ layer a),retreat_vertex σ ht] at he
  exact he.trans (div_le_self (by norm_num) hw)

theorem back_delta (σ : State) (ht : t ≤ layer a) (v c W : ℝ) (U : ℤ) :
    delta v c W U (back σ a t) a =
      ((layer a:ℝ)-t)/U + |x v c W (back σ a t)-x v c W a| := by
  rw [delta,layer_back σ ht,abs_of_nonneg (sub_nonneg.mpr (Int.cast_le.mpr ht)),abs_sub_comm]

theorem retreat_upper (hs : ∀ w, Update w σ) (hθ : 0 < θ)
    (hd : 0 < d) (hX : 0 ≤ X)
    (hu : Upper μ p hU l c θ d X (environment σ))
    (hl : l ≤ t) (ht : t < layer a) (ha : layer a ≤ l+U)
    (hτ : ((layer a:ℝ)-t)/U ≤ r) :
    Z μ p (costScale μ p hU) a σ - Z μ p (costScale μ p hU) (back σ a t) σ ≤
      X * log (2+|coord μ p hU c a|) -
      d*(r^θ)⁻¹ * |coord μ p hU c (back σ a t)-coord μ p hU c a| := by
  obtain ⟨π,hπ,_⟩ := retreat_station hs ht.le
  have hb := layer_back σ ht.le
  have hh := hu π (by rwa [hb]) ha (by rwa [hb]) a (Or.inr rfl)
  rw [← arrival_Z hπ]
  simp only [hb,Int.cast_sub] at hh
  have ht' : 0 < (layer a:ℝ)-t := sub_pos.mpr (Int.cast_lt.mpr ht)
  have hU' : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have h₁ : (((layer a:ℝ)-t)/U)^θ ≤ 1 := Real.rpow_le_one (by positivity)
    ((div_le_one hU').mpr (by exact_mod_cast (show layer a-t ≤ U by omega))) hθ.le
  have h₂ : (r^θ)⁻¹ ≤ ((U:ℝ)/((layer a:ℝ)-t))^θ := by
    rw [← inv_div,Real.inv_rpow (by positivity),← one_div,← one_div]
    exact one_div_le_one_div_of_le (by positivity) (Real.rpow_le_rpow (by positivity) hτ hθ.le)
  exact hh.trans (sub_le_sub
    (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hX h₁) (log_pos _).le)
    (mul_le_mul (mul_le_mul_of_nonneg_left h₂ hd.le)
      (abs_sub_le_diam _ c _ π π.visits_start π.visits_end) (abs_nonneg _) (by positivity)))

end LPP.Walk
