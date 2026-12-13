module

public import LPP.Vendor.Rhone.ExponentialMomentFromTail
public import Mathlib.MeasureTheory.Function.L2Space

/-!
# Drift energy and the second change of measure in Lemma 5.1

On pp. 64–65, `μ` denotes the conditional probability law, `p` the probability
of the conditioning event and `D` the terminal drift energy. The estimates below
are conditional on the tail bound on p. 64. The stochastic calculus giving this
bound, the terminal density formula and the stopped martingale estimates are
separate inputs. All constants correspond to the choice `s = 1/8`.
-/

@[expose] public section

open MeasureTheory Filter
open scoped Topology

namespace LPP.Support

variable {Ω : Type*} [MeasurableSpace Ω]

/-- The energy assumptions on p. 64, after almost sure finiteness. -/
structure EnergyTail (μ : Measure Ω) (D : Ω → ℝ) (p : ℝ) : Prop where
  positive : 0 < p
  measurable : Measurable D
  nonneg : ∀ᵐ x ∂μ, 0 ≤ D x
  bound : ∀ u : ℝ, 0 < u →
    μ.real {x | u < D x} ≤ p ^ (-(1 / 2 : ℝ)) * Real.exp (-(u / 8))

/-- The terminal density on p. 65 evaluated at energy `t`. -/
noncomputable def terminalWeight (p t : ℝ) : ℝ :=
  p ^ (1 / 8 : ℝ) * Real.exp ((1 / 8) * (1 - 1 / 8) * t / 2)

variable {μ : Measure Ω} [IsProbabilityMeasure μ] {D Z : Ω → ℝ} {p : ℝ}

/-- Proved. The same tail estimate includes the threshold itself. -/
theorem EnergyTail.bound_ge (h : EnergyTail μ D p) {u : ℝ} (hu : 0 < u) :
    μ.real {x | u ≤ D x} ≤ p ^ (-(1 / 2 : ℝ)) * Real.exp (-(u / 8)) := by
  have hc : Continuous (fun t : ℝ => p ^ (-(1 / 2 : ℝ)) * Real.exp (-(t / 8))) := by
    fun_prop
  apply ge_of_tendsto (hc.continuousWithinAt (x := u) (s := Set.Iio u)).tendsto
  filter_upwards [mem_nhdsWithin_of_mem_nhds (lt_mem_nhds hu), self_mem_nhdsWithin]
    with t ht htu
  exact (measureReal_mono (fun _ hx => lt_of_lt_of_le htu hx)).trans (h.bound t ht)

