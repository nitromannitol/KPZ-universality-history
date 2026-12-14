module

public import LPP.Deficit.ClipBasic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A path visiting prescribed windows on a regular list of cuts, p. 100 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer

def listHit (s T H : ℤ) (M : ℕ) (d q Z : ℝ) (I : ℕ → Finset ℤ) : Set (Site → ℝ) :=
  {ω | ∃ a b : Site, ∃ π : Path a b, layer a = s ∧ layer b = s+T ∧
    (∀ n ≤ M, station π (s+(n:ℤ)*H) ∈ I n) ∧ -Z ≤ π.centeredArrival ω d q}

theorem measurableSet_listHit (s T H : ℤ) (M : ℕ) (d q Z : ℝ) (I : ℕ → Finset ℤ) :
    MeasurableSet (listHit s T H M d q Z I) := by
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} :=
    measurableSet_setOfPred.mpr measurable_const
  simp only [listHit,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun a => MeasurableSet.iUnion fun b => MeasurableSet.iUnion fun π =>
    (hc _).inter ((hc _).inter ((hc _).inter ?_))
  exact measurableSet_le measurable_const
    ((π.measurable_arrival.sub measurable_const).sub measurable_const)

def cutTime (s H : ℤ) (n : ℕ) : ℤ := s+(n:ℤ)*H

@[simp] theorem cutTime_zero (s H : ℤ) : cutTime s H 0 = s := by simp [cutTime]

theorem cutTime_succ (s H : ℤ) (n : ℕ) :
    cutTime s H (n+1) = cutTime s H n + H := by
  simp only [cutTime,Nat.cast_succ]
  ring

def stepClip (s H : ℤ) (d q F a₀ : ℝ) (I : ℕ → Finset ℤ) (n : ℕ) :=
  clip (cutTime s H n) (cutTime s H (n+1)) d q F a₀ (I n) (I (n+1))

def sumClip (s H : ℤ) (M : ℕ) (d q F a₀ : ℝ) (I : ℕ → Finset ℤ) (ω : Site → ℝ) : ℝ :=
  ∑ n ∈ Finset.range M, stepClip s H d q F a₀ I n ω

def endWindow (H : ℤ) (I : Finset ℤ) := I.biUnion fun i => Finset.Icc i (i+H)

def endClip (s T H : ℤ) (M : ℕ) (d q F : ℝ) (I : ℕ → Finset ℤ) :=
  clip (cutTime s H M) (s+T) d q F 0 (I M) (endWindow H (I M))

variable {a b z : Site} {ω : Site → ℝ} {s T H : ℤ} {M : ℕ}
    {d q F a₀ Z : ℝ} {I : ℕ → Finset ℤ}

theorem cutTime_mono (s : ℤ) (hH : 0 < H) : Monotone (cutTime s H) := by
  intro m n h
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_right (by exact_mod_cast h) hH.le)

theorem station_before (π : Path a z) (τ : Path z b) {r : ℤ}
    (ha : layer a ≤ r) (hz : r ≤ layer z) : station (π.append τ) r = station π r := by
  have hv : (π.append τ).Visits (site (station π r) r) := by
    obtain ⟨l,u,h⟩ := visits_station π ha hz
    exact ⟨l,u.append τ,by rw [← Path.append_assoc]; exact congrArg (fun p => p.append τ) h⟩
  exact ((visits_site_iff _).mp hv).2.2

theorem path_le_clip {U V : Finset ℤ} {t : ℤ} (hF : 0 < F) (π : Path a b)
    (ha : layer a = s) (hb : layer b = t) (hi : a.1 ∈ U) (hj : b.1 ∈ V) :
    π.centeredArrival ω d q / F ≤ clip s t d q F a₀ U V ω := by
  refine (div_le_div_of_nonneg_right (centeredArrival_le_K ω d q π) hF.le).trans ?_
  have h : ∀ {u v : Site}, u = site a.1 s → v = site b.1 t → ∀ e : u ≤ v,
      K ω d q e / F ≤ clip s t d q F a₀ U V ω := by
    rintro _ _ rfl rfl e
    exact kernel_le_clip hi hj e
  exact h (by rw [← ha,site_layer]) (by rw [← hb,site_layer]) π.le

