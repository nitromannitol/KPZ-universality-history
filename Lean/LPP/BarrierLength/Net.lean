module

public import LPP.BarrierLength.Close
public import LPP.BarrierLength.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The shifted finite-grid barrier test on p. 168 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

def star (δ : ℝ) := -r0 δ - 2*r0 δ*rho δ^2

def net (δ : ℝ) := grid (r0 δ) (δ^10)

def coarse (δ : ℝ) := Osc (wide δ) (4*r0 δ * rho δ^2) (eta δ)

def fine (δ : ℝ) := Osc (wide δ) (δ^10) (δ^3)

def keep (u v δ : ℝ) : Set Barriers :=
  {z | Apart δ (L u z) (U v z) ∧ coarse δ (L u z) ∧ coarse δ (U v z)}

def check (δ : ℝ) (l g : Curve) (c : ℝ) : Set Noise :=
  {w | c - B w (star δ) ∈ heights (net δ) l g (B w) (output δ w)}

def block (δ : ℝ) := Icc (-δ⁻¹) δ⁻¹

def reduced (W P Q : ProbabilityMeasure Curve) (ν τ A : ProbabilityMeasure Landscape.Field)
    (u v δ : ℝ) :=
  ∫⁻ z in keep u v δ, ∫⁻ c in block δ, WK W A (check δ (L u z) (U v z) c) ∂volume
    ∂pairLaw P Q ν τ

theorem closed_Osc (S : Set ℝ) (h z : ℝ) : IsClosed {f | Osc S h z f} := by
  simp only [Osc,ofPred_forall]
  exact isClosed_iInter fun _ => isClosed_iInter fun _ => isClosed_iInter fun _ =>
    isClosed_iInter fun _ => isClosed_iInter fun _ => isClosed_le (by fun_prop) continuous_const

theorem closed_Apart (δ : ℝ) : IsClosed {x : Curve × Curve | Apart δ x.1 x.2} := by
  simp only [Apart,ofPred_forall]
  exact isClosed_iInter fun _ => isClosed_iInter fun _ => isClosed_le continuous_const (by fun_prop)

theorem measurable_keep (u v δ : ℝ) : MeasurableSet (keep u v δ) :=
  ((closed_Apart _).measurableSet.preimage ((measurable_L u).prodMk (measurable_U v))).inter
    (((closed_Osc ..).measurableSet.preimage (measurable_L u)).inter
      ((closed_Osc ..).measurableSet.preimage (measurable_U v)))

theorem measurable_check (δ : ℝ) (l g : Curve) (c : ℝ) : MeasurableSet (check δ l g c) :=
  measurable_heights _ measurable_const measurable_const measurable_B (measurable_output _)
    (measurable_const.sub ((continuous_eval_const _).measurable.comp measurable_B))

theorem measurable_check_prob (W : ProbabilityMeasure Curve) (A : ProbabilityMeasure Landscape.Field)
    (u v δ : ℝ) :
    Measurable (fun y : Barriers × ℝ => WK W A (check δ (L u y.1) (U v y.1) y.2)) :=
  measurable_measure_prodMk_left (measurable_heights _
    ((measurable_L _).comp (measurable_fst.comp measurable_fst))
    ((measurable_U _).comp (measurable_fst.comp measurable_fst))
    (measurable_B.comp measurable_snd) ((measurable_output _).comp measurable_snd)
    ((measurable_snd.comp measurable_fst).sub
      ((continuous_eval_const _).measurable.comp (measurable_B.comp measurable_snd))))

theorem net_info :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, 0 ∈ net δ ∧ (net δ : Set ℝ) ⊆ J δ ∧
      ((net δ).card:ℝ) ≤ δ^(-12:ℝ) := by
  filter_upwards [radius_eventually,radius_small (by norm_num : (0:ℝ) < 2)
    (by norm_num : (0:ℝ) < 1/6) 1] with δ hd hr
  obtain ⟨hd,hd',h,_,_,_⟩ := hd
  have ht : 0 < δ^10 := by positivity
  rw [pow_one] at hr
  refine ⟨(grid_contains ..).2.2,grid_subset (zero_le_one.trans h) ht,
    (grid_card h ht (pow_le_one₀ hd.le hd')).trans ?_⟩
  rw [div_le_iff₀ ht,← Real.rpow_natCast,← Real.rpow_add hd]
  norm_num at hr ⊢
  linarith only [hr]

end LPP.BarrierLength

