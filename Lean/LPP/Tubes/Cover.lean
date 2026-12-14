module

public import LPP.Tubes.Grid
public import LPP.Separation.Score
public import LPP.ApproxScale.ShortEvents
import Mathlib.Tactic.Linarith

/-! # From high path separation to deterministic paired tubes, p. 102 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.Tubes
open Alternation Layer LocalKernel BlockDensity Separation
open Shape LowerTail Directional Contact

variable {D M θ δ v c W d q A : ℝ} {m : ℕ} {T i j k l : ℤ}
    {π : Path (site i 0) (site j T)} {τ : Path (site k 0) (site l T)}
    {G : Finset ℝ} {ω : ArrayEnv}

private theorem in_grid (hπ : Stays (tube v c W D) π)
    (hg : ∀ y : ℝ, |y| ≤ D → ∃ z ∈ G, |y-z| ≤ δ/100)
    {s : ℤ} (hs : s ∈ Icc (0:ℤ) T) :
    ∃ y ∈ G, |pos v c W π s - y| ≤ δ/100 := by
  apply hg
  exact hπ (visits_station π (by rw [layer_site]; exact hs.1)
    (by rw [layer_site]; exact hs.2))

private theorem follows_center (hT : 0 < T) (hA : 0 < A) (hδ : 0 < δ)
    (hm : 0 < m) (hsize : 2*(m:ℤ) ≤ T)
    (hM : 0 ≤ M) (hθ : 0 < θ) (hm' : M*(2/(m:ℝ))^θ ≤ δ/100)
    (hr : Regular ω d q A v c W D M θ T)
    (hπ : Stays (tube v c W D) π) (hπ' : π.IsGeodesic ω)
    {n : Fin m} {s t : ℤ}
    (hs : s ∈ Icc (time T m n.val) (time T m (n.val+1)))
    (ht : t ∈ Icc (time T m n.val) (time T m (n.val+1)))
    {y : ℝ} (hy : |pos v c W π s - y| ≤ δ/100) :
    |pos v c W π t - y| ≤ δ/8/2 := by
  have hn : Near ω d q A 4 π := by
    rw [Near,K_eq_geodesic_score ω d q π.le hπ']
    exact sub_le_self _ (by positivity)
  have hin : |x v c W (site i 0)| ≤ D := hπ π.visits_start
  have hout : |x v c W (site j T)| ≤ D := hπ π.visits_end
  have h := (hr π (layer_site ..) (layer_site ..) (by linarith only [hin])
    (by linarith only [hout]) hn).2
  have hh := mesh_control hT hm hsize hM hθ hm' h hs ht
  exact (abs_sub_le _ _ _).trans ((add_le_add hh hy).trans (by linarith only [hδ]))

theorem listed_of_separated (hT : 0 < T) (hA : 0 < A) (hδ : 0 < δ)
    (hm : 0 < m) (hsize : 2*(m:ℤ) ≤ T)
    (hM : 0 ≤ M) (hθ : 0 < θ) (hm' : M*(2/(m:ℝ))^θ ≤ δ/100)
    (hr : Regular ω d q A v c W D M θ T)
    (hg : ∀ y : ℝ, |y| ≤ D → ∃ z ∈ G, |y-z| ≤ δ/100)
    (hπ : Stays (tube v c W D) π) (hπ' : π.IsGeodesic ω)
    (hτ : Stays (tube v c W D) τ) (hτ' : τ.IsGeodesic ω)
    {s : ℤ} (hs : s ∈ Icc (0:ℤ) T)
    (hsep : δ < |pos v c W π s - pos v c W τ s|) :
    Listed T v c W m (δ/8) G π τ := by
  obtain ⟨n,hs'⟩ := time_cover hm hs
  obtain ⟨y,hy,hy'⟩ := in_grid hπ hg hs
  obtain ⟨z,hz,hz'⟩ := in_grid hτ hg hs
  refine ⟨n,y,hy,z,hz,?_,fun t ht => ⟨?_,?_⟩⟩
  · rw [abs_sub_comm] at hz'
    linarith only [hδ,hsep,hy',hz',abs_sub_le (pos v c W π s) y (pos v c W τ s),
      abs_sub_le y z (pos v c W τ s)]
  · exact follows_center hT hA hδ hm hsize hM hθ hm' hr hπ hπ' hs' ht hy'
  exact follows_center hT hA hδ hm hsize hM hθ hm' hr hτ hτ' hs' ht hz'

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p X ξ : ℝ}
    {hT : 0 < T}

theorem captured_of_no_hit
    (hA : 0 < costScale μ p hT) (hD : 1 ≤ D) (hδ : 0 < δ)
    (hm : 0 < m) (hsize : 2*(m:ℤ) ≤ T)
    (hM : 0 ≤ M) (hθ : 0 < θ) (hm' : M*(2/(m:ℝ))^θ ≤ δ/100)
    (hr : Regular ω (Shape.slope μ p) (price μ p) (costScale μ p hT)
      (fraction (ρ μ p)) c (width μ p hT) D M θ T)
    (hg : ∀ y : ℝ, |y| ≤ D → ∃ z ∈ G, |y-z| ≤ δ/100)
    (hu : UniformPairs μ p hT 0 c (D+1) ξ X ω)
    (hno : ω ∉ disjointHit T (Shape.slope μ p) (price μ p) (costScale μ p hT)
      (fraction (ρ μ p)) c (width μ p hT) (max D X) δ) :
    Captured T (fraction (ρ μ p)) c (width μ p hT) D m (δ/8) G ω := by
  intro i j k l π τ hπ hτ hd hπ' hτ'
  let v := fraction (ρ μ p)
  let W : ℝ := width μ p hT
  have hi : |x v c W (site i 0)| ≤ D := hπ π.visits_start
  have hj : |x v c W (site j T)| ≤ D := hπ π.visits_end
  have hk : |x v c W (site k 0)| ≤ D := hτ τ.visits_start
  have hl : |x v c W (site l T)| ≤ D := hτ τ.visits_end
  have hsep : ¬ ∀ s ∈ Icc (0:ℤ) T, |pos v c W π s - pos v c W τ s| ≤ δ := by
    intro h
    have hh : D ≤ max D X := le_max_left ..
    have hlow : -(max D X)*costScale μ p hT ≤ -(X*costScale μ p hT) := by
      rw [neg_mul]
      exact neg_le_neg (mul_le_mul_of_nonneg_right (le_max_right ..) hA.le)
    refine hno ⟨i,j,k,l,π,τ,hi.trans hh,hj.trans hh,hk.trans hh,hl.trans hh,?_,?_,h,hd⟩
    · rw [← K_eq_geodesic_score ω _ _ π.le hπ']
      exact hlow.trans (abs_le.mp (uniform_score hD hu hi hj π.le)).1
    rw [← K_eq_geodesic_score ω _ _ τ.le hτ']
    exact hlow.trans (abs_le.mp (uniform_score hD hu hk hl τ.le)).1
  push Not at hsep
  obtain ⟨s,hs,hs'⟩ := hsep
  exact listed_of_separated hT hA hδ hm hsize hM hθ hm' hr hg hπ hπ' hτ hτ' hs hs'

end LPP.Tubes