theorem path_le_sumClip (hH : 0 < H) (hF : 0 < F) (π : Path a b)
    (ha : layer a = s) (hb : layer b = cutTime s H M)
    (hc : ∀ n ≤ M, station π (cutTime s H n) ∈ I n) :
    π.centeredArrival ω d q / F ≤ sumClip s H M d q F a₀ I ω := by
  induction M generalizing b with
  | zero =>
    rw [cutTime_zero] at hb
    simp [Path.centeredArrival,arrival_sum,ha,hb,sumClip,
      show b.1 = a.1 by
        have he := π.le
        unfold layer at ha hb
        have := he.1
        have := he.2
        omega]
  | succ n ih =>
    have hm := cutTime_mono s hH
    have h₁ : layer a ≤ cutTime s H n := by
      rw [ha]
      simpa only [cutTime_zero] using hm (Nat.zero_le n)
    have h₂ : cutTime s H n ≤ layer b := by rw [hb]; exact hm n.le_succ
    obtain ⟨l,r,he⟩ := visits_station π h₁ h₂
    have hh : ∀ i ≤ n, station l (cutTime s H i) ∈ I i := by
      intro i hi
      have h := hc i (hi.trans n.le_succ)
      have hl : layer a ≤ cutTime s H i := by
        rw [ha]
        simpa only [cutTime_zero] using hm (Nat.zero_le i)
      rw [he,station_before l r hl (by rw [layer_site]; exact hm hi)] at h
      exact h
    have hj := hc (n+1) le_rfl
    rw [station_last π hb.le] at hj
    rw [he,Path.centeredArrival_append,add_div,sumClip,Finset.sum_range_succ]
    exact add_le_add (ih l (layer_site ..) hh)
      (path_le_clip hF r (layer_site ..) hb (hc n n.le_succ) hj)

theorem listHit_le (hH : 0 < H) (hF : 0 < F) (h₁ : (M:ℤ)*H ≤ T)
    (h₂ : T ≤ (M:ℤ)*H+H) (h : ω ∈ listHit s T H M d q Z I) :
    -Z/F ≤ sumClip s H M d q F a₀ I ω + endClip s T H M d q F I ω := by
  obtain ⟨a,b,π,ha,hb,hc,he⟩ := h
  have hl : layer a ≤ cutTime s H M := by rw [ha]; exact le_add_of_nonneg_right (by positivity)
  have hu : cutTime s H M ≤ layer b := by rw [hb]; exact add_le_add le_rfl h₁
  obtain ⟨l,r,hπ⟩ := visits_station π hl hu
  have hm := cutTime_mono s hH
  have hi : ∀ i ≤ M, station l (cutTime s H i) ∈ I i := by
    intro i hh
    have h' : station π (cutTime s H i) ∈ I i := hc i hh
    have h₃ : layer a ≤ cutTime s H i := by
      rw [ha]
      simpa only [cutTime_zero] using hm (Nat.zero_le i)
    rw [hπ,station_before l r h₃ (by rw [layer_site]; exact hm hh)] at h'
    exact h'
  have hj : b.1 ∈ endWindow H (I M) := by
    refine Finset.mem_biUnion.mpr ⟨station π (cutTime s H M),hc M le_rfl,
      Finset.mem_Icc.mpr ⟨r.le.1,?_⟩⟩
    have h' : cutTime s H M - station π (cutTime s H M) ≤ b.2 := r.le.2
    unfold cutTime at h' ⊢
    unfold layer at hb
    omega
  refine (div_le_div_of_nonneg_right he hF.le).trans ?_
  rw [hπ,Path.centeredArrival_append,add_div]
  exact add_le_add (path_le_sumClip hH hF l ha (layer_site ..) hi)
    (path_le_clip hF r (layer_site ..) hb (hc M le_rfl) hj)

end LPP.Deficit
