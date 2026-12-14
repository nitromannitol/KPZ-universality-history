module

public import LPP.Layer.Geometry
public import LPP.Layer.TailGrid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Reducing a moving start window to row tests, (7.3) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Tube Directional LowerTail

variable {s T m : ℤ} {ρ c₀ p q A c z K γ : ℝ} {w : ℕ} {a b : Site}

/-- The row score is invariant under reversal. The endpoint correction
to a centered arrival score is made only after combining both directions. -/
def rowAlarm (s T : ℤ) (ρ c₀ : ℝ) (w : ℕ) (p q A c z : ℝ) : Set (Site → ℝ) :=
  {ω | ∃ a b : Site, ∃ π : Path a b, s ≤ layer a ∧ layer b ≤ s+T ∧
    |x (fraction ρ) c₀ w a| ≤ 1 ∧
    z < π.rowScore ω p q / A + c/2*diam (fraction ρ) w π}

theorem measurableSet_rowAlarm (s T : ℤ) (ρ c₀ : ℝ) (w : ℕ) (p q A c z : ℝ) :
    MeasurableSet (rowAlarm s T ρ c₀ w p q A c z) := by
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} := by
    by_cases h : P <;> simp [h]
  simp only [rowAlarm, ofPred_exists, ofPred_and]
  refine MeasurableSet.iUnion fun a => MeasurableSet.iUnion fun b =>
    MeasurableSet.iUnion fun π => (hc _).inter ((hc _).inter ((hc _).inter ?_))
  have hm : Measurable fun ω => π.rowScore ω p q :=
    ((π.measurable_departure.add (measurable_pi_apply _)).sub measurable_const).sub
      measurable_const
  exact measurableSet_lt measurable_const ((hm.div_const _).add measurable_const)

/-- A translated row test whose starting row is m. -/
def slabAlarm (T m : ℤ) (ρ γ : ℝ) (w : ℕ) (p q A c z : ℝ) : Set (Site → ℝ) :=
  translate (-(0,-m) : Site) ⁻¹' deviation T ρ (γ+ρ*m) w p q A c z

private theorem shift_position (ρ γ : ℝ) (u : Site) (m : ℤ) :
    position ρ (u+(0,-m)) - (γ+ρ*m) = position ρ u - γ := by
  simp only [position,Prod.fst_add,Prod.snd_add,add_zero,Int.cast_add,Int.cast_neg]
  ring

theorem mem_slabAlarm {ω : Site → ℝ} (hρ : 0 < ρ) (hw : 0 < w) (hc : 0 < c)
    (π : Path a b) (ha : m ≤ a.2) (hb : b.2 < m+2*T)
    (hg : |position ρ a - γ| ≤ w)
    (hz : z < π.rowScore ω p q / A + c/2*diam (fraction ρ) w π) :
    ω ∈ slabAlarm T m ρ γ w p q A c z := by
  let d : Site := (0,-m)
  let τ : Piece := ⟨a+d,b+d,π.shift d⟩
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  obtain ⟨u,hu,hd⟩ := diam_witness hρ.le hw' γ π
  refine ⟨τ,by dsimp [τ,d]; omega,by dsimp [τ,d]; omega,?_,u+d,shift_visits d hu,?_⟩
  · change |position ρ (a+(0,-m)) - (γ+ρ*m)| ≤ w
    rwa [shift_position]
  · change z < (π.shift d).rowScore (translate (-d) ω) p q / A +
      c*|position ρ (u+(0,-m)) - (γ+ρ*m)| / w
    rw [shift_position,shift_rowScore]
    refine hz.trans_le (add_le_add le_rfl ((le_div_iff₀ hw').mpr ?_))
    linarith only [mul_le_mul_of_nonneg_left hd hc.le]

def gridAlarm (s T : ℤ) (ρ c₀ : ℝ) (w : ℕ) (p q A c z : ℝ)
    (ij : ℤ × ℤ) : Set (Site → ℝ) :=
  slabAlarm T (gridRow ((1-fraction ρ)*s-c₀) T ij.1) ρ
    ((1+ρ)*c₀+ij.2*(w:ℝ)) w p q A c z

theorem rowAlarm_cover (hT : 0 < T) (hρ : 0 < ρ) (hw : 0 < w) (hc : 0 < c)
    (hk : 1+ρ ≤ K) (hW : (T:ℝ)+w ≤ K*T) :
    rowAlarm s T ρ c₀ w p q A c z ⊆
      ⋃ ij ∈ rowGrid K ×ˢ rowGrid K, gridAlarm s T ρ c₀ w p q A c z ij := by
  rintro ω ⟨a,b,π,ha,hb,hx,hz⟩
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  have hd := start_row (Ioo_subset_Icc_self (fraction_mem hρ)) hw' ha
    ((layer_mono π.le).trans hb) hx
  have he : b.2 ≤ a.2 + T := by
    have h := π.le.1
    unfold layer at ha hb
    omega
  obtain ⟨i,hi,hi₁,hi₂⟩ := grid_rows hT (hd.trans hW) he
  have hu := (start_position hρ.le hw' hx).trans (mul_le_mul_of_nonneg_right hk hw'.le)
  obtain ⟨j,hj,hj'⟩ := grid_center hw' hu
  exact mem_iUnion₂.mpr ⟨(i,j),Finset.mem_product.mpr ⟨hi,hj⟩,
    mem_slabAlarm hρ hw hc π hi₁ hi₂ hj' hz⟩

end LPP.Layer
