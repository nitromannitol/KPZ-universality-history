module

public import LPP.LocalKernel.BarrierBasic
public import LPP.LocalKernel.BarrierOrder
public import LPP.LocalKernel.BarrierSite
import Mathlib.Tactic.Linarith

/-! # Trapping all geodesics on a block between two backward barriers -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LocalKernel
open Layer Stationary Directional Contact LowerTail

variable {s : State} {W v c₀ D δ Z σ : ℝ} {u h T : ℤ} {a b z : Site}

theorem signed_barrier (hs : ∀ z, Update z s)
    (hu : ∀ (x y : Site), x ≤ y → ∃! π : Path x y, π.IsGeodesic (halfTurn 0 (weights s)))
    (hσ : |σ| = 1) (hW : 0 < W) (hZ : Z+1 ≤ δ*W/2)
    (ht : Tracks s (barrierSite σ v c₀ W D δ (u+h)) h v Z)
    (ha : layer a = u) (hb : layer b = u+h)
    (hi : |x v c₀ W a| ≤ D-δ) (hj : |x v c₀ W b| ≤ D-δ)
    {π : Path a b} (hπ : π.IsGeodesic (halfTurn 0 (weights s))) (hz : π.Visits z) :
    σ*x v c₀ W z ≤ D := by
  let w := barrierSite σ v c₀ W D δ (u+h)
  have hw : layer w = u+h := layer_barrierSite ..
  have hl : layer z ∈ Icc u (u+h) := by
    obtain ⟨l,r,_⟩ := hz
    exact ⟨ha.ge.trans (layer_mono l.le),(layer_mono r.le).trans hb.le⟩
  have hlen := hl.1.trans hl.2
  have h₀ := (barrier_strip hσ hW hZ ht (show u ∈ Icc u (u+h) from ⟨le_rfl,hlen⟩)).1
  have h₁ := (barrier_strip hσ hW hZ ht (show u+h ∈ Icc u (u+h) from ⟨hlen,le_rfl⟩)).1
  have h₂ := (barrier_strip hσ hW hZ ht hl).2
  change D-δ ≤ σ*x v c₀ W (back s w u) at h₀
  change D-δ ≤ σ*x v c₀ W (back s w (u+h)) at h₁
  rw [← hw,back_self] at h₁
  change σ*x v c₀ W (back s w (layer z)) ≤ D at h₂
  have h₃ : layer (back s w u) = layer a :=
    (layer_back s (hlen.trans hw.ge)).trans ha.symm
  have h₄ := (layer_back s (hl.2.trans hw.ge))
  have h₅ := hw.trans hb.symm
  obtain ⟨τ,hτ,hv⟩ := back_geodesic hs hl.1 (hl.2.trans hw.ge)
  have hx : σ*x v c₀ W a ≤ D-δ := (le_abs_self _).trans (by rw [abs_mul,hσ,one_mul]; exact hi)
  have hy : σ*x v c₀ W b ≤ D-δ := (le_abs_self _).trans (by rw [abs_mul,hσ,one_mul]; exact hj)
  have ha' := hx.trans h₀
  have hb' := hy.trans h₁
  refine le_trans ?_ h₂
  rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl | rfl
  · simp only [one_mul] at ha' hb' ⊢
    exact (x_le_iff v c₀ hW h₄.symm).mpr (ordered_geodesics hu hπ hτ
      (same_layer_northwest h₃.symm ((x_le_iff v c₀ hW h₃.symm).mp ha'))
      (same_layer_northwest h₅.symm ((x_le_iff v c₀ hW h₅.symm).mp hb')) hz hv h₄.symm)
  · simp only [neg_one_mul,neg_le_neg_iff] at ha' hb' ⊢
    exact (x_le_iff v c₀ hW h₄).mpr (ordered_geodesics hu hτ hπ
      (same_layer_northwest h₃ ((x_le_iff v c₀ hW h₃).mp ha'))
      (same_layer_northwest h₅ ((x_le_iff v c₀ hW h₅).mp hb')) hv hz h₄)

/-- All geodesics with both endpoints in the inner strip stay in the
outer strip whenever the two stationary barriers are tracked. -/
theorem not_bad_of_tracks {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {hT : 0 < T}
    (hs : ∀ z, Update z s)
    (hu : ∀ (x y : Site), x ≤ y → ∃! π : Path x y, π.IsGeodesic (halfTurn 0 (weights s)))
    (hW : 0 < (width μ p hT:ℝ)) (hZ : Z+1 ≤ δ*width μ p hT/2)
    (htracks : ∀ σ : ℝ, |σ| = 1 →
      Tracks s (barrierSite σ (fraction (ρ μ p)) c₀ (width μ p hT) D δ (u+h))
        h (fraction (ρ μ p)) Z) :
    halfTurn 0 (weights s) ∉ Bad μ p hT c₀ D δ u h := by
  rintro ⟨a,b,ha,hb,hi,hj,π,hπ,z,hz,he⟩
  have hh (σ : ℝ) (hσ : |σ| = 1) :=
    signed_barrier hs hu hσ hW hZ (htracks σ hσ) ha hb hi hj hπ hz
  have hl := hh (-1) (by norm_num)
  have hr := hh 1 (by norm_num)
  rw [neg_one_mul,neg_le] at hl
  rw [one_mul] at hr
  exact he.not_ge (abs_le.mpr ⟨hl,hr⟩)

end LPP.LocalKernel
