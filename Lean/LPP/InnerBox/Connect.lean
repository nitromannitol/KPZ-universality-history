module

public import LPP.InnerBox.Frame
import Mathlib.Tactic.Linarith

/-! # Connections around a freely filled inner rectangle, p. 121 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox.Frame
open BlockDensity BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable (f : Frame)

/-- A connection within the lateral reporting window. -/
def Travel (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (p q : Site) (E : ℝ) : Prop :=
  ∃ π : Trace, Connects o p q π ∧ Within f.X (layer p) (layer q) f.g.D π ∧
    E ≤ f.score μ o ω (layer p) (layer q) π

variable {f} {μ : Measure ℝ} {o : Option Site} {ξ ω : ArrayEnv} {p q z : Site}
    {u F G : ℝ} {π : Trace}

theorem Travel.mono (h : f.Travel μ o ω p q F) (he : G ≤ F) : f.Travel μ o ω p q G := by
  obtain ⟨π,hπ,hx,hs⟩ := h
  exact ⟨π,hπ,hx,he.trans hs⟩

theorem Travel.join (h : f.Travel μ o ω p q F) (k : f.Travel μ o ω q z G) :
    f.Travel μ o ω p z (F+G) := by
  obtain ⟨π,hπ,hx,hs⟩ := h
  obtain ⟨τ,hτ,hy,ht⟩ := k
  have he := hπ.last.trans hτ.first.symm
  refine ⟨_,hπ.splice hτ,?_,?_⟩
  · intro r hr
    rcases le_total r (layer q) with h|h
    · rw [vertex,Walk.left _ _ h]
      exact hx r ⟨hr.1,h⟩
    rw [vertex,Walk.right he h]
    exact hy r ⟨h,hr.2⟩
  rw [score,Walk.energy_splice _ _ _ _ _ _ hπ.time hτ.time he]
  exact add_le_add hs ht

theorem Completion.main_leg (hc : f.Completion μ o ξ) (hg : f.Good)
    (hf : f.Filling ξ ω) (hp : f.l ≤ layer p) (hq : layer q ≤ f.r)
    (hm : f.m ≤ (layer q:ℝ)-layer p) (hx : |f.X p| ≤ f.R+3) (hy : |f.X q| ≤ f.R+3)
    (ho : layer q ≤ f.lo ∨ f.hi ≤ layer p) :
    f.Travel μ o ω p q (-f.C₁) := by
  obtain ⟨π,hπ,hl,hr,hs⟩ := hc.main.lower p q hp hq hm hx hy
  have ht : layer p ≤ layer q := Int.cast_le.mp (sub_nonneg.mp (hg.time.le.trans hm) :
    (layer p:ℝ) ≤ layer q)
  have hk : Connects o p q π := ⟨ht,hπ,hl,hr⟩
  refine ⟨π,hk,?_,?_⟩
  · intro i hi
    have he := hc.main.upper _ _ hp ht hq π hπ i hi _ (left_mem_Icc.mpr ht)
    rw [hk.vertex_first] at he
    have hh := (abs_sub_abs_le_abs_sub (f.X (vertex π i)) (f.X p))
    apply le_of_mul_le_mul_left _ hg.rate
    linarith only [he,hs,hg.localize,mul_le_mul_of_nonneg_left hx hg.tilt.1,
      mul_le_mul_of_nonneg_left (hh.trans (le_refl _)) hg.rate.le,mul_le_mul_of_nonneg_left hx hg.rate.le]
  rw [← hf.eq hp hq]
  · exact hs
  · intro i hi h
    have h' := h.1
    rw [Walk.layer_vertex,mem_Icc] at h'
    have := hg.margin
    obtain ⟨_,_⟩ := hi
    omega

theorem Completion.side_leg (hc : f.Completion μ o ξ) (hg : f.Good)
    (hu : |u| = f.R ∨ |u| = 2*f.R)
    (hp : f.l ≤ layer p) (hq : layer q ≤ f.r)
    (hm : f.m ≤ (layer q:ℝ)-layer p) (hx : |f.X p-u| ≤ 1) (hy : |f.X q-u| ≤ 1) :
    ∃ π : Trace, Connects o p q π ∧ -f.C₀ ≤ f.score μ o ξ (layer p) (layer q) π ∧
      ∀ i ∈ Icc (layer p) (layer q), |f.X (vertex π i)-u| ≤ f.R/2 := by
  have h := hc.side u hu
  obtain ⟨π,hπ,hl,hr,hs⟩ := h.lower p q hp hq hm (hx.trans (by norm_num)) (hy.trans (by norm_num))
  have ht : layer p ≤ layer q := Int.cast_le.mp (sub_nonneg.mp (hg.time.le.trans hm) :
    (layer p:ℝ) ≤ layer q)
  have hk : Connects o p q π := ⟨ht,hπ,hl,hr⟩
  refine ⟨π,hk,hs,?_⟩
  intro i hi
  have he := h.upper _ _ hp ht hq π hπ i hi _ (left_mem_Icc.mpr ht)
  rw [hk.vertex_first] at he
  have hh := abs_sub_abs_le_abs_sub (f.X (vertex π i)-u) (f.X p-u)
  apply le_of_mul_le_mul_left _ hg.rate
  linarith only [he,hs,hg.narrow,mul_le_mul_of_nonneg_left hx hg.tilt.1,hg.tilt.2,
    mul_le_mul_of_nonneg_left hh hg.rate.le,mul_le_mul_of_nonneg_left hx hg.rate.le,
    mul_le_mul_of_nonneg_left hg.twenty hg.rate.le,hg.rate]


theorem Good.outside (hg : f.Good) (hu : f.R ≤ |u|) (hz : |f.X z-u| ≤ f.R/2) :
    z ∉ f.small := by
  intro h
  have hx := abs_sub_abs_le_abs_sub u (f.X z)
  rw [abs_sub_comm] at hx
  linarith only [hx,hz,h.2,hg.radius,hg.twenty,hu]

theorem Completion.side_travel (hc : f.Completion μ o ξ) (hg : f.Good)
    (hf : f.Filling ξ ω) (hu : |u| = f.R)
    (hp : f.l ≤ layer p) (hq : layer q ≤ f.r)
    (hm : f.m ≤ (layer q:ℝ)-layer p) (hx : |f.X p-u| ≤ 1) (hy : |f.X q-u| ≤ 1) :
    f.Travel μ o ω p q (-f.C₀) := by
  obtain ⟨π,hπ,hs,hx⟩ := hc.side_leg hg (Or.inl hu) hp hq hm hx hy
  refine ⟨π,hπ,?_,?_⟩
  · intro i hi
    linarith only [(abs_sub_abs_le_abs_sub ..).trans (hx i hi),hu,hg.wide,hg.pos]
  rw [← hf.eq hp hq (fun i hi => hg.outside hu.ge (hx i ⟨hi.1.le,hi.2⟩))]
  exact hs

theorem Completion.to_entry (hc : f.Completion μ o ξ) (hg : f.Good)
    (hf : f.Filling ξ ω) (hp : layer p = f.l) (hx : |f.X p| ≤ 2) (hq : f.entry q) :
    f.Travel μ o ω p q (-f.C₀-f.C₁) := by
  obtain ⟨_,_,_,hr,_⟩ := hg.times
  have h₀ := hg.margin
  obtain ⟨⟨hl,ht⟩,hy,he⟩ := hq
  have hy' := ht.trans hr.le
  have hx' : |f.X p| ≤ f.R+3 := by linarith only [hx,hg.twenty]
  rcases he with he|⟨u,hu,hw⟩
  · refine (hc.main_leg hg hf hp.ge hy' (hg.gap.trans ?_) hx' (by linarith only [hy])
      (Or.inl he.le)).mono (by linarith only [hg.side])
    rw [he,hp,lo]
    exact_mod_cast (show f.a ≤ f.l+2*f.a-f.l by omega)
  obtain ⟨z,hz,hz'⟩ := hg.near (f.l+f.a) u
  have hj : |f.X z| ≤ f.R+3 := by
    linarith only [(abs_sub_abs_le_abs_sub ..).trans hz',hu]
  rw [lo] at hl
  have h₁ : (f.a:ℝ) ≤ (layer z:ℝ)-layer p := by
    exact_mod_cast (show f.a ≤ layer z-layer p by omega)
  have h₂ : (f.a:ℝ) ≤ (layer q:ℝ)-layer z := by
    exact_mod_cast (show f.a ≤ layer q-layer z by omega)
  have ha := hc.main_leg hg hf hp.ge (by omega) (hg.gap.trans h₁) hx' hj
    (Or.inl (by rw [lo]; omega))
  have hb := hc.side_travel hg hf hu (by omega) hy' (hg.gap.trans h₂) hz' hw
  exact (ha.join hb).mono (by linarith)

theorem Completion.from_exit (hc : f.Completion μ o ξ) (hg : f.Good)
    (hf : f.Filling ξ ω) (hp : f.exit p) (hq : layer q = f.r) (hy : |f.X q| ≤ 2) :
    f.Travel μ o ω p q (-f.C₀-f.C₁) := by
  obtain ⟨_,hs,_,_,_⟩ := hg.times
  have h₀ := hg.margin
  obtain ⟨⟨hl,ht⟩,hx,he⟩ := hp
  have hx' := hs.le.trans hl
  have hy' : |f.X q| ≤ f.R+3 := by linarith only [hy,hg.twenty]
  rcases he with he|⟨u,hu,hw⟩
  · refine (hc.main_leg hg hf hx' hq.le (hg.gap.trans ?_) (by linarith only [hx]) hy'
      (Or.inr he.ge)).mono (by linarith only [hg.side])
    rw [he,hq,hi]
    exact_mod_cast (show f.a ≤ f.r-(f.r-2*f.a) by omega)
  obtain ⟨z,hz,hz'⟩ := hg.near (f.r-f.a) u
  have hj : |f.X z| ≤ f.R+3 := by
    linarith only [(abs_sub_abs_le_abs_sub ..).trans hz',hu]
  rw [hi] at ht
  have h₁ : (f.a:ℝ) ≤ (layer z:ℝ)-layer p := by
    exact_mod_cast (show f.a ≤ layer z-layer p by omega)
  have h₂ : (f.a:ℝ) ≤ (layer q:ℝ)-layer z := by
    exact_mod_cast (show f.a ≤ layer q-layer z by omega)
  have ha := hc.side_travel hg hf hu hx' (by omega) (hg.gap.trans h₁) hw hz'
  have hb := hc.main_leg hg hf (by omega) hq.le (hg.gap.trans h₂) hj hy'
    (Or.inr (by rw [hi]; omega))
  exact (ha.join hb).mono (by linarith)

end LPP.InnerBox.Frame

