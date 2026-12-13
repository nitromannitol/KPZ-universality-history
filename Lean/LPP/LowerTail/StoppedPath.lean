module

public import LPP.LowerTail.Stopped
public import LPP.LowerTail.FreeUnique

/-! # Pathwise form of the stopped score estimate (3.4), p. 37 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.LowerTail
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {M : ℕ}

/-- An actual path from a prescribed site with a bounded stopping height.
The last paid vertex is followed by an upward step. -/
theorem stopped_path_mean (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) (x : Site)
    {τ : (Site → ℝ) → ℕ} (hτ : Measurable τ)
    (hM : ∀ᵐ ω ∂iid μ, τ ω ∈ Finset.Icc 1 M)
    (hr : ∀ i : ℕ, ∀ ω η, (∀ v : Site, v.2 < x.2 + i → ω v = η v) → (τ ω = i ↔ τ η = i))
    {X : (Site → ℝ) → ℝ} (hx : Integrable X (iid μ))
    (hb : ∀ᵐ ω ∂iid μ, ∃ (y : Site) (a : Path x y),
      y.2 = x.2 + τ ω - 1 ∧ X ω ≤ a.rowScore ω p (price μ p)) :
    (∫ ω, X ω ∂iid μ) ≤ 0 := by
  let f := translate (-x)
  have ht := iid_translate μ (-x)
  have he := integral_map (μ := iid μ) (f := X) ht.measurable.aemeasurable
    (by rw [ht.map_eq]; exact hx.aestronglyMeasurable)
  rw [ht.map_eq] at he
  rw [he]
  refine stopped_mean hμ hp (τ := τ ∘ f) (hτ.comp ht.measurable)
    (ht.quasiMeasurePreserving.ae hM) ?_ (ht.integrable_comp_of_integrable hx) ?_
  · intro i ω η h
    exact hr i _ _ (fun v hv => h (v + -x) (by simp; omega))
  · have hall : ∀ᵐ ω ∂iid μ, ∀ n : ℕ, ∀ hn : 0 < (n:ℤ),
        freeValue ω p (price μ p) hn = ↑(freeScore p (price μ p) hn ω) :=
      ae_all_iff.mpr fun _ => ae_all_iff.mpr fun hn => (freeScore_spec hμ hp hn).1
    filter_upwards [ht.quasiMeasurePreserving.ae hb, ht.quasiMeasurePreserving.ae hM,
      hall] with ω hω hM' hh
    obtain ⟨y,a,hy,ha⟩ := hω
    have hpos : 0 < τ (f ω) := (Finset.mem_Icc.mp hM').1
    have hn := Int.natCast_pos.mpr hpos
    refine (ha.trans (a.rowScore_le _ _ _)).trans ?_
    rw [rowValue_translate _ _ _ hn a.le hy]
    have htr : translate x (translate (-x) ω) = ω := by funext v; simp [translate,add_assoc]
    change endpointValue (translate x (translate (-x) ω)) _ _ hn _ ≤ atHeight _ _ (τ (f ω)) ω
    rw [htr, atHeight_pos _ _ hpos]
    have hcol : 0 ≤ y.1 - x.1 := sub_nonneg.mpr a.le.1
    obtain ⟨j,hj⟩ := Int.eq_ofNat_of_zero_le hcol
    have hu := (free_le_iff (hh _ hn) _).mp le_rfl j
    simpa only [hj] using hu

/-- The auxiliary seed is independent of the weight field. The choice of
path may use all slabs up to and including the last one. -/
theorem randomized_stopped_path (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) (x : Site)
    {Ω : Type*} [MeasurableSpace Ω] (ν : Measure Ω) [IsProbabilityMeasure ν]
    {τ : Ω × (Site → ℝ) → ℕ} (hτ : Measurable τ)
    (hM : ∀ᵐ z ∂ν.prod (iid μ), τ z ∈ Finset.Icc 1 M)
    (hr : ∀ s, ∀ i : ℕ, ∀ ω η, (∀ v : Site, v.2 < x.2 + i → ω v = η v) →
      (τ (s,ω) = i ↔ τ (s,η) = i))
    {X : Ω × (Site → ℝ) → ℝ} (hx : Integrable X (ν.prod (iid μ)))
    (hb : ∀ᵐ z ∂ν.prod (iid μ), ∃ (y : Site) (a : Path x y),
      y.2 = x.2 + τ z - 1 ∧ X z ≤ a.rowScore z.2 p (price μ p)) :
    (∫ z, X z ∂ν.prod (iid μ)) ≤ 0 := by
  rw [integral_prod _ hx]
  refine integral_nonpos_of_ae ?_
  filter_upwards [hx.prod_right_ae, Measure.ae_ae_of_ae_prod hM,
    Measure.ae_ae_of_ae_prod hb] with s hi hs he
  exact stopped_path_mean hμ hp x (τ := fun ω => τ (s,ω))
    (hτ.comp (measurable_const.prodMk measurable_id)) hs (hr s) hi he

end LPP.LowerTail
