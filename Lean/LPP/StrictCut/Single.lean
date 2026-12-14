module

public import LPP.StrictCut.Exposure
public import LPP.StrictCut.Holder
import Mathlib.Tactic.Linarith

/-! # Two competing cut scores for one terminal -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw


private theorem prod_section {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    {P : Measure A} {Q : Measure B} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    {E : Set (A × B)} {D : ℝ} (hD : 0 ≤ D) (hm : MeasurableSet E)
    (h : ∀ x, Q.real (Prod.mk x ⁻¹' E) ≤ D) : (P.prod Q).real E ≤ D := by
  apply (ENNReal.ofReal_le_ofReal_iff hD).mp
  rw [ofReal_measureReal (measure_ne_top _ _),Measure.prod_apply hm]
  refine (lintegral_mono (g := fun _ => ENNReal.ofReal D) ?_).trans
    (by rw [lintegral_const,measure_univ,mul_one])
  intro x
  exact (ofReal_measureReal (measure_ne_top Q (Prod.mk x ⁻¹' E))).symm.trans_le
    (ENNReal.ofReal_le_ofReal (h x))

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {C α ℓ : ℝ}

theorem SmallBall.pair {A : Type*} [MeasurableSpace A] {P : Measure A}
    [IsProbabilityMeasure P] {f g : A → ℝ}
    (h : SmallBall μ C α) (hC : 0 < C) (hℓ : 0 < ℓ) (hf : Measurable f)
    (hg : Measurable g) :
    (P.prod (μ.prod μ)).real {z | |(f z.1 + z.2.1) - (g z.1 + z.2.2)| ≤ ℓ} ≤ C*ℓ^α := by
  have hm : MeasurableSet {z : A × ℝ × ℝ | |(f z.1 + z.2.1) - (g z.1 + z.2.2)| ≤ ℓ} :=
    measurableSet_le (by fun_prop) measurable_const
  refine prod_section (by positivity) hm fun x =>
    prod_section (by positivity) (hm.preimage (measurable_const.prodMk measurable_id)) fun a => ?_
  refine (measureReal_mono (μ := μ) (s₂ := Icc ((f x + a - g x)-ℓ) ((f x + a - g x)+ℓ)) ?_).trans
    (h ℓ hℓ _)
  intro b hb
  change |f x + a - (g x + b)| ≤ ℓ at hb
  rw [abs_le] at hb
  constructor <;> linarith

theorem score_tail {ν : ProbabilityMeasure State} {v : ℝ} {s : ℕ} {o : Option Source}
    {l r : ℤ} (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1)
    (hlim : DirectionalLimit ν v) (hC : 0 < C) (hb : SmallBall μ C α)
    (ha : After s o) (hl : l ≠ r) (hℓ : 0 < ℓ) (i : ℤ) :
    (ν : Measure State).real {σ | |score μ s o l i σ - score μ s o r i σ| ≤ ℓ} ≤ C*ℓ^α := by
  obtain ⟨P,hP,he⟩ := pair_preserving hν hv hlim ha hl
  let f (j : ℤ) (z : Row × (ℕ → Row)) := routeWeight z.2 s i j + base z.1 j
  have hf (j : ℤ) : Measurable (f j) :=
    ((measurable_routeWeight s i j).comp measurable_snd).add (by unfold base; fun_prop)
  have h := hb.pair (P := P) hC hℓ (hf l) (hf r)
  have hm : MeasurableSet {z : (Row × (ℕ → Row)) × ℝ × ℝ |
      |(f l z.1 + z.2.1) - (f r z.1 + z.2.2)| ≤ ℓ} :=
    measurableSet_le (by fun_prop) measurable_const
  rw [← he.measureReal_preimage hm.nullMeasurableSet] at h
  refine le_trans (measureReal_mono ?_) h
  intro σ hh
  change |(f l (prior μ s o σ,later s σ) + W (-(s:ℤ)) σ l) -
    (f r (prior μ s o σ,later s σ) + W (-(s:ℤ)) σ r)| ≤ ℓ
  simp only [mem_ofPred,score,continuation,cutRow,update] at hh
  simp only [f,base,add_assoc]
  rwa [add_comm (W _ _ l),add_comm (W _ _ r)] at hh

end LPP.StrictCut
