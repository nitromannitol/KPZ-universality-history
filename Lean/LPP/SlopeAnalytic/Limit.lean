module

public import LPP.SlopeAnalytic.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Exponential convergence of the two-slope transform -/

@[expose] public section
noncomputable section
open Set Filter
open scoped Topology

namespace LPP.SlopeAnalytic

variable {Jr : ℝ → ℂ → ℂ → ℂ} {r₀ ε C c : ℝ}

/-- Unit steps suffice since each comparison holds through double the radius. -/
private theorem chain {f : ℝ → ℂ} (hr₀ : 1 ≤ r₀) (hC : 0 < C) (hc : 0 < c)
    (h : ∀ r ≥ r₀, ∀ s ∈ Icc r (2*r), ‖f r - f s‖ ≤ C * Real.exp (-c*r))
    {r s : ℝ} (hr : r₀ ≤ r) (hs : r ≤ s) :
    ‖f r - f s‖ ≤ constant C c * Real.exp (-c*r) := by
  have hK := constant_pos hC hc
  have he : C + constant C c * Real.exp (-c) = constant C c := by
    have hv : 0 < 1 - Real.exp (-c) :=
      sub_pos.mpr (Real.exp_lt_one_iff.mpr (neg_neg_of_pos hc))
    have hb : constant C c * (1 - Real.exp (-c)) = C := div_mul_cancel₀ _ hv.ne'
    linarith
  obtain ⟨n, hn⟩ := exists_nat_gt (s-r)
  induction n generalizing r with
  | zero => simp only [Nat.cast_zero] at hn; linarith
  | succ n ih =>
    by_cases hs' : s ≤ r + 1
    · exact (h r hr s ⟨hs, by linarith⟩).trans (mul_le_mul_of_nonneg_right
        (show C ≤ constant C c by
          calc C ≤ C + constant C c * Real.exp (-c) := le_add_of_nonneg_right (by positivity)
               _ = _ := he) (Real.exp_pos _).le)
    push_cast at hn
    calc
      _ ≤ ‖f r - f (r + 1)‖ + ‖f (r+1) - f s‖ := by
        simpa only [dist_eq_norm] using dist_triangle (f r) (f (r+1)) (f s)
      _ ≤ C * Real.exp (-c*r) + constant C c * Real.exp (-c*(r+1)) :=
        add_le_add (h r hr _ ⟨by linarith, by linarith⟩)
          (ih (r := r+1) (by linarith) (by linarith) (by linarith))
      _ = (C + constant C c * Real.exp (-c)) * Real.exp (-c*r) := by
        rw [mul_add, mul_one, Real.exp_add]
        ring
      _ = _ := by rw [he]

def limit (Jr : ℝ → ℂ → ℂ → ℂ) (p q : ℂ) : ℂ := limUnder atTop (fun r => Jr r p q)

private theorem error_zero (C : ℝ) (hc : 0 < c) :
    Tendsto (fun r : ℝ => constant C c * Real.exp (-c*r)) atTop (𝓝 0) := by
  simpa only [neg_mul,mul_zero,Function.comp_def,id_eq] using
    (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hc)).const_mul
      (constant C c)

namespace Estimates

variable (h : Estimates Jr r₀ ε C c) (hr₀ : 1 ≤ r₀) (hC : 0 < C) (hc : 0 < c)
include h hr₀ hC hc

theorem tendsto {p q : ℂ} (hp : ‖p‖ < ε) (hq : ‖q‖ < ε) :
    Tendsto (fun r => Jr r p q) atTop (𝓝 (limit Jr p q)) := by
  apply CauchySeq.tendsto_limUnder
  refine Metric.cauchySeq_iff'.mpr fun δ hδ => ?_
  obtain ⟨r,hr,ht⟩ := ((eventually_ge_atTop r₀).and
    ((error_zero C hc).eventually (gt_mem_nhds hδ))).exists
  refine ⟨r, fun s hs => ?_⟩
  rw [dist_comm, dist_eq_norm]
  exact (chain (f := fun t => Jr t p q) hr₀ hC hc
    (fun u hu v hv => h.step u hu v hv p q hp hq) hr hs).trans_lt ht

theorem error {r : ℝ} (hr : r₀ ≤ r) {p q : ℂ} (hp : ‖p‖ < ε) (hq : ‖q‖ < ε) :
    ‖Jr r p q - limit Jr p q‖ ≤ constant C c * Real.exp (-c*r) := by
  refine le_of_tendsto (tendsto_const_nhds.sub (h.tendsto hr₀ hC hc hp hq)).norm ?_
  filter_upwards [eventually_ge_atTop r] with s hs
  exact chain (f := fun t => Jr t p q) hr₀ hC hc
    (fun u hu v hv => h.step u hu v hv p q hp hq) hr hs

theorem uniform_left {q : ℂ} (hq : ‖q‖ < ε) :
    TendstoUniformlyOn (fun r p => Jr r p q) (limit Jr · q) atTop (Metric.ball 0 ε) := by
  refine Metric.tendstoUniformlyOn_iff.mpr fun δ hδ => ?_
  filter_upwards [eventually_ge_atTop r₀,
    (error_zero C hc).eventually (gt_mem_nhds hδ)] with r hr ht
  intro p hp
  rw [dist_comm, dist_eq_norm]
  exact (h.error hr₀ hC hc hr (mem_ball_zero_iff.mp hp) hq).trans_lt ht

theorem uniform_right {p : ℂ} (hp : ‖p‖ < ε) :
    TendstoUniformlyOn (fun r => Jr r p) (limit Jr p) atTop (Metric.ball 0 ε) := by
  refine Metric.tendstoUniformlyOn_iff.mpr fun δ hδ => ?_
  filter_upwards [eventually_ge_atTop r₀,
    (error_zero C hc).eventually (gt_mem_nhds hδ)] with r hr ht
  intro q hq
  rw [dist_comm, dist_eq_norm]
  exact (h.error hr₀ hC hc hr hp (mem_ball_zero_iff.mp hq)).trans_lt ht

end Estimates
end LPP.SlopeAnalytic
