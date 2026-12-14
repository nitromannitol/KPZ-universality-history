module

public import LPP.AffineWeights.Weights
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transporting simultaneous directional limits and the variance rate -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology

namespace LPP.AffineWeights
open Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a c v D lam : ℝ}
    {x y : Site}

def transport (a c : ℝ) (B : BusemannField) : BusemannField :=
  fun ω x y => c * B (undo a c ω) x y + a*((layer y:ℝ)-layer x)

theorem transport_apply (a : ℝ) (hc : 0 < c) (B : BusemannField)
    (ω : Site → ℝ) (x y : Site) :
    transport a c B (change a c ω) x y = c*B ω x y + a*((layer y:ℝ)-layer x) := by
  rw [transport,undo_change a hc]

theorem transport_limit (a : ℝ) (hc : 0 < c) (hv : v ∈ Ioo (0:ℝ) 1)
    {B : BusemannField} (hb : BusemannLimit μ v B) :
    BusemannLimit (law μ a c) v (transport a c B) := by
  filter_upwards [(undo_preserving μ a hc).quasiMeasurePreserving.ae hb] with ω hw
  intro x y z hz
  refine (((hw x y z hz).const_mul c).add_const (a*((layer y:ℝ)-layer x))).congr' ?_
  filter_upwards [hz.eventually_le hv x,hz.eventually_le hv y] with n hx hy
  have hm {u : Site} (h : u ≤ z n) := passage_change a hc (undo a c ω) h
  simp only [change_undo a hc] at hm
  simp only [passageTo,dite_eq_left hx,dite_eq_left hy,hm hx,hm hy]
  ring

theorem transport_same (a c : ℝ) (B : BusemannField) (ω : Site → ℝ)
    (h : layer x = layer y) :
    transport a c B ω x y = c * B (undo a c ω) x y := by simp [transport,h]

theorem transport_horizontal (a c : ℝ) (B : BusemannField) (m : ℕ) :
    (fun ω => transport a c B ω 0 (m,-(m:ℤ))) =
      (fun ω => c * B (undo a c ω) 0 (m,-(m:ℤ))) := by
  funext ω
  exact transport_same a c B ω (by simp [layer])

theorem variance_change (a : ℝ) (hc : 0 < c) {B : BusemannField} {m : ℕ}
    (hi : MemLp (fun ω => B ω 0 (m,-(m:ℤ))) 2 (iid μ)) :
    horizontalVariance (law μ a c) (transport a c B) m =
      c^2 * horizontalVariance μ B m := by
  unfold horizontalVariance
  rw [transport_horizontal,variance_const_mul]
  exact congrArg (c^2 * ·) ((undo_preserving μ a hc).variance_fun_comp hi.aemeasurable)

theorem variance_rate (a : ℝ) (hc : 0 < c) (hv : v ∈ Ioo (0:ℝ) 1)
    (hd : DirectionalRate μ v D) :
    ∃ B : BusemannField, BusemannLimit μ v B ∧
      BusemannLimit (law μ a c) v (transport a c B) ∧
      (∀ m : ℕ, MemLp (fun ω => transport a c B ω 0 (m,-(m:ℤ))) 2 (iid (law μ a c))) ∧
      Tendsto (fun m => horizontalVariance (law μ a c) (transport a c B) m / m)
        atTop (𝓝 (c^2 * D)) := by
  obtain ⟨B,hB,hi,ht⟩ := hd.exists_field
  refine ⟨B,hB,transport_limit a hc hv hB,fun m => ?_,(ht.const_mul _).congr fun m => ?_⟩
  · rw [transport_horizontal]
    exact ((hi m).comp_measurePreserving (undo_preserving μ a hc)).const_mul _
  rw [variance_change a hc (hi m),mul_div_assoc]

end LPP.AffineWeights
