module

public import LPP.Routes.Exit
public import LPP.ConnectionScale.Basic

/-! # Excursions and connections to the opposite side, p. 107 -/

@[expose] public section
noncomputable section

namespace LPP.Routes.Plan.Spatial
open Layer LocalKernel ConnectionScale BlockDensity

variable {p : Plan} {zmin L σ d q A F u C c B : ℝ} {j : ℕ} {i k : ℤ} {ω : ArrayEnv}

theorem control_escape (h : p.Spatial zmin L) (hσ : |σ| = 1) (hj : j < p.N)
    (hc : Control ω (p.stop j) (p.start (j+1)) p.v p.c p.W d q A F u p.N C c B L p.g) :
    (p.side σ j).Escape (p.stop j) (p.start (j+1)) d q F ω :=
  h.escape hσ hj (fun π ha hb hx hd => (hc.low π ha.ge hb.le hx hd).2)

theorem control_low (h : p.Spatial zmin L) (hσ : |σ| = 1) (hj : j < p.N)
    (hc : Control ω (p.stop j) (p.start (j+1)) p.v p.c p.W d q A F u p.N C c B L p.g)
    (hi : i ∈ p.input σ j) (π : Path (site i (p.stop j)) (site k (p.start (j+1))))
    (hπ : k ∈ p.output (-σ) j ∨ ¬ Stays (p.link σ j) π) :
    π.centeredArrival ω d q/A < -200*B ∧ π.centeredArrival ω d q < -3*F := by
  refine hc.low π (layer_site ..).ge (layer_site ..).le (h.input_abs hσ hj.le hi) ?_
  exact hπ.elim (fun hk => h.diam_cross hσ hi hk π) (fun he => h.diam_exit hσ hi he)

end LPP.Routes.Plan.Spatial
