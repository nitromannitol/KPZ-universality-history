module

public import LPP.Layer.UniformAnchor
public import LPP.Layer.Prescribed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Restricting a long path to arbitrary cuts in the moving window -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c θ d R B : ℝ}
    {s T : ℤ} {hT : 0 < T} {a b : Site} {ω : Site → ℝ}

theorem crossCuts_of_long (hA : 0 < costScale μ p hT)
    (hu : Upper μ p hT s c θ d R ω) (hθ : 0 < θ) (hd : 0 < d) (hR : 1 ≤ R)
    (ha : layer a = s) (hb : layer b = s+T)
    (hx : |x (fraction (Contact.ρ μ p)) c (width μ p hT) a| ≤ 1)
    (hy : |x (fraction (Contact.ρ μ p)) c (width μ p hT) b| ≤ 1)
    (h : a ≤ b) (hscore : -(B*R)*costScale μ p hT ≤
      K ω (Shape.slope μ p) (price μ p) h) :
    CrossCuts μ p hT s c ((1+(B+2)/d)*R) ((B+4)*R) ω := by
  let A := costScale μ p hT
  let v := fraction (Contact.ρ μ p)
  let W : ℝ := width μ p hT
  have hR' := zero_le_one.trans hR
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  rw [K_eq_geodesic_score ω _ _ h hπ] at hscore
  have hl : d * diam v W π ≤ (B+2)*R := by
    have h₁ := hu.coarse hθ hd hR' π ha.ge hb.le a (.inl rfl)
    have h₂ := mul_le_mul_of_nonneg_left hx hR'
    have h₃ := (le_div_iff₀ hA).mpr hscore
    linarith only [h₁,h₂,h₃]
  have hv (u : Site) (hu : π.Visits u) :
      inWindow v c W ((1+(B+2)/d)*R) s T u := by
    have hdu := abs_sub_le_diam v c W π hu π.visits_start
    have hu' : |x v c W u| ≤ diam v W π + 1 :=
      by linarith only [(abs_sub_abs_le_abs_sub _ _).trans hdu,hx]
    obtain ⟨q,r,_⟩ := hu
    refine ⟨ha.ge.trans (layer_mono q.le),(layer_mono r.le).trans hb.le,?_⟩
    rw [add_mul,one_mul,div_mul_eq_mul_div]
    have hdia := (le_div_iff₀' hd).mpr hl
    linarith only [hu',hdia,hR]
  intro r t hr hrt ht
  let i := site (station π r) r
  have hi : layer i = r := layer_site ..
  have hvi : π.Visits i := visits_station π (by omega) (by omega)
  have hwi := hv i hvi
  obtain ⟨l,k,he⟩ := hvi
  let j := site (station k t) t
  have hj : layer j = t := layer_site ..
  have hvj : k.Visits j := visits_station k (by omega) (by omega)
  obtain ⟨u,w,hk⟩ := hvj
  have hwj := hv j ⟨l.append u,w,by rw [he,hk,Path.append_assoc]⟩
  refine ⟨i,j,hwi,hwj,hi,hj,u.le,?_⟩
  have h₁ := hu.coarse hθ hd hR' l ha.ge (by omega) a (.inl rfl)
  have h₂ := hu.coarse hθ hd hR' w (by omega) hb.le b (.inr rfl)
  have hu₁ : l.centeredArrival ω (Shape.slope μ p) (price μ p) ≤ 2*R*A := by
    refine (div_le_iff₀ hA).mp (h₁.trans ?_)
    linarith only [mul_le_mul_of_nonneg_left hx hR',mul_nonneg hd.le (diam_nonneg v W l)]
  have hu₂ : w.centeredArrival ω (Shape.slope μ p) (price μ p) ≤ 2*R*A := by
    refine (div_le_iff₀ hA).mp (h₂.trans ?_)
    linarith only [mul_le_mul_of_nonneg_left hy hR',mul_nonneg hd.le (diam_nonneg v W w)]
  rw [he,hk,Path.centeredArrival_append,Path.centeredArrival_append] at hscore
  refine le_trans ?_ (centeredArrival_le_K ω _ _ u)
  linarith only [hu₁,hu₂,hscore]

end LPP.Layer
