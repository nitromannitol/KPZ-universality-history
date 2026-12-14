module

public import LPP.GaussianMax.Maximum
public import LPP.Landscape.Identification
import Mathlib.Tactic.Linarith

/-! # Bounded tests from differences of expected maxima, p. 150 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ProfileIdentify

abbrev Curve := C(ℝ, ℝ)
abbrev Law := ProbabilityMeasure Curve

variable {ι : Type} [Fintype ι] [Nonempty ι]
  {P Q : Law} {u : ℝ} {x b : ι → ℝ}

def bare (x b : ι → ℝ) (M : Curve) : ℝ :=
  GaussianMax.peak (fun i => -b i) (fun i => M (x i))

def pay (x b : ι → ℝ) (u : ℝ) (M : Curve) : ℝ := max u (bare x b M)

def probe (x b : ι → ℝ) (u : ℝ) (M : Curve) : ℝ := pay x b u M - pay x b 0 M

theorem bare_le_zero (x b : ι → ℝ) (M : Curve) :
    bare x b M ≤ 0 ↔ ∀ i, M (x i) ≤ b i := by
  simp only [bare,GaussianMax.peak,Finset.sup'_le_iff,Finset.mem_univ,
    forall_const,← sub_eq_add_neg,sub_nonpos]

@[fun_prop] theorem continuous_bare (b : ι → ℝ) :
    Continuous (fun p : (ι → ℝ) × Curve => bare p.1 b p.2) :=
  Continuous.finset_sup'_apply Finset.univ_nonempty
    (f := fun i => fun p : (ι → ℝ) × Curve => p.2 (p.1 i) + -b i)
    fun i _ => (continuous_snd.eval ((continuous_apply i).comp continuous_fst)).add continuous_const

@[fun_prop] theorem continuous_probe (b : ι → ℝ) (u : ℝ) :
    Continuous (fun p : (ι → ℝ) × Curve => probe p.1 b u p.2) :=
  (continuous_const.max (continuous_bare b)).sub (continuous_const.max (continuous_bare b))

theorem probe_le (x b : ι → ℝ) (M : Curve) (hu : 0 ≤ u) :
    probe x b u M ∈ Icc (0:ℝ) u := by
  unfold probe pay
  exact ⟨sub_nonneg.mpr (max_le_max hu le_rfl),
    sub_le_iff_le_add.mpr (max_le (le_add_of_nonneg_right (le_max_left ..))
      ((le_max_right ..).trans (le_add_of_nonneg_left hu)))⟩

theorem integrable_probe (P : Law) (x b : ι → ℝ) (hu : 0 ≤ u) :
    Integrable (probe x b u) (P : Measure Curve) := by
  have hc : Continuous (probe x b u) :=
    (continuous_probe b u).comp (continuous_const.prodMk continuous_id)
  refine (integrable_const u).mono' hc.aestronglyMeasurable (ae_of_all _ fun M => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (probe_le x b M hu).1]
  exact (probe_le x b M hu).2

end LPP.ProfileIdentify
