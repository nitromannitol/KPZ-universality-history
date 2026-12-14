module

public import LPP.BlockMaximum.Proposition
public import LPP.ProfileIdentify.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Restricting the maximum comparison to arbitrary coordinates, p. 150 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.ProfileCompare
open GaussianMax RecoveryBox Profile Stationary
open BrownianGrid (Edge)
open Shape (simplex)

variable {ι κ Ω : Type} [Fintype ι] [Fintype κ] [Nonempty ι] [Nonempty κ]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v d L R u C γ : ℝ} {n : ℕ}

theorem peak_le (b x : ι → ℝ) {a : ℝ} (h : ∀ i, x i + b i ≤ a) : peak b x ≤ a :=
  Finset.sup'_le _ _ fun i _ => h i

theorem le_peak (b x : ι → ℝ) (i : ι) : x i + b i ≤ peak b x :=
  Finset.le_sup' (f := fun j => x j+b j) (Finset.mem_univ i)

def extend (p : ι → κ) (b : ι → ℝ) (t : ℕ) (k : κ) : ℝ :=
  peak (fun i => if p i = k then b i else -(t:ℝ)) 0

theorem extend_bounds (p : ι → κ) (b : ι → ℝ) (t : ℕ) (x : κ → ℝ) :
    peak b (x ∘ p) ≤ peak (extend p b t) x ∧
    peak (extend p b t) x ≤ max (peak b (x ∘ p)) (peak 0 x - t) := by
  constructor
  · refine peak_le _ _ fun i => le_trans ?_ (le_peak _ _ (p i))
    refine add_le_add le_rfl ?_
    simpa [extend] using le_peak (fun j => if p j = p i then b j else -(t:ℝ)) 0 i
  · refine peak_le _ _ fun k => ?_
    rw [add_comm,← le_sub_iff_add_le]
    refine peak_le _ _ fun i => ?_
    simp only [Pi.zero_apply,zero_add,le_sub_iff_add_le]
    split_ifs with h
    · subst k
      rw [add_comm]
      exact (le_peak b (x ∘ p) i).trans (le_max_left ..)
    · refine le_trans ?_ (le_max_right ..)
      have h := le_peak 0 x k
      simp only [Pi.zero_apply,add_zero] at h
      linarith

theorem restrict_limit {X : Ω → κ → ℝ} (hm : Measurable X)
    (hi : ∀ i, Integrable (fun ω => X ω i) P) (p : ι → κ) (b : ι → ℝ) :
    Tendsto (fun t => ∫ ω, peak (extend p b t) (X ω) ∂P) atTop
      (𝓝 (∫ ω, peak b (X ω ∘ p) ∂P)) := by
  have hY := integrable_peak (P:=P) (Y:=fun ω => X ω ∘ p) b
    (Measurable.of_eval fun i => (measurable_pi_apply (p i)).comp hm) (fun i => hi (p i))
  have hZ := integrable_peak 0 hm hi
  apply tendsto_integral_of_dominated_convergence
    (fun ω => |peak b (X ω ∘ p)| + |peak 0 (X ω)|)
    (fun t => ((measurable_peak _).comp hm).aestronglyMeasurable) (hY.abs.add hZ.abs)
  · intro t
    refine ae_of_all _ fun ω => ?_
    obtain ⟨hl,hu⟩ := extend_bounds p b t (X ω)
    rw [Real.norm_eq_abs,abs_le]
    constructor
    · exact (neg_le_neg (le_add_of_nonneg_right (abs_nonneg _))).trans
        ((neg_abs_le _).trans hl)
    · refine hu.trans (max_le ?_ ?_)
      · exact (le_abs_self _).trans (le_add_of_nonneg_right (abs_nonneg _))
      · exact (sub_le_self _ (by positivity)).trans
          ((le_abs_self _).trans (le_add_of_nonneg_left (abs_nonneg _)))
  · refine ae_of_all _ fun ω => tendsto_const_nhds.congr' ?_
    filter_upwards [tendsto_natCast_atTop_atTop.eventually
      (eventually_ge_atTop (peak 0 (X ω) - peak b (X ω ∘ p)))] with t ht
    exact le_antisymm (extend_bounds p b t (X ω)).1
      ((extend_bounds p b t (X ω)).2.trans (max_le le_rfl (by linarith only [ht])))

theorem compare {Ω' : Type} [MeasurableSpace Ω'] {Q : Measure Ω'} [IsProbabilityMeasure Q]
    {X : Ω → κ → ℝ} {Y : Ω' → κ → ℝ}
    (hx : Measurable X) (hix : ∀ i, Integrable (fun ω => X ω i) P)
    (hy : Measurable Y) (hiy : ∀ i, Integrable (fun ω => Y ω i) Q)
    (h : ∀ c, |(∫ ω, peak c (X ω) ∂P) - (∫ ω, peak c (Y ω) ∂Q)| ≤ C)
    (p : ι → κ) (b : ι → ℝ) :
    |(∫ ω, peak b (X ω ∘ p) ∂P) - (∫ ω, peak b (Y ω ∘ p) ∂Q)| ≤ C :=
  le_of_tendsto ((restrict_limit hx hix p b).sub (restrict_limit hy hiy p b)).abs
    (Eventually.of_forall fun _ => h _)

end LPP.ProfileCompare
