module

public import LPP.Landscape.Finite
public import LPP.Vendor.FPP.WeakLimit
public import Mathlib.Topology.Metrizable.ContinuousMap
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.MeasureTheory.Constructions.BorelSpace.ContinuousMap

/-!
# Recovering a field from the DZ representation (pp. 170–171)

All fields are in time-first coordinates, including the reference field.
The external representation must concern the *same* random landscape for
all inputs. We make no inference from individual one-time marginals alone.
-/

@[expose] public section
noncomputable section

open MeasureTheory Set Filter Topology

namespace LPP.Landscape

theorem domain_open : IsOpen {p : (ℝ × ℝ) × (ℝ × ℝ) | p.1.1 < p.2.1} :=
  isOpen_lt (continuous_fst.fst) (continuous_snd.fst)

instance : LocallyCompactSpace Domain := domain_open.locallyCompactSpace

def rationalPairs : Set Domain :=
  {p | ∃ (s t x y : ℚ) (h : s < t), p = point h x y}

theorem dense_rationalPairs : Dense rationalPairs := by
  have hd : DenseRange ((↑) : ℚ → ℝ) := Rat.denseRange_cast
  have h₂ := hd.prodMap hd
  rw [dense_iff_inter_open]
  intro U ho hu
  obtain ⟨⟨⟨s,x⟩,⟨t,y⟩⟩, p, hp, he⟩ :=
    (h₂.prodMap h₂).exists_mem_open (domain_open.isOpenMap_subtype_val U ho)
      (hu.image Subtype.val)
  have hlt : (s : ℝ) < (t : ℝ) := by
    have h := p.property
    change p.val.1.1 < p.val.2.1 at h
    rw [he] at h
    exact h
  exact ⟨p, hp, s, t, x, y, Rat.cast_lt.mp hlt, Subtype.ext he⟩

theorem ext_of_profiles {M L : Field}
    (h : ∀ (s t : ℚ) (hst : s < t) (f : NW), opProfile M hst f = opProfile L hst f) :
    M = L := by
  refine DFunLike.ext' (M.continuous.ext_on dense_rationalPairs L.continuous ?_)
  rintro _ ⟨s,t,x,y,hst,rfl⟩
  simpa only [opProfile_apply, op_singleton_zero] using
    DFunLike.congr_fun (h s t hst (NW.singleton x 0)) (y : ℝ)

/-- Joint representation conclusion used from DZ25, Theorem 1.3.
The proof of its hypotheses in §14 is a separate obligation. -/
def DZRepresentation (ν reference : ProbabilityMeasure Field) : Prop :=
  ∃ γ : ProbabilityMeasure (Field × Field),
    (γ : Measure (Field × Field)).map Prod.fst = (ν : Measure Field) ∧
    (γ : Measure (Field × Field)).map Prod.snd = (reference : Measure Field) ∧
    ∀ᵐ p ∂(γ : Measure (Field × Field)), ∀ (s t : ℚ) (hst : s < t) (f : NW),
      opProfile p.1 hst f = opProfile p.2 hst f

theorem DZRepresentation.eq {ν reference : ProbabilityMeasure Field}
    (h : DZRepresentation ν reference) : ν = reference := by
  obtain ⟨γ, h₁, h₂, hγ⟩ := h
  apply Subtype.ext
  exact h₁.symm.trans ((Measure.map_congr (hγ.mono fun _ h => ext_of_profiles h)).trans h₂)

/-- Conditional last step of Theorem 1.1. The two hypotheses are where
the tightness in §13 and the comparison and representation in §14 enter. -/
theorem field_tendsto {P : ℕ → ProbabilityMeasure Field} {reference : ProbabilityMeasure Field}
    (ht : IsTightMeasureSet (range fun n => (P n : Measure Field)))
    (hid : ∀ (k : ℕ → ℕ), Tendsto k atTop atTop → ∀ ν : ProbabilityMeasure Field,
      Tendsto (fun n => P (k n)) atTop (𝓝 ν) → DZRepresentation ν reference) :
    Tendsto P atTop (𝓝 reference) := by
  apply tendsto_of_subseq_tendsto
  intro ns hns
  have ht' : IsTightMeasureSet (range fun i => (P (ns i) : Measure Field)) := by
    apply ht.subset
    rintro _ ⟨i, rfl⟩
    exact ⟨ns i, rfl⟩
  obtain ⟨ν, ms, hms, hlim⟩ :=
    AhlbergHoffman.WeakLimit.exists_subseq_tendsto_of_isTightMeasureSet (P ∘ ns) ht'
  have he := (hid (ns ∘ ms) (hns.comp hms.tendsto_atTop) ν hlim).eq
  exact ⟨ms, he ▸ hlim⟩

def diagonal : Domain := ⟨((0, 0), (1, 0)), zero_lt_one⟩

/-- DV26 Theorem 6.8 in time-first coordinates, used only as a parameter.
GUE denotes the intended normalized one-point law. -/
def DVOnePoint (reference : ProbabilityMeasure Field) (GUE : ProbabilityMeasure ℝ) : Prop :=
  reference.map (fun M => M diagonal) = GUE

theorem diagonal_tendsto {P : ℕ → ProbabilityMeasure Field} {reference : ProbabilityMeasure Field}
    {GUE : ProbabilityMeasure ℝ} (hP : Tendsto P atTop (𝓝 reference))
    (hDV : DVOnePoint reference GUE) :
    Tendsto (fun n => (P (2*n)).map (fun M => M diagonal)) atTop (𝓝 GUE) := by
  have heven : Tendsto (fun n : ℕ => 2*n) atTop atTop :=
    tendsto_atTop_mono (fun n => by change n ≤ 2*n; omega) tendsto_id
  rw [← show reference.map (fun M => M diagonal) = GUE from hDV]
  exact ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ (hP.comp heven)
    (continuous_eval_const diagonal)

end LPP.Landscape
