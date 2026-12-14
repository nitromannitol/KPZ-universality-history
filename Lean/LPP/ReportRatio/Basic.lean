module

public import LPP.Reports.Laws
public import LPP.Refinements.Law

/-! # The ordinary and displaced reports and their density ratio, p. 131 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

def ratio (b : Pair) : ℝ := b.2.toReal / b.1.toReal

theorem measurable_ratio : Measurable ratio :=
  measurable_snd.ennreal_toReal.div measurable_fst.ennreal_toReal

theorem ratio_nonneg (b : Pair) : 0 ≤ ratio b :=
  div_nonneg ENNReal.toReal_nonneg ENNReal.toReal_nonneg

/-- The common root controls the age truncation in both experiments. -/
structure Model (μ : Measure ℝ) [IsProbabilityMeasure μ] where
  v : ℝ
  r : Realization μ v
  root : Grid
  n : ℕ
  k : ℕ
  K : ℝ
  ℓ : ℝ
  hμ : ConditionB μ
  hn : 2 ≤ n
  hK : 1 ≤ K
  hℓ : 0 < ℓ
  hp : root.Valid
  ht : 16*root.T ≤ n

namespace Model

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {g p : Grid}
    {A B : Set Report} {y : Report} {M ε : ℝ}

def Ready (g : Grid) : Prop := g.Valid ∧ g.Refines x.root

def t₀ := -startAge x.n x.K

def obs (g : Grid) : State → Report :=
  observe x.t₀ g ∘ usual x.t₀ x.root x.n x.k x.K x.ℓ

def alt (g : Grid) : Sample → Report :=
  observe x.t₀ g ∘ shifted μ x.t₀ x.k x.ℓ

theorem measurable_obs (g : Grid) : Measurable (x.obs g) :=
  (measurable_observe ..).comp (measurable_usual ..)

theorem measurable_alt (g : Grid) : Measurable (x.alt g) :=
  (measurable_observe ..).comp (measurable_shifted ..)

def P (g : Grid) := (x.r.ν : Measure State).map (x.obs g)

def Q (g : Grid) := (truncated μ x.r.ν x.root x.n x.k x.K).map (x.alt g)

instance instP (g : Grid) : IsProbabilityMeasure (x.P g) := by
  constructor
  rw [P,Measure.map_apply (x.measurable_obs g) MeasurableSet.univ,preimage_univ,measure_univ]

instance instQ (g : Grid) : IsFiniteMeasure (x.Q g) := by
  let := truncated_finite x.hμ x.r x.root x.n x.k x.K
  unfold Q
  infer_instance

def view (y : Report) : View :=
  ⟨x.t₀,x.k,bin x.ℓ y.1.2.2,y.1.2.1,y.2,measurableSet_bin ..⟩

/-- A flag has no density pair and receives the value (0,0). -/
def pair (g : Grid) (y : Report) : Pair :=
  if y.1.1 then (0,0) else (x.view y).pair μ g y.1.2.1 y.2

def Y (g : Grid) : Report → ℝ := ratio ∘ x.pair g

theorem measurable_pair (g : Grid) : Measurable (x.pair g) := by
  apply measurable_from_prod_countable_right
  rintro ⟨b,c,j⟩
  cases b
  · exact (measurable_score x.hμ (measurableSet_bin x.ℓ j) x.t₀ x.k .ordinary g c).prodMk
      (measurable_score x.hμ (measurableSet_bin x.ℓ j) x.t₀ x.k .displaced g c)
  exact measurable_const

theorem measurable_Y (g : Grid) : Measurable (x.Y g) :=
  measurable_ratio.comp (x.measurable_pair g)

theorem Y_nonneg (g : Grid) (y : Report) : 0 ≤ x.Y g y := ratio_nonneg _

theorem fst_le_one (g : Grid) (y : Report) : (x.pair g y).1 ≤ 1 := by
  unfold pair
  split
  · exact bot_le
  exact ordinary_le_one μ (x.view y).measurable ..

theorem snd_le (hg : g.Valid) (y : Report) :
    (x.pair g y).2 ≤ ENNReal.ofReal ((g.Λ:ℝ)*g.T*g.W/8*x.ℓ) := by
  unfold pair
  split
  · exact bot_le
  exact score_bound x.hμ hg _ _ _ _ x.hℓ.le _

theorem fst_ne_top (g : Grid) (y : Report) : (x.pair g y).1 ≠ ∞ :=
  ne_top_of_le_ne_top ENNReal.one_ne_top (x.fst_le_one g y)

theorem snd_ne_top (hg : g.Valid) (y : Report) : (x.pair g y).2 ≠ ∞ :=
  ne_top_of_le_ne_top ENNReal.ofReal_ne_top (x.snd_le hg y)

theorem flag_Y (g : Grid) (hy : y.1.1 = true) : x.Y g y = 0 := by
  simp [Y,pair,hy,ratio]

end Model
end LPP.ReportRatio
