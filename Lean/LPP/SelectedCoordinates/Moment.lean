module

public import LPP.SelectedCoordinates.Interfaces
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Moment estimates for the translation error -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}

structure Moment (P : Measure State) (p : ℝ≥0∞) (f : State → ℝ) (K : ℝ) : Prop where
  nonneg : 0 ≤ K
  meas : Measurable f
  bound : eLpNorm f p P ≤ ENNReal.ofReal K

namespace Moment
variable {P : Measure State} {p q t : ℝ≥0∞} {f g : State → ℝ} {K L A : ℝ}

theorem mono (h : Moment P p f K) (he : K ≤ L) : Moment P p f L :=
  ⟨h.nonneg.trans he,h.meas,h.bound.trans (ENNReal.ofReal_le_ofReal he)⟩

theorem mem (h : Moment P p f K) : MemLp f p P :=
  h.bound.trans_lt ENNReal.ofReal_lt_top

theorem integrable (h : Moment P 1 f K) : Integrable f P :=
  memLp_one_iff_integrable.mp h.mem

theorem lower [IsProbabilityMeasure P] (h : Moment P p f K) (hq : q ≤ p) :
    Moment P q f K :=
  ⟨h.nonneg,h.meas,(eLpNorm_le_eLpNorm_of_exponent_le hq).trans h.bound⟩

theorem integral (h : Moment P 1 f K) : |∫ s, f s ∂P| ≤ K := by
  rw [← ENNReal.ofReal_le_ofReal_iff h.nonneg,← Real.eNorm_eq_ofReal_abs]
  exact (eNorm_integral_le_lintegral_eNorm _).trans
    ((eLpNorm_one_eq_lintegral_eNorm h.meas.aestronglyMeasurable).symm.trans_le h.bound)

theorem major (h : Moment P p f K) (hg : Measurable g) (hfg : ∀ s, |g s| ≤ f s) :
    Moment P p g K := by
  refine ⟨h.nonneg,hg,le_trans ?_ h.bound⟩
  exact eLpNorm_mono_real hg.aestronglyMeasurable fun s => by
    rw [Real.norm_eq_abs]
    exact hfg s

theorem absolute (h : Moment P p f K) : Moment P p (fun s => |f s|) K :=
  ⟨h.nonneg,by simpa [Real.norm_eq_abs] using h.meas.norm,
    by simpa [Real.norm_eq_abs] using (eLpNorm_norm f h.meas.aestronglyMeasurable).trans_le h.bound⟩

theorem scale (h : Moment P p f K) (hA : 0 ≤ A) :
    Moment P p (fun s => A * f s) (A*K) := by
  refine ⟨mul_nonneg hA h.nonneg,h.meas.const_mul _,?_⟩
  change eLpNorm (A • f) _ _ ≤ _
  rw [eLpNorm_const_smul,Real.eNorm_eq_ofReal_abs,abs_of_nonneg hA,ENNReal.ofReal_mul hA]
  exact mul_le_mul_right h.bound _

theorem add (h : Moment P p f K) (h' : Moment P p g L) (hp : 1 ≤ p) :
    Moment P p (fun s => f s + g s) (K+L) := by
  refine ⟨add_nonneg h.nonneg h'.nonneg,h.meas.add h'.meas,?_⟩
  rw [ENNReal.ofReal_add h.nonneg h'.nonneg]
  exact (eLpNorm_add_le hp).trans (add_le_add h.bound h'.bound)

theorem mul (h : Moment P p f K) (h' : Moment P q g L) (ht : 0 < t)
    [p.HolderTriple q t] : Moment P t (fun s => f s * g s) (K*L) := by
  refine ⟨mul_nonneg h.nonneg h'.nonneg,h.meas.mul h'.meas,?_⟩
  rw [ENNReal.ofReal_mul h.nonneg]
  exact (eLpNorm_smul_le_mul_eLpNorm_of_pos (p:=p) (q:=q) ht).trans
    (mul_le_mul' h.bound h'.bound)

theorem square (h : Moment P 4 f K) :
    Moment P 2 (fun s => f s ^ 2) (K^2) := by
  let : ENNReal.HolderTriple 4 4 2 := by
    constructor
    have he := congrArg ENNReal.ofReal (show (4:ℝ)⁻¹ + 4⁻¹ = 2⁻¹ by norm_num)
    rw [ENNReal.ofReal_add (by positivity) (by positivity),ENNReal.ofReal_inv_of_pos (by positivity),
      ENNReal.ofReal_inv_of_pos (by positivity)] at he
    simpa using he
  simpa only [sq] using h.mul h (by norm_num : (0:ℝ≥0∞) < 2)

theorem sum {S : Finset ι} {X : ι → State → ℝ} (hp : 1 ≤ p)
    (h : ∀ i ∈ S, Moment P p (X i) K) :
    Moment P p (fun s => ∑ i ∈ S, X i s) (S.card*K) := by
  by_cases hs : S.Nonempty
  · have hk : 0 ≤ K := (h _ hs.choose_spec).nonneg
    refine ⟨by positivity,Finset.measurable_fun_sum _ fun i hi => (h i hi).meas,?_⟩
    simp_rw [← Finset.sum_apply]
    refine (eLpNorm_sum_le hp).trans ((Finset.sum_le_sum fun i hi => (h i hi).bound).trans_eq ?_)
    rw [Finset.sum_const,nsmul_eq_mul,ENNReal.ofReal_mul (by positivity),ENNReal.ofReal_natCast]
  rw [Finset.not_nonempty_iff_eq_empty.mp hs]
  simp only [Finset.sum_empty,Finset.card_empty,Nat.cast_zero,zero_mul]
  exact ⟨le_rfl,measurable_const,by simp⟩

end Moment
end LPP.SelectedCoordinates
