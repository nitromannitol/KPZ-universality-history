module

public import LPP.LastRectangle.Shift
public import LPP.LastRectangle.Upper
import Mathlib.Tactic.Linarith

/-! # The two same-side lower bounds in a short rectangle -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.LastRectangle
open BlockDensity RewardTubes CommonPrefix Priced Layer Slab LowerTail
open Walk (Trace vertex Valid energy velocity)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B γ z M δ d θ ε : ℝ}
    {q : Plan} {s t T : ℤ} {hT : 0 < T} {ω : ArrayEnv}

omit [IsProbabilityMeasure μ] in
theorem leg_of_kernel (hq : q.Sized) {x y : Site} (h : x ≤ y)
    (hk : -q.f.A ≤ K ω q.f.d q.f.b h) :
    q.Leg μ none ω x y (-1) := by
  obtain ⟨π,hπ⟩ := exists_arrival_geodesic ω h
  have he := K_eq_geodesic_score ω q.f.d q.f.b h ((π.isGeodesic_iff_arrival ω).mpr hπ)
  refine ⟨station π,⟨layer_mono h,Walk.station_valid π,station_first π le_rfl,
    station_last π le_rfl⟩,?_⟩
  rw [InnerBox.Frame.score,Walk.energy_station,← he,le_div_iff₀ hq.cost,neg_one_mul]
  exact hk

theorem lower_of_pair (hq : q.Sized) (hv : q.f.g.v = velocity μ p)
    (hd : q.f.d = Shape.slope μ p) (hb : q.f.b = Shape.price μ p)
    (ht : q.sr = T) {Y : ℝ} (hc : Y*costScale μ p hT ≤ q.f.A)
    (hw : 0 < (width μ p hT:ℝ)) (ha : 2*q.α*q.f.g.W ≤ width μ p hT)
    (hg : ∀ c, WindowCommunicates μ p hT q.t₃ c 2)
    (hu : ∀ i, UniformPairs μ p hT q.t₃ (line q (q.side i)) 2 θ Y ω) :
    ω ∈ lower μ q := by
  intro i x y hx hy hx' hy'
  have h₀ : q.s₁ = q.t₃+T := congrArg (q.t₃+·) ht
  let c := line q (q.side i)
  have h₁ : inWindow (velocity μ p) c (width μ p hT) 2 q.t₃ T x := by
    rw [← hv]
    exact ⟨hx.ge,by omega,(small_window hq hw ha hx').trans one_le_two⟩
  have h₂ : inWindow (velocity μ p) c (width μ p hT) 2 q.t₃ T y := by
    rw [← hv]
    exact ⟨by omega,by omega,(small_window hq hw ha hy').trans one_le_two⟩
  have hl : (T:ℝ)/2 ≤ (layer y:ℝ)-layer x := by
    rw [hy,h₀,hx,Int.cast_add]
    linarith only [(Int.cast_pos (R:=ℝ)).mpr hT]
  have h := hg c x y h₁ h₂ hl
  apply leg_of_kernel hq h
  rw [hd,hb]
  exact (abs_le.mp (((hu i).score x y h₁ h₂ hl h).trans hc)).1

theorem lower_small (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hε : 0 < ε) :
    ∃ (Y : ℝ) (T₀ : ℤ), 0 < Y ∧ 0 < T₀ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
    ∀ {q : Plan}, q.Sized → q.f.g.v = velocity μ p → q.f.d = Shape.slope μ p →
    q.f.b = Shape.price μ p → q.sr = T → 2*q.α*q.f.g.W ≤ width μ p hT →
    Y*costScale μ p hT ≤ q.f.A → (iid μ).real (lower μ q)ᶜ ≤ ε := by
  obtain ⟨θ,D,c,χ,_,_,hc,hχ,h⟩ := fixed_tail hμ hp₀ hI hα hB
  obtain ⟨M,hM,hu⟩ := h 2 le_rfl
  obtain ⟨Y,hY,he⟩ := cutoff hχ hc D (half_pos hε)
  obtain ⟨N,P,hN,_,hg⟩ := window_communicates hμ hp₀ hI
  have hY' := zero_lt_one.trans_le hY
  refine ⟨M*Y,⌈N*2^P⌉,by positivity,Int.ceil_pos.mpr (by positivity),?_⟩
  intro p hp T hT h₀ hr q hq hv hd hb ht ha hs
  have hw : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have h₁ (i : Bool) :=
    (hu p hp hT hr q.t₃ (line q (q.side i)) Y hY).trans he
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((measureReal_union_le ..).trans ((add_le_add (h₁ false) (h₁ true)).trans_eq (add_halves _)))
  intro ω hn
  by_contra he
  obtain ⟨h₁,h₂⟩ := not_or.mp he
  apply hn
  exact lower_of_pair (θ:=θ) hq hv hd hb ht hs hw ha
    (hg p hp hT 2 one_le_two (Int.ceil_le.mp h₀) q.t₃)
    (by intro i; cases i; exact not_not.mp h₁; exact not_not.mp h₂)

end LPP.LastRectangle
