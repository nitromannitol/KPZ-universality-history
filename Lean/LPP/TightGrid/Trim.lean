module

public import LPP.TightGrid.MoveStart
public import LPP.TightGrid.MoveFinish
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Trimming two paths to common time cuts -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b R θ ψ c B Y U δ η r : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a z a' z' k : Site} {t : ℤ}

variable {s : ℤ}

private theorem common_cut {x y : ℤ} {A H : ℝ} (hx : |(x:ℝ)| ≤ A) (hy : |(y:ℝ)| ≤ A)
    (h : |(x:ℝ)-y| ≤ H) :
    |((max x y:ℤ):ℝ)| ≤ A ∧ ((max x y:ℤ):ℝ)-x ≤ H ∧ ((max x y:ℤ):ℝ)-y ≤ H ∧
    |((min x y:ℤ):ℝ)| ≤ A ∧ (x:ℝ)-((min x y:ℤ):ℝ) ≤ H ∧ (y:ℝ)-((min x y:ℤ):ℝ) ≤ H := by
  have hp := (abs_nonneg _).trans h
  rcases le_total x y with h'|h'
  · rw [max_eq_right h',min_eq_left h']
    exact ⟨hy,by linarith only [abs_le.mp h],by simpa using hp,hx,by simpa using hp,
      by linarith only [abs_le.mp h]⟩
  rw [max_eq_left h',min_eq_right h']
  exact ⟨hx,by simpa using hp,(le_abs_self _).trans h,hy,(le_abs_self _).trans h,
    by simpa using hp⟩

namespace Moving
variable (h : Moving N v α β d b R θ ψ c B Y δ r η ω)
include h

theorem trim (ha : Inside N v β R a) (hz : Inside N v β R z)
    (hs : |(s:ℝ)| ≤ R*N) (ht : |(t:ℝ)| ≤ R*N) (has : layer a ≤ s) (htz : t ≤ layer z)
    (hgap : (N:ℝ)/(2*R) ≤ (t:ℝ)-s)
    (h₁ : (s:ℝ)-layer a ≤ η*N) (h₂ : (layer z:ℝ)-t ≤ η*N) :
    ∃ a' z', layer a' = s ∧ layer z' = t ∧ Inside N v β (2*R) a' ∧ Inside N v β (2*R) z' ∧
      |pos N v β a'-pos N v β a| ≤ r ∧ |pos N v β z'-pos N v β z| ≤ r ∧
      |value N α d b ω a z - value N α d b ω a' z'| ≤ 4*(δ/10) := by
  have he : (t:ℝ) ≤ layer z := by exact_mod_cast htz
  obtain ⟨a',h₃,ha',hpa,hv₁⟩ := h.start ha (hz.enlarge (le_add_of_nonneg_right zero_le_one))
    hs has (hgap.trans (sub_le_sub he le_rfl)) h₁
  obtain ⟨z',h₄,hz',hpz,hv₂⟩ := h.finish ha' hz ht htz (by rwa [h₃]) h₂
  exact ⟨a',z',h₃,h₄,h.inside ha',h.inside hz',hpa,hpz,
    (abs_sub_le _ _ _).trans ((add_le_add hv₁ hv₂).trans_eq (by ring))⟩

theorem common_gap (hgap : (N:ℝ)/R ≤ (layer z:ℝ)-layer a)
    (h₁ : (s:ℝ)-layer a ≤ η*N) (h₂ : (layer z:ℝ)-t ≤ η*N) :
    (N:ℝ)/(2*R) ≤ (t:ℝ)-s := by
  have hη : η*N ≤ (N:ℝ)/(4*R) :=
    (mul_le_mul_of_nonneg_right h.budgets.overlap (Nat.cast_nonneg _)).trans_eq (by ring)
  have hh : (N:ℝ)/(2*R) + 2*((N:ℝ)/(4*R)) = (N:ℝ)/R := by ring
  linarith only [h₁,h₂,hgap,hη,hh]

theorem equicont : Equicont N v α β d b R η δ ω := by
  intro a z a' z' ha hz hgap ha' hz' _ h₁ h₂ he he'
  obtain ⟨hs,h₃,h₄,_⟩ := common_cut ha.1 ha'.1 h₁
  obtain ⟨_,_,_,ht,h₅,h₆⟩ := common_cut hz.1 hz'.1 h₂
  have hh := h.common_gap hgap h₃ h₅
  obtain ⟨u,w,hu,hw,hu',hw',h₇,h₈,hv⟩ :=
    h.trim ha hz hs ht (le_max_left ..) (min_le_left ..) hh h₃ h₅
  obtain ⟨u',w',hx,hy,hx',hy',h₉,h₁₀,hv'⟩ :=
    h.trim ha' hz' hs ht (le_max_right ..) (min_le_right ..) hh h₄ h₆
  have hdist {A B C D : ℝ} (h₁ : |A-B| ≤ r) (h₂ : |B-C| ≤ η) (h₃ : |D-C| ≤ r) :
      |A-D| ≤ r + (η+r) :=
    (abs_sub_le A B D).trans (add_le_add h₁
      ((abs_sub_le B C D).trans (add_le_add h₂ ((abs_sub_comm ..).trans_le h₃))))
  have hsp := h.spatial hu' hw' hx' hy' (hu.trans hx.symm) (hw.trans hy.symm)
    (by rwa [hu,hw]) (by linarith only [hdist h₇ he h₉,hdist h₈ he' h₁₀,h.budgets.step.2])
  rw [abs_le] at hv hv' hsp ⊢
  constructor <;> linarith only [hv,hv',hsp,h.budgets.tolerance]

end Moving
end LPP.TightGrid
