module

public import LPP.ReportRatio.Change
public import LPP.LowerTail.ScalesWidth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Bounding the density ratio at a successful fine level -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

namespace Model

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {g p : Grid}
    {A B : Set Report} {y : Report} {M ε : ℝ}

open LowerTail Shape
variable {c C L V p₀ : ℝ}

/-- Equation (9.7) divided by the ordinary mass certificate. -/
theorem Y_upper (hg : g.Valid) (hc : 0 < c) (hV : 0 < V)
    (ha : ENNReal.ofReal c * ENNReal.ofReal (x.ℓ/V) ≤ (x.pair g y).1) :
    0 < (x.pair g y).1 ∧ x.Y g y ≤ (g.Λ:ℝ)*g.T*g.W/8*V/c := by
  have hl := x.hℓ
  have hT : (0:ℝ) < g.T := by exact_mod_cast hg.time
  have hs : (0:ℝ) < g.Λ := by exact_mod_cast (show 0 < g.Λ by have := hg.mesh; omega)
  have ha' := ENNReal.toReal_mono (x.fst_ne_top g y) ha
  rw [ENNReal.toReal_mul,ENNReal.toReal_ofReal hc.le,
      ENNReal.toReal_ofReal (by positivity)] at ha'
  have hb := ENNReal.toReal_mono ENNReal.ofReal_ne_top (x.snd_le hg y)
  rw [ENNReal.toReal_ofReal (by positivity)] at hb
  have hpos : 0 < (x.pair g y).1 := lt_of_lt_of_le (by positivity) ha
  refine ⟨hpos,(div_le_iff₀ (ENNReal.toReal_pos hpos.ne' (x.fst_ne_top g y))).mpr ?_⟩
  refine hb.trans (le_trans ?_ (mul_le_mul_of_nonneg_left ha' (by positivity)))
  exact le_of_eq (by field_simp)

theorem cubic (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (hL : 0 < L) (hc : 0 < c) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Model μ), p₀ ≤ x.r.p →
      ∀ {g : Grid} (hg : g.Valid), (g.Λ:ℝ) ≤ L →
        g.W = width μ x.r.p hg.time → ∀ {y : Report},
        ENNReal.ofReal c * ENNReal.ofReal (x.ℓ / costScale μ x.r.p hg.time) ≤ (x.pair g y).1 →
        0 < (x.pair g y).1 ∧ x.Y g y ≤ C * (g.T:ℝ)^3 := by
  obtain ⟨D,hD,hd⟩ := scales_linear hμ hp₀
  let R := |3 * price μ p₀| + 1
  have hR : 0 < R := by unfold R; positivity
  refine ⟨L*D/8*R/c,by positivity,?_⟩
  intro x hp g hg hΛ hw y ha
  have ht : (0:ℝ) < g.T := by exact_mod_cast hg.time
  have hw' : (g.W:ℝ) ≤ D*g.T := by rw [hw]; exact (hd x.r.p hp hg.time).2
  have hV := costScale_pos hμ (hp₀.trans_le hp) hg.time
  have hv : costScale μ x.r.p hg.time ≤ R*g.T :=
    (costScale_linear hμ hp₀ hp hg.time).trans
      (mul_le_mul_of_nonneg_right ((le_abs_self _).trans (le_add_of_nonneg_right zero_le_one)) ht.le)
  obtain ⟨hy,hy'⟩ := x.Y_upper hg hc hV ha
  refine ⟨hy,hy'.trans ?_⟩
  calc
    _ ≤ L*g.T*(D*g.T)/8*(R*g.T)/c := by
      exact div_le_div_of_nonneg_right (mul_le_mul (div_le_div_of_nonneg_right
        (mul_le_mul (mul_le_mul_of_nonneg_right hΛ ht.le) hw' (by positivity) (by positivity))
        (by norm_num)) hv hV.le (by positivity)) hc.le
    _ = _ := by ring

end Model
end LPP.ReportRatio
