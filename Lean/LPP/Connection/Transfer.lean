module

public import LPP.Connection.Basic
import Mathlib.Tactic.Linarith

/-! # Transferring a full reference prescription to the actual tube -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced Shape Slab LowerTail Directional Contact BlockDensity LocalKernel RewardTubes RewardTrial

namespace Side

/-- The full reference maximum, in unscaled units. Communication is
included here, for every station pair including unlisted stations. -/
def Matches (L : Side) (s t : ℤ) (d q F ξ : ℝ) (X : Prices) (E : Set ℝ)
    (ω : ArrayEnv) : Prop :=
  X.Vreal s t d q ω - X.m ∈ E ∧
    ∀ i ∈ L.input, ∀ j ∈ L.output, ∃ h : site i s ≤ site j t,
      |K ω d q h - (X.Vreal s t d q ω - X.m)| ≤ ξ/3*F

variable {L : Side} {s t i j : ℤ} {ω η : ArrayEnv} {d q F ξ y : ℝ} {X : Prices} {E : Set ℝ}

theorem Agree.restricted (h : L.Agree s t d q ω) (hflat : L.Flat s t d q F ξ y ω) :
    L.Restricted s t d q F ξ y ω := by
  intro i hi j hj
  obtain ⟨π,hπ,hk⟩ := h i hi j hj
  refine ⟨π,hπ,by rw [← hk]; exact hflat i hi j hj π.le,?_⟩
  intro τ _
  rw [← hk]
  exact centeredArrival_le_K ..

theorem Agree.value_eq (h : L.Agree s t d q ω) (hl : L.Lists X) :
    value X s t L.tube d q ω = X.Vreal s t d q ω := by
  have hall : X.All s t := by
    intro i hi j hj
    obtain ⟨π,_⟩ := h i (hl.1 hi) j (hl.2 hj)
    exact π.le
  obtain ⟨i,hi,j,hj,_,hv⟩ := Prices.Vreal_attained d q ω hall.feasible
  obtain ⟨π,hπ,hk⟩ := h i (hl.1 hi) j (hl.2 hj)
  refine le_antisymm (value_le ⟨i,hi,j,hj,π,hπ⟩ ?_) ?_
  · intro k hk l hl τ _
    exact le_trans (add_le_add (add_le_add le_rfl (centeredArrival_le_K ..)) le_rfl)
      (Prices.entry_le_Vreal d q ω hk hl τ.le)
  rw [hv,hk]
  exact le_value d q ω hi hj hπ

theorem transfer_entry (he : L.Escape s t d q F ω) (he' : L.Escape s t d q F η)
    (eq : EqOn η ω (L.sites s t)) (hi : i ∈ L.input) (hj : j ∈ L.output)
    (h : site i s ≤ site j t) (hk : -3*F ≤ K ω d q h) :
    K η d q h = K ω d q h ∧ ∃ π : Path (site i s) (site j t),
      Stays L.tube π ∧ K η d q h = π.centeredArrival η d q := by
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  have hp := K_eq_geodesic_score ω d q h hπ
  have hu : Stays L.tube π := by
    by_contra hn
    exact (he i hi j hj π hn).not_ge (hk.trans_eq hp)
  have hπ' : K ω d q h = π.centeredArrival η d q :=
    hp.trans (hu.score d q fun z hz hL => (eq ⟨hz,hL⟩).symm)
  have hlo : K ω d q h ≤ K η d q h := hπ'.trans_le (centeredArrival_le_K ..)
  obtain ⟨τ,hτ⟩ := exists_geodesic η h
  have ht := K_eq_geodesic_score η d q h hτ
  have hv : Stays L.tube τ := by
    by_contra hn
    exact (he' i hi j hj τ hn).not_ge ((hk.trans hlo).trans_eq ht)
  have hτ' : K η d q h = τ.centeredArrival ω d q :=
    ht.trans (hv.score d q fun z hz hL => eq ⟨hz,hL⟩)
  exact ⟨le_antisymm (hτ'.trans_le (centeredArrival_le_K ..)) hlo,τ,hv,ht⟩

theorem Matches.transfer (h : L.Matches s t d q F ξ X E ω)
    (hl : L.Lists X) (hF : 0 < F) (hξ : ξ ∈ Ioc (0:ℝ) 1)
    (hE : E ⊆ Icc (-2*F) (2*F)) (he : L.Escape s t d q F ω) (he' : L.Escape s t d q F η)
    (eq : EqOn η ω (L.sites s t)) :
    L.Agree s t d q η ∧ L.PricedHit s t d q F ξ X E η ∧
      L.Flat s t d q F (ξ/3) (value X s t L.tube d q η - X.m) η := by
  have hh (i) (hi : i ∈ L.input) (j) (hj : j ∈ L.output) :
      ∃ h : site i s ≤ site j t, K η d q h = K ω d q h ∧
        ∃ π : Path (site i s) (site j t), Stays L.tube π ∧ K η d q h = π.centeredArrival η d q := by
    obtain ⟨hij,hk⟩ := h.2 i hi j hj
    refine ⟨hij,transfer_entry he he' eq hi hj hij ?_⟩
    linarith only [(abs_le.mp hk).1,(hE h.1).1,mul_le_mul_of_nonneg_right hξ.2 hF.le,hF]
  have ha : L.Agree s t d q η := fun i hi j hj => (hh i hi j hj).choose_spec.2
  have hv : X.Vreal s t d q η = X.Vreal s t d q ω := by
    have hall : X.All s t := fun i hi j hj => (hh i (hl.1 hi) j (hl.2 hj)).choose
    apply le_antisymm
    · apply Prices.Vreal_le d q η hall.feasible
      intro i hi j hj hij
      rw [(hh i (hl.1 hi) j (hl.2 hj)).choose_spec.1]
      exact Prices.entry_le_Vreal d q ω hi hj hij
    · apply Prices.Vreal_le d q ω hall.feasible
      intro i hi j hj hij
      rw [← (hh i (hl.1 hi) j (hl.2 hj)).choose_spec.1]
      exact Prices.entry_le_Vreal d q η hi hj hij
  have hf : L.Flat s t d q F (ξ/3) (X.Vreal s t d q ω-X.m) η := by
    intro i hi j hj hij
    rw [(hh i hi j hj).choose_spec.1]
    exact (h.2 i hi j hj).choose_spec
  rw [PricedHit,ha.value_eq hl,hv]
  refine ⟨ha,⟨h.1,?_⟩,hf⟩
  intro i hi j hj hij
  exact (hf i hi j hj hij).trans (mul_le_mul_of_nonneg_right
    (by linarith only [hξ.1]) hF.le)

end Side
end LPP.Connection
