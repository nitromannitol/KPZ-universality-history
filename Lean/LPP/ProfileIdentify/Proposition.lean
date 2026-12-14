module

public import LPP.ProfileIdentify.Ext
public import LPP.ProfileIdentify.Moving
import Mathlib.Tactic.Ring

/-! # Identifying subsequential limits using expected maxima, p. 150 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ProfileIdentify

variable {ι : Type} [Fintype ι] [Nonempty ι]
  {P Q : Law} {u : ℝ} {x b : ι → ℝ}

variable {L K : ℕ → Law} {y : ℕ → ι → ℝ}

def AtSites (L K : ℕ → Law) (y : ℕ → ι → ℝ) (b : ι → ℝ) : Prop :=
  ∀ u : ℝ,
    (∀ᶠ n in atTop, Integrable (pay (y n) b u) (L n : Measure Curve) ∧
      Integrable (pay (y n) b u) (K n : Measure Curve)) ∧
    Tendsto (fun n => (∫ M, pay (y n) b u M ∂(L n : Measure Curve)) -
      (∫ M, pay (y n) b u M ∂(K n : Measure Curve))) atTop (𝓝 0)

def Comparison (L K : ℕ → Law) : Prop :=
  ∀ {ι : Type} [Fintype ι] [Nonempty ι] (x b : ι → ℝ),
    ∃ y : ℕ → ι → ℝ, Tendsto y atTop (𝓝 x) ∧ AtSites L K y b

theorem Comparison.comp (h : Comparison L K) {k : ℕ → ℕ} (hk : Tendsto k atTop atTop) :
    Comparison (L ∘ k) (K ∘ k) := by
  intro I _ _ x b
  obtain ⟨y,hy,hp⟩ := h x b
  exact ⟨y ∘ k,hy.comp hk,fun u => ⟨hk.eventually (hp u).1,(hp u).2.comp hk⟩⟩

theorem AtSites.probe_difference (h : AtSites L K y b) (u : ℝ) :
    Tendsto (fun n => (∫ M, probe (y n) b u M ∂(L n : Measure Curve)) -
      (∫ M, probe (y n) b u M ∂(K n : Measure Curve))) atTop (𝓝 0) := by
  have ht := (h u).2.sub (h 0).2
  rw [sub_zero] at ht
  refine ht.congr' ?_
  filter_upwards [(h u).1,(h 0).1] with n hu h₀
  unfold probe
  rw [integral_sub hu.1 h₀.1,integral_sub hu.2 h₀.2]
  ring

theorem Comparison.limits (h : Comparison L K)
    (hL : Tendsto L atTop (𝓝 P)) (hK : Tendsto K atTop (𝓝 Q)) : P = Q := by
  apply eq_of_probe
  intro I _ _ x b u hu
  obtain ⟨y,hy,hp⟩ := h x b
  exact sub_eq_zero.mp (tendsto_nhds_unique
    ((probe_tendsto hL hy b hu.le).sub (probe_tendsto hK hy b hu.le))
    (hp.probe_difference u))

theorem Comparison.sublimits (h : Comparison L K) {k : ℕ → ℕ} (hk : Tendsto k atTop atTop)
    (hL : Tendsto (L ∘ k) atTop (𝓝 P)) (hK : Tendsto (K ∘ k) atTop (𝓝 Q)) : P = Q :=
  Comparison.limits (@Comparison.comp L K h k hk) hL hK

/-- Only the left sequence needs an explicit tightness bound.
Moving the tested sites is allowed even for each new list of thresholds. -/
theorem tendsto_of_pay
    (ht : IsTightMeasureSet (range fun n => (L n : Measure Curve)))
    (hQ : Tendsto K atTop (𝓝 Q)) (hp : Comparison L K) :
    Tendsto L atTop (𝓝 Q) := by
  apply tendsto_of_subseq_tendsto
  intro k hk
  have hs : IsTightMeasureSet (range fun n => (L (k n) : Measure Curve)) := by
    apply ht.subset
    rintro _ ⟨n,rfl⟩
    exact ⟨k n,rfl⟩
  obtain ⟨P,j,hj,hm⟩ :=
    AhlbergHoffman.WeakLimit.exists_subseq_tendsto_of_isTightMeasureSet (L ∘ k) hs
  have he : P = Q := hp.sublimits (hk.comp hj.tendsto_atTop) hm
    (hQ.comp (hk.comp hj.tendsto_atTop))
  exact ⟨j,he ▸ hm⟩

end LPP.ProfileIdentify
