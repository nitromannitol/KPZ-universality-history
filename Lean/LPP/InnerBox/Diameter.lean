module

public import LPP.InnerBox.Basic
public import LPP.Layer.Upper
public import LPP.Layer.Uniform
public import LPP.Layer.Station
import Mathlib.Tactic.Linarith

/-! # Confinement and small end pieces of the auxiliary geodesics -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox
open Layer Contact LowerTail Shape Directional Slab BlockDensity

private theorem split_visits {a b u y : Site} {π : Path a u} {τ : Path u b}
    (h : (π.append τ).Visits y) :
    (layer y ≤ layer u → π.Visits y) ∧ (layer u ≤ layer y → τ.Visits y) := by
  have hl : layer a ≤ layer y ∧ layer y ≤ layer b := by
    obtain ⟨r,s,_⟩ := h
    exact ⟨layer_mono r.le,layer_mono s.le⟩
  have he : station (π.append τ) (layer y) = y.1 := station_eq_of_visits h
  constructor
  · intro hu
    have he' : station (π.append τ) (layer y) = station π (layer y) := by
      clear h hl he
      induction π with
      | nil => exact (station_first _ hu).trans (station_first _ hu).symm
      | cons _ _ ih => simp only [Path.append,station,ih (τ:=τ) hu]
    have hv := visits_station π hl.1 hu
    rwa [← he',he,site_layer] at hv
  · intro hu
    have hv := visits_station τ hu hl.2
    rwa [← station_append_right π τ hu,he,site_layer] at hv

private theorem diameter_cost {h T X x d θ S D : ℝ}
    (hh : 0 < h) (hT : h ≤ T) (hX : 0 ≤ X) (hx : |x| ≤ 1) (hθ : 0 ≤ θ)
    (he : S ≤ X*(h/T)^θ*Real.log (2+|x|) - d*(T/h)^θ*D) :
    S + d*(T/h)^θ*D ≤ X*Real.log 3 := by
  have ht := hh.trans_le hT
  have hl : (h/T)^θ ≤ 1 := Real.rpow_le_one (by positivity) ((div_le_one ht).mpr hT) hθ
  have hh' : X*(h/T)^θ ≤ X := mul_le_of_le_one_right hX hl
  exact (le_sub_iff_add_le.mp he).trans
    (mul_le_mul hh' (Real.log_le_log (by positivity) (by linarith only [hx]))
      (Real.log_nonneg (by linarith only [abs_nonneg x])) hX)

private theorem short_diam {h T X d θ D : ℝ} (hh : 0 < h) (hT : 0 < T)
    (hd : 0 < d) (he : d*(T/h)^θ*D ≤ X) :
    D ≤ X/d*(h/T)^θ := by
  rw [← inv_div T h,Real.inv_rpow (by positivity : 0 ≤ T/h),← div_eq_mul_inv,← div_mul_eq_div_div]
  exact (le_div_iff₀ (by positivity)).mpr (by rwa [mul_comm D])

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p θ d U R β Y c : ℝ} {T s : ℤ}
    {hT : 0 < T} {ω : ArrayEnv} {a b y : Site}

private theorem path_estimate (hu : Upper μ p hT s c θ d U ω)
    (hθ : 0 < θ) (hU : 0 ≤ U) (π : Path a b)
    (ha : s ≤ layer a) (hb : layer b ≤ s+T) (ht : layer a < layer b)
    (hy : y = a ∨ y = b) (hx : |x (fraction (ρ μ p)) c (width μ p hT) y| ≤ 1) :
    π.centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p hT +
    d*((T:ℝ)/(layer b-layer a:ℤ))^θ*diam (fraction (ρ μ p)) (width μ p hT) π ≤
    U*Real.log 3 :=
  diameter_cost (Int.cast_pos.mpr (sub_pos.mpr ht)) (Int.cast_le.mpr (by omega))
    hU hx hθ.le (hu π ha hb ht y hy)

private theorem path_lower (hf : UniformPairs μ p hT s c R β Y ω)
    (hA : 0 < costScale μ p hT) (hR : 32 ≤ R)
    (ha : s ≤ layer a) (hb : layer b ≤ s+T) (ht : T ≤ 32*(layer b-layer a))
    (hx : |x (fraction (ρ μ p)) c (width μ p hT) a| ≤ 1)
    (hy : |x (fraction (ρ μ p)) c (width μ p hT) b| ≤ 1)
    (π : Path a b) (hg : π.IsGeodesic ω) :
    -Y ≤ π.centeredArrival ω (Shape.slope μ p) (price μ p)/costScale μ p hT := by
  have h : (T:ℝ)/R ≤ (layer b:ℝ)-layer a := by
    refine (div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le (by norm_num) hR).trans ?_
    rw [div_le_iff₀ (by norm_num : (0:ℝ)<32),mul_comm]
    exact_mod_cast ht
  have he := (abs_le.mp (hf.score a b ⟨ha,by omega,hx.trans (by linarith only [hR])⟩
    ⟨by omega,hb,hy.trans (by linarith only [hR])⟩ h π.le)).1
  rwa [K_eq_geodesic_score ω _ _ π.le hg,← neg_mul,← le_div_iff₀ hA] at he