/-- Proved by integrating the exponential tail with the Rhone lemma. -/
theorem EnergyTail.exp_moment (h : EnergyTail μ D p) {b : ℝ} (hb : 0 < b) (hb' : b < 1 / 8) :
    Integrable (fun x => Real.exp (b * D x)) μ ∧
      (∫ x, Real.exp (b * D x) ∂μ) ≤ 1 + p ^ (-(1 / 2 : ℝ)) * b / (1 / 8 - b) := by
  apply Rhone.Probability.integrable_exp_mul_of_tail μ h.measurable h.nonneg hb hb'
    (Real.rpow_nonneg h.positive.le _)
  intro u hu
  rw [show (1 : ℝ) / 8 * u = u / 8 by ring]
  exact h.bound u hu

/-- Proved. The exponential moment required in Novikov's criterion has
exponent `s²/2 = 1/128`. -/
theorem EnergyTail.novikov_moment (h : EnergyTail μ D p) :
    Integrable (fun x => Real.exp (1 / 128 * D x)) μ ∧
      (∫ x, Real.exp (1 / 128 * D x) ∂μ) ≤ 1 + p ^ (-(1 / 2 : ℝ)) / 15 := by
  obtain ⟨hi, hb⟩ := h.exp_moment (b := 1 / 128) (by norm_num) (by norm_num)
  exact ⟨hi, hb.trans_eq (by ring)⟩

/-- Proved. Integration of the energy tail gives its first moment. -/
theorem EnergyTail.first_moment (h : EnergyTail μ D p) :
    Integrable D μ ∧ (∫ x, D x ∂μ) ≤ 8 * p ^ (-(1 / 2 : ℝ)) := by
  have hi : Integrable D μ := by
    apply (h.novikov_moment.1.const_mul 128).mono_nonneg h.measurable.aestronglyMeasurable
      h.nonneg
    exact .of_forall fun x => by linarith [Real.add_one_le_exp (1 / 128 * D x)]
  refine ⟨hi, ?_⟩
  rw [hi.integral_eq_integral_meas_lt h.nonneg]
  have ha : (-1 / 8 : ℝ) < 0 := by norm_num
  calc
    _ ≤ ∫ t in Set.Ioi (0 : ℝ), p ^ (-(1 / 2 : ℝ)) * Real.exp ((-1 / 8) * t) := by
      apply integral_mono_of_nonneg (.of_forall fun _ => measureReal_nonneg)
        ((integrableOn_exp_mul_Ioi ha 0).const_mul _)
      apply (ae_restrict_iff' measurableSet_Ioi).mpr
      refine .of_forall fun t ht => ?_
      dsimp only
      rw [show (-1 / 8 : ℝ) * t = -(t / 8) by ring]
      exact h.bound t ht
    _ = _ := by
      rw [integral_const_mul, integral_exp_mul_Ioi ha, mul_zero, Real.exp_zero]
      ring

/-- Proved. Squaring the density gives the energy exponent `s(1-s) = 7/64`. -/
theorem terminalWeight_sq (hp : 0 < p) (t : ℝ) :
    terminalWeight p t ^ 2 = p ^ (1 / 4 : ℝ) * Real.exp (7 / 64 * t) := by
  rw [terminalWeight, mul_pow, ← Real.rpow_mul_natCast hp.le, sq (Real.exp _), ← Real.exp_add]
  push_cast
  ring_nf

/-- Conditional on the terminal density identity on p. 65. -/
theorem EnergyTail.terminal_second_moment (h : EnergyTail μ D p)
    (hZ : Z =ᵐ[μ] fun x => terminalWeight p (D x)) :
    MemLp Z 2 μ ∧ (∫ x, Z x ^ 2 ∂μ) ≤
      p ^ (1 / 4 : ℝ) * (1 + 7 * p ^ (-(1 / 2 : ℝ))) := by
  obtain ⟨hi, hb⟩ := h.exp_moment (b := 7 / 64) (by norm_num) (by norm_num)
  have heq : (fun x => Z x ^ 2) =ᵐ[μ]
      (fun x => p ^ (1 / 4 : ℝ) * Real.exp (7 / 64 * D x)) := by
    filter_upwards [hZ] with x hx
    rw [hx, terminalWeight_sq h.positive]
  have hmeas : AEStronglyMeasurable Z μ := by
    have hm := h.measurable
    apply AEStronglyMeasurable.congr _ hZ.symm
    unfold terminalWeight
    fun_prop
  refine ⟨(memLp_two_iff_integrable_sq hmeas).mpr ((hi.const_mul _).congr heq.symm), ?_⟩
  rw [integral_congr_ae heq, integral_const_mul]
  exact mul_le_mul_of_nonneg_left (hb.trans_eq (by ring)) (Real.rpow_nonneg h.positive.le _)

/-- Proved. If the conditioning probabilities lie in `[p₀, 1]`, one constant
bounds the second moments in every dimension. -/
theorem EnergyTail.uniform_terminal_bound (h : EnergyTail μ D p)
    (hZ : Z =ᵐ[μ] fun x => terminalWeight p (D x))
    {p₀ : ℝ} (hp₀ : 0 < p₀) (hlo : p₀ ≤ p) (hhi : p ≤ 1) :
    (∫ x, Z x ^ 2 ∂μ) ≤ 1 + 7 * p₀ ^ (-(1 / 2 : ℝ)) := by
  apply (h.terminal_second_moment hZ).2.trans
  have h₁ := Real.rpow_le_one h.positive.le hhi (show (0 : ℝ) ≤ 1 / 4 by norm_num)
  have h₂ := Real.rpow_le_rpow_of_nonpos hp₀ hlo (show -(1 / 2 : ℝ) ≤ 0 by norm_num)
  have hp := h.positive
  calc
    _ ≤ 1 * (1 + 7 * p₀ ^ (-(1 / 2 : ℝ))) := by gcongr
    _ = _ := one_mul _

/-- Proved. Cauchy–Schwarz bounds the mass a nonnegative density assigns to an event. -/
theorem event_mass_le (A : Set Ω) (hZ : MemLp Z 2 μ) (hZ₀ : ∀ᵐ x ∂μ, 0 ≤ Z x) :
    (∫ x in A, Z x ∂μ) ≤ Real.sqrt (∫ x, Z x ^ 2 ∂μ) * Real.sqrt (μ.real A) := by
  have hmem : MemLp Z (ENNReal.ofReal 2) (μ.restrict A) := by
    simpa using hZ.restrict A
  have hcs := integral_mul_le_Lp_mul_Lq_of_nonneg Real.HolderConjugate.two_two
    (ae_restrict_of_ae hZ₀) (.of_forall fun _ => zero_le_one) hmem (memLp_const (1 : ℝ))
  have hsq : Integrable (fun x => Z x ^ 2) μ :=
    (memLp_two_iff_integrable_sq hZ.aestronglyMeasurable).mp hZ
  calc
    _ ≤ Real.sqrt (∫ x in A, Z x ^ 2 ∂μ) * Real.sqrt (μ.real A) := by
      simpa only [mul_one, Real.rpow_two, one_pow, setIntegral_const,
        smul_eq_mul, Real.sqrt_eq_rpow] using hcs
    _ ≤ _ := mul_le_mul_of_nonneg_right
      (Real.sqrt_le_sqrt (setIntegral_le_integral hsq (.of_forall fun _ => sq_nonneg _)))
      (Real.sqrt_nonneg _)

/-- Conditional transfer estimate at the end of Lemma 5.1. The right side tends
to zero with the event probability, uniformly for `p ≥ p₀ > 0`. -/
theorem EnergyTail.terminal_event_bound (h : EnergyTail μ D p)
    (hZ : Z =ᵐ[μ] fun x => terminalWeight p (D x))
    {p₀ : ℝ} (hp₀ : 0 < p₀) (hlo : p₀ ≤ p) (hhi : p ≤ 1) (A : Set Ω) :
    (∫ x in A, Z x ∂μ) ≤ Real.sqrt (1 + 7 * p₀ ^ (-(1 / 2 : ℝ))) * Real.sqrt (μ.real A) := by
  have hZ₀ : ∀ᵐ x ∂μ, 0 ≤ Z x := by
    filter_upwards [hZ] with x hx
    rw [hx, terminalWeight]
    exact mul_nonneg (Real.rpow_nonneg h.positive.le _) (Real.exp_pos _).le
  exact (event_mass_le A (h.terminal_second_moment hZ).1 hZ₀).trans
    (mul_le_mul_of_nonneg_right
      (Real.sqrt_le_sqrt (h.uniform_terminal_bound hZ hp₀ hlo hhi)) (Real.sqrt_nonneg _))

/-- Conditional on the stopped second moment estimate on p. 65. Here `Z`
is the density at the stopping time, before the terminal law is known. -/
theorem EnergyTail.discarded_mass_le (h : EnergyTail μ D p) {u : ℝ} (hu : 0 < u)
    (hZ : MemLp Z 2 μ) (hZ₀ : ∀ᵐ x ∂μ, 0 ≤ Z x)
    (hstop : (∫ x, Z x ^ 2 ∂μ) ≤ Real.exp (u / 64)) :
    (∫ x in {x | u ≤ D x}, Z x ∂μ) ≤
      p ^ (-(1 / 4 : ℝ)) * Real.exp ((-7 / 128) * u) := by
  have hp := h.positive
  calc
    _ ≤ Real.sqrt (Real.exp (u / 64)) *
        Real.sqrt (p ^ (-(1 / 2 : ℝ)) * Real.exp (-(u / 8))) := by
      apply (event_mass_le _ hZ hZ₀).trans
      exact mul_le_mul (Real.sqrt_le_sqrt hstop) (Real.sqrt_le_sqrt (h.bound_ge hu))
        (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
    _ = _ := by
      rw [Real.sqrt_mul (Real.rpow_nonneg hp.le _)]
      simp only [Real.sqrt_eq_rpow, ← Real.exp_mul, ← Real.rpow_mul hp.le]
      rw [mul_left_comm, ← Real.exp_add]
      ring_nf

/-- Proved. The discarded mass tends to zero for the stopped densities `S u`. -/
theorem EnergyTail.tendsto_discarded_mass (h : EnergyTail μ D p) {S : ℝ → Ω → ℝ}
    (hS : ∀ u : ℝ, 0 < u → MemLp (S u) 2 μ)
    (hS₀ : ∀ u : ℝ, 0 < u → ∀ᵐ x ∂μ, 0 ≤ S u x)
    (hstop : ∀ u : ℝ, 0 < u → (∫ x, S u x ^ 2 ∂μ) ≤ Real.exp (u / 64)) :
    Tendsto (fun u : ℝ => ∫ x in {x | u ≤ D x}, S u x ∂μ) atTop (𝓝 0) := by
  have hlim : Tendsto (fun u : ℝ => p ^ (-(1 / 4 : ℝ)) * Real.exp ((-7 / 128) * u))
      atTop (𝓝 0) := by
    have ha : (-7 / 128 : ℝ) < 0 := by norm_num
    have ht := Real.tendsto_exp_atBot.comp ((tendsto_const_mul_atBot_of_neg ha).mpr
      (tendsto_id (α := ℝ)))
    simpa only [mul_zero, Function.comp_apply, id_eq] using ht.const_mul (p ^ (-(1 / 4 : ℝ)))
  apply squeeze_zero' _ _ hlim
  · filter_upwards [eventually_gt_atTop 0] with u hu
    exact integral_nonneg_of_ae (ae_restrict_of_ae (hS₀ u hu))
  · filter_upwards [eventually_gt_atTop 0] with u hu
    exact h.discarded_mass_le hu (hS u hu) (hS₀ u hu) (hstop u hu)

/-- Conditional normalization on p. 65. The stopped densities have mean one
and agree with the terminal density below the stopping threshold. -/
theorem EnergyTail.terminal_mean_one (h : EnergyTail μ D p)
    (hZ : Z =ᵐ[μ] fun x => terminalWeight p (D x)) {S : ℝ → Ω → ℝ}
    (hS : ∀ u : ℝ, 0 < u → MemLp (S u) 2 μ)
    (hS₀ : ∀ u : ℝ, 0 < u → ∀ᵐ x ∂μ, 0 ≤ S u x)
    (hstop : ∀ u : ℝ, 0 < u → (∫ x, S u x ^ 2 ∂μ) ≤ Real.exp (u / 64))
    (hmean : ∀ u : ℝ, 0 < u → (∫ x, S u x ∂μ) = 1)
    (hagrees : ∀ u : ℝ, 0 < u → ∀ᵐ x ∂μ, D x < u → S u x = Z x) :
    (∫ x, Z x ∂μ) = 1 := by
  let A (u : ℝ) := {x | D x < u}
  have hmeas (u : ℝ) : MeasurableSet (A u) := measurableSet_lt h.measurable measurable_const
  have hmono : Monotone A := fun _ _ huv _ hx => lt_of_lt_of_le hx huv
  have hall : (⋃ u, A u) = Set.univ := by
    exact Set.eq_univ_of_forall fun x => Set.mem_iUnion.mpr (exists_gt (D x))
  have hint := (h.terminal_second_moment hZ).1.integrable (by norm_num)
  have ht := tendsto_setIntegral_of_monotone hmeas hmono hint.integrableOn
  rw [hall, setIntegral_univ] at ht
  have hl := (h.tendsto_discarded_mass hS hS₀ hstop).add ht
  rw [zero_add] at hl
  apply tendsto_nhds_unique hl
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with u hu
  have heq := setIntegral_congr_ae (hmeas u) (hagrees u hu)
  have hcomp : (A u)ᶜ = {x | u ≤ D x} := by
    ext x
    simp [A]
  have he := integral_add_compl (hmeas u) ((hS u hu).integrable (by norm_num))
  rw [hcomp, heq, hmean u hu, add_comm] at he
  exact he.symm

end LPP.Support
