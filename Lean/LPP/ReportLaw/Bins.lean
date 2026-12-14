module

public import LPP.ReportLaw.Ordinary
public import LPP.ReportLaw.Displaced

/-! # Countable sums over the bins of a terminal difference -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Classical

namespace LPP.ReportLaw
open Profile Stationary ReportMarks ReportGrid Reports

/-- Integer label of the bin of width ℓ, with the left endpoint included. -/
def index (ℓ x : ℝ) : ℤ := ⌊x/ℓ⌋

def bin (ℓ : ℝ) (j : ℤ) : Set ℝ := Ico ((j:ℝ)*ℓ) ((j:ℝ)*ℓ+ℓ)

theorem measurableSet_bin (ℓ : ℝ) (j : ℤ) : MeasurableSet (bin ℓ j) := measurableSet_Ico

@[fun_prop] theorem measurable_index (ℓ : ℝ) : Measurable (index ℓ) :=
  (show Monotone (fun x : ℝ => ⌊x⌋) from fun _ _ h => Int.floor_mono h).measurable.comp
    (measurable_id.div_const ℓ)

theorem mem_bin {ℓ x : ℝ} (hℓ : 0 < ℓ) (j : ℤ) : x ∈ bin ℓ j ↔ index ℓ x = j := by
  rw [bin,mem_Ico,index,Int.floor_eq_iff,le_div_iff₀ hℓ,div_lt_iff₀ hℓ,add_mul,one_mul]

/-- Integration over a countable partition when each observation records
the index of the part containing it. -/
theorem integrate_partition {Ω ι : Type*} [MeasurableSpace Ω] [Countable ι]
    (P : Measure Ω) (E : Set Ω) (parts : ι → Set Ω) (label : Ω → ι)
    (hE : ∀ i, MeasurableSet (parts i))
    (he : ∀ i w, w ∈ parts i ↔ w ∈ E ∧ label w = i)
    (T : ι → Ω → ℝ≥0∞) :
    (∫⁻ w in E, T (label w) w ∂P) = ∑' i, ∫⁻ w in parts i, T i w ∂P := by
  have hu : E = ⋃ i, parts i := by
    ext w
    simp only [mem_iUnion,he,exists_eq_right']
  have hd : Pairwise (fun i j => Disjoint (parts i) (parts j)) := by
    intro i j hij
    exact Set.disjoint_left.mpr fun w hi hj =>
      hij (((he i w).mp hi).2.symm.trans ((he j w).mp hj).2)
  rw [hu,lintegral_iUnion hE hd]
  refine tsum_congr fun i => lintegral_congr_ae ?_
  filter_upwards [ae_restrict_mem (hE i)] with w hw
  rw [((he i w).mp hw).2]


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v ℓ : ℝ} {t₀ : ℤ} {g : Grid} {c : Cell} {T : ℤ → Data → ℝ≥0∞}

theorem ordinary_bins (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ)
    (hℓ : 0 < ℓ) (hc : Inside t₀ g c) (ht : ∀ j, Measurable (T j)) :
    (∫⁻ σ in ordinaryEvent k g c univ,
      T (index ℓ (H 0 σ 0 - H 0 σ k)) (report t₀ g c σ) ∂(ν : Measure State)) =
      ∑' j, ∫⁻ y, T j y * score μ t₀ k (bin ℓ j) .ordinary g c y
        ∂reference μ (pinnedLaw ν) t₀ (g.box c) := by
  refine (integrate_partition _ _ (fun j => ordinaryEvent k g c (bin ℓ j))
    (fun σ => index ℓ (H 0 σ 0-H 0 σ k))
    (fun j => measurableSet_ordinaryEvent _ _ _ (measurableSet_bin ℓ j))
    ?_ (fun j σ => T j (report t₀ g c σ))).trans ?_
  · intro j σ
    simp only [ordinaryEvent,mem_ofPred_eq,mem_univ,and_true,mem_bin hℓ]
  · exact tsum_congr fun j => ordinary_density hμ hν hv hlim k
      (measurableSet_bin ..) hc (ht j)

theorem displaced_bins (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ)
    (hℓ : 0 < ℓ) (hc : Inside t₀ g c) (ht : ∀ j, Measurable (T j)) :
    (∫⁻ r in displacedEvent μ k g c univ,
      T (index ℓ (SeparationLaw.observed μ r 0 - SeparationLaw.observed μ r k))
        (report t₀ g c r.2) ∂SeparationLaw.displaced μ ν k) =
      ∑' j, ∫⁻ y, T j y * score μ t₀ k (bin ℓ j) .displaced g c y
        ∂reference μ (pinnedLaw ν) t₀ (g.box c) := by
  refine (integrate_partition _ _ (fun j => displacedEvent μ k g c (bin ℓ j))
    (fun r => index ℓ (SeparationLaw.observed μ r 0 - SeparationLaw.observed μ r k))
    (fun j => measurableSet_displacedEvent _ _ _ _ (measurableSet_bin ℓ j))
    ?_ (fun j r => T j (report t₀ g c r.2))).trans ?_
  · intro j r
    simp only [displacedEvent,mem_ofPred_eq,mem_univ,and_true,mem_bin hℓ]
  · exact tsum_congr fun j => displaced_density hμ hν hv hlim k
      (measurableSet_bin ..) hc (ht j)

end LPP.ReportLaw