theorem inside_of_pairs (hu : Upper μ p hT s c θ d U ω)
    (hf : UniformPairs μ p hT s c R β Y ω) (hA : 0 < costScale μ p hT) (hR : 32 ≤ R)
    (hθ : 0 < θ) (hd : 0 < d) (hU : 0 ≤ U) {l r : ℤ}
    (hl : s ≤ l) (hr : r ≤ s+T) (ht : T ≤ 32*(r-l)) :
    Inside (x (fraction (ρ μ p)) c (width μ p hT)) l r (1+(U*Real.log 3+Y)/d) ω := by
  intro a b ha hb hx hy π hg y hv
  subst l r
  have h₁ := path_estimate hu hθ hU π hl hr (by omega) (Or.inl rfl) hx
  have h₂ := path_lower hf hA hR hl hr ht hx hy π hg
  have h₃ : 1 ≤ ((T:ℝ)/(layer b-layer a:ℤ))^θ :=
    Real.one_le_rpow ((one_le_div (Int.cast_pos.mpr (by omega))).mpr
      (Int.cast_le.mpr (by omega))) hθ.le
  have h₄ := mul_le_mul_of_nonneg_right (le_mul_of_one_le_right hd.le h₃)
    (diam_nonneg (fraction (ρ μ p)) (width μ p hT) π)
  have h₅ : diam (fraction (ρ μ p)) (width μ p hT) π ≤ (U*Real.log 3+Y)/d :=
    (le_div_iff₀ hd).mpr (by linarith only [h₁,h₂,h₄])
  have he := abs_sub_le_diam (fraction (ρ μ p)) c (width μ p hT) π hv π.visits_start
  linarith only [hx,h₅,(abs_sub_abs_le_abs_sub _ _).trans he]


private theorem two_pieces {H G h g T θ d U Y X Z : ℝ}
    (hh : 0 < h) (hg : 0 < g) (hT : 0 < T) (hd : 0 < d) (hX : 0 ≤ X) (hZ : 0 ≤ Z)
    (h₁ : H + d*(T/h)^θ*X ≤ U) (h₂ : G + d*(T/g)^θ*Z ≤ U) (h₃ : -Y ≤ H+G) :
    X ≤ (2*U+Y)/d*(h/T)^θ ∧ Z ≤ (2*U+Y)/d*(g/T)^θ := by
  have hf : 0 ≤ d*(T/h)^θ*X := by positivity
  have hf' : 0 ≤ d*(T/g)^θ*Z := by positivity
  exact ⟨short_diam hh hT hd (by linarith only [h₁,h₂,h₃,hf']),
    short_diam hg hT hd (by linarith only [h₁,h₂,h₃,hf])⟩

theorem ends_of_pairs (hu : Upper μ p hT s c θ d U ω)
    (hf : UniformPairs μ p hT s c R β Y ω) (hA : 0 < costScale μ p hT) (hR : 32 ≤ R)
    (hθ : 0 < θ) (hd : 0 < d) (hU : 0 ≤ U) (w : Cuts)
    (hl : s ≤ w.l) (hr : w.r ≤ s+T) (ht : T ≤ 32*(w.r-w.l))
    {δ : ℝ}
    (he : ∀ h : ℤ, h = w.u-w.l ∨ h = w.r-w.v →
      (2*(U*Real.log 3)+Y)/d*((h:ℝ)/T)^θ < δ/4) :
    Ends (x (fraction (ρ μ p)) c (width μ p hT)) w δ ω := by
  intro a b ha hb hx hy π hg x' y' hv hw hxy
  let r := if layer x' ≤ w.u then w.u else w.v
  have hlu := w.lu
  have huv := w.uv
  have hvr := w.vr
  have hsplit : (r = w.u ∧ layer x' ≤ r ∧ layer y' ≤ r) ∨
      (r = w.v ∧ r ≤ layer x' ∧ r ≤ layer y') := by
    dsimp only [r]
    split <;> omega
  have hs : ∃ z : Site, layer z = r ∧ π.Visits z :=
    ⟨_,layer_site ..,visits_station π (by omega) (by omega)⟩
  obtain ⟨z,hz,π,τ,rfl⟩ := hs
  have h₁ := path_estimate hu hθ hU π (by omega) (by omega) (by omega) (Or.inl rfl) hx
  have h₂ := path_estimate hu hθ hU τ (by omega) (by omega) (by omega) (Or.inr rfl) hy
  have h₃ := path_lower hf hA hR (by omega) (by omega) (by omega) hx hy _ hg
  rw [Path.centeredArrival_append, add_div] at h₃
  have h₄ := two_pieces (Int.cast_pos.mpr (by omega)) (Int.cast_pos.mpr (by omega))
    (Int.cast_pos.mpr hT) hd (diam_nonneg ..) (diam_nonneg ..) h₁ h₂ h₃
  rcases hsplit with ⟨hu',hx',hy'⟩|⟨hv',hx',hy'⟩
  · exact lt_of_le_of_lt (abs_sub_le_diam _ _ _ π
      ((split_visits hv).1 (by omega)) ((split_visits hw).1 (by omega)))
      (h₄.1.trans_lt (he _ (Or.inl (by omega))))
  · exact lt_of_le_of_lt (abs_sub_le_diam _ _ _ τ
      ((split_visits hv).2 (by omega)) ((split_visits hw).2 (by omega)))
      (h₄.2.trans_lt (he _ (Or.inr (by omega))))

end LPP.InnerBox

