module

public import LPP.ReportRatio.Basic

/-! # Expectations in the two actual report laws -/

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

def singular (g : Grid) : Set Report := {y | y.1.1 = false ∧ (x.pair g y).1 = 0}

theorem measurable_singular (g : Grid) : MeasurableSet (x.singular g) :=
  (measurableSet_eq_fun (measurable_fst.comp measurable_fst) measurable_const).inter
    (measurableSet_eq_fun (x.measurable_pair g).fst measurable_const)

theorem lintegral_P (hg : x.Ready g) {f : Report → ℝ≥0∞} (hf : Measurable f)
    (hf' : ∀ y : Report, y.1.1 = true → f y = 0) :
    ∫⁻ y, f y ∂x.P g = counted μ x.r.ν x.root g x.n x.k x.K x.ℓ .ordinary f := by
  rw [P,lintegral_map hf (x.measurable_obs g)]
  have hs : Function.support (fun s => f (x.obs g s)) ⊆ (flag x.root x.n x.k x.K)ᶜ := by
    intro s ha hb
    apply ha
    apply hf'
    unfold obs
    rw [Function.comp_apply,observe_flag hb]
  rw [← setLIntegral_eq_of_support_subset hs]
  exact usual_law x.hμ x.r.law x.r.interior x.r.limit x.hn x.hK x.hp hg.1 hg.2 x.ht x.hℓ hf

theorem lintegral_Q (hg : x.Ready g) {f : Report → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ y, f y ∂x.Q g = counted μ x.r.ν x.root g x.n x.k x.K x.ℓ .displaced f := by
  rw [Q,lintegral_map hf (x.measurable_alt g)]
  exact shifted_law x.hμ x.r.law x.r.interior x.r.limit x.hn x.hK x.hp hg.1 hg.2 x.ht x.hℓ hf

theorem P_singular (hg : x.Ready g) : x.P g (x.singular g) = 0 := by
  have hm := x.measurable_singular g
  rw [← lintegral_indicator_one hm,x.lintegral_P hg (measurable_one.indicator hm)
    (fun _ hy => indicator_of_notMem (fun h => by simp [singular,hy] at h) _)]
  apply Finset.sum_eq_zero
  intro c _
  apply tsum_eq_zero_iff.mpr
  intro j
  trans ∫⁻ _ : Data, (0:ℝ≥0∞) ∂reference μ (Profile.pinnedLaw x.r.ν) x.t₀ (g.box c)
  · apply lintegral_congr
    intro d
    let y : Report := ((false,c,j),d)
    change (x.singular g).indicator 1 y * (x.pair g y).1 = 0
    by_cases hy : y ∈ x.singular g
    · rw [hy.2,mul_zero]
    rw [indicator_of_notMem hy,zero_mul]
  simp

theorem Y_mul (hg : g.Valid) (y : Report) (ha : (x.pair g y).1 ≠ 0) :
    ENNReal.ofReal (x.Y g y) * (x.pair g y).1 = (x.pair g y).2 := by
  unfold Y ratio
  rw [Function.comp_apply,← ENNReal.toReal_div,
    ENNReal.ofReal_toReal (ENNReal.div_ne_top (x.snd_ne_top hg y) ha),
    ENNReal.div_mul_cancel ha (x.fst_ne_top g y)]

theorem lintegral_Y (hg : x.Ready g) (hA : MeasurableSet A) :
    ∫⁻ y in A, ENNReal.ofReal (x.Y g y) ∂x.P g = x.Q g (A \ x.singular g) := by
  have hf := hA.diff (x.measurable_singular g)
  rw [← lintegral_indicator hA,← lintegral_indicator_one hf,
    x.lintegral_P hg ((x.measurable_Y g).ennreal_ofReal.indicator hA)
      (fun y hy => by simp [Set.indicator,x.flag_Y g hy]),
    x.lintegral_Q hg (measurable_one.indicator hf)]
  unfold counted
  refine Finset.sum_congr rfl fun c _ => tsum_congr fun j => lintegral_congr fun d => ?_
  let y : Report := ((false,c,j),d)
  change A.indicator (fun w => ENNReal.ofReal (x.Y g w)) y * (x.pair g y).1 =
    (A \ x.singular g).indicator 1 y * (x.pair g y).2
  by_cases hy : y ∈ A
  · rw [indicator_of_mem hy]
    by_cases ha : (x.pair g y).1 = 0
    · have h : y ∈ x.singular g := ⟨rfl,ha⟩
      rw [indicator_of_notMem (show y ∉ A \ x.singular g from fun w => w.2 h),zero_mul,ha,mul_zero]
    rw [indicator_of_mem (show y ∈ A \ x.singular g from ⟨hy,fun h => ha h.2⟩),
      Pi.one_apply,one_mul,x.Y_mul hg.1 y ha]
  rw [indicator_of_notMem hy,indicator_of_notMem (show y ∉ A \ x.singular g from fun h => hy h.1),
    zero_mul,zero_mul]

end Model
end LPP.ReportRatio
