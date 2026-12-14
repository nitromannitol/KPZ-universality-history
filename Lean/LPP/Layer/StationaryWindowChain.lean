module

public import LPP.Layer.Window
public import LPP.Layer.Chain
public import LPP.Layer.StationaryBasic

/-! # Moving-window form of the simultaneous two-point estimate, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Real

namespace LPP.Layer

variable {Ω : Type*} [MeasurableSpace Ω] {θ χ c D : ℝ}

theorem window_chain (hθ : 0 < θ) (hχ : 0 < χ) (hc : 0 < c) (hD : 0 < D) :
    ∃ K F b : ℝ, 0 < K ∧ 0 < F ∧ 0 < b ∧
      ∀ (ξ : Measure Ω) [IsProbabilityMeasure ξ] (G : Site → Ω → ℝ)
        (v c₀ W R A : ℝ) (s₀ T : ℤ), 0 < W → 1 ≤ R → 0 < A → 0 < T →
      (∀ a z : Site, |layer z-layer a| ≤ T → |x v c₀ W a| ≤ R → |x v c₀ W z| ≤ R →
        ∀ y : ℝ, 1 ≤ y → ξ.real {s | A*y*(delta v c₀ W T a z)^θ < |G z s-G a s|} ≤
          D * exp (-c*y^χ)) →
      ∀ y : ℝ, 1 ≤ y → ξ.real {s | ∃ a, inWindow v c₀ W R s₀ T a ∧
        ∃ z, inWindow v c₀ W R s₀ T z ∧
          K*A*R^(θ/2)*y*(delta v c₀ W T a z)^(θ/2) < |G z s-G a s|} ≤
        F * exp (-b*y^χ) := by
  obtain ⟨K,F,b,hK,hF,hb,h⟩ := chain_tail (Ω := Ω) (ι := Site) hθ hχ hc hD
  refine ⟨K,F,b,hK,hF,hb,?_⟩
  intro ξ _ G v c₀ W R A s₀ T hW hR hA hT hp y hy
  let S := window v c₀ W R s₀ T
  let X (a : Site) := ((layer a:ℝ)-s₀)/T
  let Y := x v c₀ W
  have hm {a : Site} : a ∈ S ↔ inWindow v c₀ W R s₀ T a := mem_window hW
  have hx (i : Site) (hi : i ∈ S) : |X i| ≤ R := ((hm.mp hi).time hT).trans hR
  have hs (i : Site) (hi : i ∈ S) : |Y i| ≤ R := (hm.mp hi).2.2
  have he (i j : Site) : |X i-X j|+|Y i-Y j| = delta v c₀ W T j i := by
    unfold X Y delta
    rw [← sub_div,sub_sub_sub_cancel_right,abs_div,abs_of_pos (Int.cast_pos.mpr hT)]
  have hp' (i : Site) (hi : i ∈ S) (j : Site) (hj : j ∈ S) (z : ℝ) (hz : 1 ≤ z) :
      ξ.real {s | A*z*(|X i-X j|+|Y i-Y j|)^θ < |G i s-G j s|} ≤ D*exp (-c*z^χ) := by
    rw [he]
    exact hp j i ((hm.mp hj).layer_sub (hm.mp hi)) (hs j hj) (hs i hi) z hz
  refine le_trans (measureReal_mono ?_ (measure_ne_top ξ _))
    (h ξ S X Y (fun s i => G i s) A R hA hR hx hs hp' y hy)
  rintro ω ⟨a,ha,z,hz,hbad⟩
  exact ⟨z,hm.mpr hz,a,hm.mpr ha,by rw [he]; exact hbad⟩

end LPP.Layer
