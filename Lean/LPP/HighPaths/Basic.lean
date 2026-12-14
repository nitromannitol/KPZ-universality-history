module

public import LPP.Layer.Basic
public import LPP.Layer.Kernel

/-! # The common path event in Lemma 7.4, pp. 95–96 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.HighPaths
open Layer

/-- For the reduction to short intervals we only need upper bounds on
suffix scores, including the zero-step suffix. -/
def Good (ω : Site → ℝ) (d q v c W A X : ℝ) (s T : ℤ) {a b : Site}
    (π : Path a b) : Prop :=
  layer a = s ∧ layer b = s+T ∧ (∀ z : Site, π.Visits z → |x v c W z| ≤ X) ∧
  -X*A ≤ π.centeredArrival ω d q ∧
  ∀ (u : Site) (τ : Path a u) (σ : Path u b), π = τ.append σ → σ.centeredArrival ω d q ≤ X*A

def Many (d q v c W A X : ℝ) (s T : ℤ) (k : ℕ) : Set (Site → ℝ) :=
  {ω | ∃ (a b : Fin k → Site) (π : ∀ i, Path (a i) (b i)),
    (∀ i, Good ω d q v c W A X s T (π i)) ∧
    ∀ i j, i ≠ j → ∀ z, (π i).Visits z → ¬ (π j).Visits z}

variable {d q v c W A X Y : ℝ} {s T : ℤ} {k : ℕ} {a b : Site} {π : Path a b} {ω : Site → ℝ}

theorem Good.mono (h : Good ω d q v c W A X s T π) (hA : 0 ≤ A) (hXY : X ≤ Y) :
    Good ω d q v c W A Y s T π :=
  ⟨h.1,h.2.1,fun _ hz => (h.2.2.1 _ hz).trans hXY,
    (mul_le_mul_of_nonneg_right (neg_le_neg hXY) hA).trans h.2.2.2.1,
    fun u τ σ he => (h.2.2.2.2 u τ σ he).trans (mul_le_mul_of_nonneg_right hXY hA)⟩

theorem Many.mono (hA : 0 ≤ A) (hXY : X ≤ Y) :
    Many d q v c W A X s T k ⊆ Many d q v c W A Y s T k := by
  rintro ω ⟨a,b,π,h,h'⟩
  exact ⟨a,b,π,fun i => (h i).mono hA hXY,h'⟩

theorem measurableSet_good (d q v c W A X : ℝ) (s T : ℤ) (π : Path a b) :
    MeasurableSet {ω | Good ω d q v c W A X s T π} := by
  have hm {u z : Site} (τ : Path u z) : Measurable fun ω => τ.centeredArrival ω d q :=
    (τ.measurable_arrival.sub measurable_const).sub measurable_const
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} :=
    measurableSet_setOfPred.mpr measurable_const
  simp only [Good,ofPred_and]
  refine (hc _).inter ((hc _).inter ((hc _).inter
    ((measurableSet_le measurable_const (hm π)).inter ?_)))
  simp only [ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_le (hm _) measurable_const

theorem measurableSet_many (d q v c W A X : ℝ) (s T : ℤ) (k : ℕ) :
    MeasurableSet (Many d q v c W A X s T k) := by
  simp only [Many,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun a => MeasurableSet.iUnion fun b => MeasurableSet.iUnion fun π =>
    MeasurableSet.inter ?_ (measurableSet_setOfPred.mpr measurable_const)
  simp only [ofPred_forall]
  exact MeasurableSet.iInter fun i => measurableSet_good _ _ _ _ _ _ _ _ _ (π i)

end LPP.HighPaths
