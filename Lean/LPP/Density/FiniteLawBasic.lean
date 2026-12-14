module

public import LPP.Profile.Law

/-!
# The pinned row and finitely many later weights, p. 60

Coordinates are pairs (station, layer). We first flatten the independent
rows strictly after the pinned layer, then take the stated projection.
This works for repeated layer indices and an empty family of sites.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile Stationary

variable {ι : Type*} {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {ν : ProbabilityMeasure State} {v : ℝ}

def finiteWeights (pos : ι → ℤ × ℤ) (σ : State) : ι → ℝ :=
  fun i => W (pos i).2 σ (pos i).1

@[fun_prop] theorem measurable_finiteWeights (pos : ι → ℤ × ℤ) :
    Measurable (finiteWeights pos) :=
  Measurable.of_eval fun i => (measurable_pi_apply (pos i).1).comp (measurable_W (pos i).2)

variable [Fintype ι]

/-- Project a full independent array onto distinct sites after layer T. -/
theorem finiteFuture_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (T : ℤ) (pos : ι → ℤ × ℤ)
    (hpos : Function.Injective pos) (hT : ∀ i, T < (pos i).2) :
    MeasurePreserving (fun w : Ioi T → Row => fun i => w ⟨(pos i).2,hT i⟩ (pos i).1)
      (Measure.infinitePi fun _ : Ioi T => rowLaw μ) (Measure.pi fun _ : ι => μ) := by
  let e (i : ι) : Ioi T × ℤ := (⟨(pos i).2,hT i⟩,(pos i).1)
  have he : Function.Injective e := by
    intro i j h
    exact hpos (Prod.ext (congrArg Prod.snd h) (congrArg (fun z => z.1.val) h))
  have hf : MeasurePreserving (MeasurableEquiv.curry (Ioi T) ℤ ℝ).symm
      (Measure.infinitePi fun _ : Ioi T => rowLaw μ)
      (Measure.infinitePi fun _ : Ioi T × ℤ => μ) :=
    ⟨(MeasurableEquiv.curry (Ioi T) ℤ ℝ).symm.measurable,
      Measure.infinitePi_map_curry_symm (fun (_ : Ioi T) (_ : ℤ) => μ)⟩
  have hp : MeasurePreserving (fun z : Ioi T × ℤ → ℝ => fun i => z (e i))
      (Measure.infinitePi fun _ : Ioi T × ℤ => μ) (Measure.pi fun _ : ι => μ) := by
    rw [← Measure.infinitePi_eq_pi]
    exact ⟨Measurable.of_eval fun _ => measurable_pi_apply _,
      Measure.map_infinitePi_infinitePi_of_inj (P := fun _ : Ioi T × ℤ => μ) he⟩
  exact hp.comp hf

theorem pinned_finite_preserving (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (T : ℤ) (pos : ι → ℤ × ℤ)
    (hpos : Function.Injective pos) (hT : ∀ i, T < (pos i).2) :
    MeasurePreserving (fun σ => (pinned T σ, finiteWeights pos σ)) (ν : Measure State)
      ((pinnedLaw ν).prod (Measure.pi fun _ : ι => μ)) :=
  ((MeasurePreserving.id (pinnedLaw ν)).prod (finiteFuture_preserving μ T pos hpos hT)).comp
    (pinned_future_preserving hν hv hlim T)

end LPP.Density
