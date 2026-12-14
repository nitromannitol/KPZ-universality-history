module

public import LPP.CommonPrefix.Middle
public import LPP.Reward.Success
public import LPP.Reward.Rounded
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Charging complete reward traversals and bounding all other pieces -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Layer LocalKernel RewardTubes

def Earns (f : Frame) (π : Trace) (u v a b : ℤ) (r β y : ℝ) : Prop :=
  u ≤ a ∧ b ≤ v ∧
  (∃ t ∈ Icc a b, vertex π t ∈ tube f.g.v y f.g.W β) ∧
  ∀ t ∈ Icc a b, vertex π t ∈ tube f.g.v y f.g.W r

def prize (f : Frame) (ω : ArrayEnv) (a b : ℤ) (r y : ℝ) : ℝ :=
  freeMax a b f.d f.b f.A f.g.v y f.g.W r ω

def Safe (f : Frame) (ω : ArrayEnv) (a b : ℤ) (r β : ℝ) (Z : Finset ℝ) : Prop :=
  Reward.Safe a b f.d f.b f.A f.g.v (f.g.intercept f.c) f.g.W r β f.γ 2 Z ω

def Inside (f : Frame) (r : ℝ) (Z : Finset ℝ) : Prop :=
  ∀ y ∈ Z, ∀ p ∈ tube f.g.v y f.g.W r, |f.X p| ≤ 2

variable {r β y : ℝ} {Z : Finset ℝ}

theorem X_eq (f : Frame) (p : Site) :
    f.X p = x f.g.v (f.g.intercept f.c) f.g.W p := f.g.X_eq f.c p

theorem spent (hg : f.Good) (he : Edges f π u v a b) (hin : Inside f r Z)
    (hy : y ∈ Z) (hs : u ≤ s) (ht : t ≤ v) (hst : s < t) (h₁ : a ≤ s) (h₂ : t ≤ b)
    (h₃ : s = u ∨ s = a) (h₄ : t = v ∨ t = b)
    (p : Path (vertex π s) (vertex π t)) (hπ : EqOn (station p) π (Icc s t))
    (hc : ∃ w, p.Visits w ∧ w ∈ tube f.g.v y f.g.W β)
    (hp : Stays (tube f.g.v y f.g.W r) p) :
    s = a ∧ t = b ∧ Earns f π u v a b r β y := by
  obtain ⟨h₅,h₆⟩ := endpoints he hst h₁ h₂ h₃ h₄
  have hD : 2 < f.g.D-1 := by linarith only [hg.wide,hg.twenty]
  have ha := h₅.resolve_right (not_le.mpr ((hin y hy _ (hp p.visits_start)).trans_lt hD))
  have hb := h₆.resolve_right (not_le.mpr ((hin y hy _ (hp p.visits_end)).trans_lt hD))
  subst a b
  refine ⟨rfl,rfl,hs,ht,?_,fun t ht => hp (Walk.visit p hπ ht)⟩
  obtain ⟨w,hw,hw'⟩ := hc
  have hh : layer w ∈ Icc s t := by
    have hh := (visits_site_iff p).mp (show p.Visits (site w.1 (layer w)) by rwa [site_layer])
    exact ⟨by simpa using hh.1,by simpa using hh.2.1⟩
  refine ⟨layer w,hh,?_⟩
  rw [vertex,← hπ hh,station_eq_of_visits hw,site_layer]
  exact hw'

theorem pay_prize (hg : f.Good) (hA : 0 < f.A) (hb : f.b₀ ≤ 1) (hr : r ≤ 1/2)
    (p : Path (vertex π s) (vertex π t))
    (hp : Stays (tube f.g.v y f.g.W r) p) (hmax : prize f ω s t r y ≤ M) :
    p.centeredArrival ω f.d f.b / f.A ≤ 1+M -
      f.b₀*|f.X (vertex π s)-f.X (vertex π t)| + f.γ*|f.X (vertex π s)| := by
  have hl := (le_freeMax f.d f.b ω hA hg.grid.W_pos (Walk.layer_vertex π s)
    (Walk.layer_vertex π t) hp).trans hmax
  have hd : |f.X (vertex π s)-f.X (vertex π t)| ≤ 1 := by
    rw [X_eq,X_eq,x_sub_x _ _ y]
    exact (abs_sub ..).trans ((add_le_add (hp p.visits_start) (hp p.visits_end)).trans
      (by linarith only [hr]))
  have hh := mul_nonneg hg.tilt.1 (abs_nonneg (f.X (vertex π s)))
  linarith only [hl,hh,mul_le_mul hb hd (abs_nonneg _) zero_le_one]

theorem reward_piece (hg : f.Good) (hA : 0 < f.A) (hb : f.b₀ ≤ 1) (hr : r ≤ 1/2)
    (ho : Candidate f.g f.c o) (ha : b ≤ f.l ∨ f.r ≤ a)
    (hπ : Valid o u v π) (he : Edges f π u v a b)
    (hin : Inside f r Z) (hf : Safe f ω a b r β Z)
    (hM : 0 ≤ M) (hmax : ∀ y ∈ Z, Earns f π u v a b r β y → prize f ω a b r y ≤ M) :
    Piece f μ o ω π u v a b 1 (1+M) := by
  have hn : 0 ≤ 1+M := by positivity
  refine ⟨hn,?_⟩
  intro s t hs hst ht h₁ h₂ h₃ h₄
  rcases hst.eq_or_lt with rfl|hlt
  · exact zero hg hn
  have hclean := clean hg ho (by omega : t ≤ f.l ∨ f.r ≤ s)
  obtain ⟨p,hp,heq⟩ := (hclean.valid.mp (hπ.sub hs ht)).ordinary hlt.le μ ω f.d f.b f.A
  apply Estimate.one hg
  rw [Frame.score,hclean.energy,heq]
  have ha' : a ≤ layer (vertex π s) := by simpa
  have hb' : layer (vertex π t) ≤ b := by simpa
  have hd : f.b₀*|f.X (vertex π s)-f.X (vertex π t)| ≤ 2*diam f.g.v f.g.W p := by
    rw [X_eq,X_eq]
    exact mul_le_mul (by linarith only [hb]) (abs_sub_le_diam _ _ _ p p.visits_start p.visits_end)
      (abs_nonneg _) (by norm_num)
  by_cases hc : ∃ w, p.Visits w ∧ w ∈ Reward.region f.g.v f.g.W β Z
  · obtain ⟨w,hw,hz⟩ := hc
    obtain ⟨y,hy,htube⟩ := mem_iUnion₂.mp hz
    have hc' : ∃ w, p.Visits w ∧ w ∈ tube f.g.v y f.g.W β := ⟨w,hw,htube⟩
    by_cases hstay : Stays (tube f.g.v y f.g.W r) p
    · obtain ⟨rfl,rfl,hh⟩ := spent hg he hin hy hs ht hlt h₁ h₂ h₃ h₄ p hp hc' hstay
      exact pay_prize hg hA hb hr p hstay (hmax y hy hh)
    linarith only [hd,hM,hf.2 y hy _ _ p ha' hb' hc' hstay,
      mul_nonneg hg.tilt.1 (abs_nonneg (f.X (vertex π s)))]
  have hl := hf.1 _ _ p ha' hb' (fun w hw' => fun hh => hc ⟨w,hw',hh⟩)
  rw [← X_eq] at hl
  linarith only [hd,hM,hl,hg.tilt.2,hb]

end LPP.CommonPrefix
