module

public import LPP.Growth.BlockBasic
public import LPP.LowerTail.Short
public import LPP.LowerTail.FreeUnique
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Decomposition at the first entrance into a new slab, p. 66 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Growth
open LowerTail

variable {m n x y j k l : ℤ} {w : ℕ} {ξ : ℝ}

/-- Write the upper piece in coordinates based at the left end
of an arbitrary interval on its first row. -/
theorem upper_endpoint (ω : Site → ℝ) (p q : ℝ) (hn : 0 < n)
    (a : ℤ) (h : (x,m) ≤ (y,m+n-1)) :
    rowValue ω p q h =
      endpointValue (translate (a,m) ω) p q hn (show x-a ≤ y-a by have hl : x ≤ y := h.1; omega) := by
  have hh : (x-a,(0:ℤ)) ≤ (y-a,n-1) :=
    ⟨by have hl : x ≤ y := h.1; dsimp; omega,by dsimp; omega⟩
  change _ = rowValue (translate (a,m) ω) p q hh
  rw [rowValue_translate ω p q hn h rfl,
    rowValue_translate _ p q hn hh (by simp)]
  have he : translate (x-a,0) (translate (a,m) ω) = translate (x,m) ω := by
    funext v
    simp [translate,add_assoc]
  simp only [he,sub_sub_sub_cancel_right]

theorem split_endpoint (ω : Site → ℝ) (p q : ℝ) (hm : 0 < m) (hn : 0 < n)
    (hxy : x ≤ y) :
    ∃ z, ∃ hx : x ≤ z, ∃ hy : z ≤ y, ∀ a : ℤ,
      endpointValue ω p q (add_pos hm hn) hxy ≤ endpointValue ω p q hm hx +
        endpointValue (translate (a,m) ω) p q hn (show z-a ≤ y-a by omega) := by
  have hv : (x,(0:ℤ)) ≤ (y,m+n-1) := ⟨hxy,by dsimp; omega⟩
  obtain ⟨a,ha⟩ := exists_optimal_piece ω p q hv
  obtain ⟨⟨z,t⟩,ht,b,c,rfl⟩ := split_first_entrance a hm (by change m ≤ m+n-1; omega)
  change t = m-1 at ht
  subst t
  refine ⟨z,b.le.1,c.le.1,fun u => ?_⟩
  change rowValue ω p q hv ≤ _
  rw [← ha, Path.rowScore_append]
  refine add_le_add (b.rowScore_le _ _ _) ?_
  have hc := c.rowScore_le ω p q
  simp only [north,sub_add_cancel] at hc
  exact hc.trans_eq (upper_endpoint ω p q hn u _)

theorem locate (hw : 0 < w) (j z : ℤ) :
    ∃ i : ℤ, z ∈ Ico (j+i*w) (j+(i+1)*w) := by
  have hw' : 0 < (w:ℤ) := by exact_mod_cast hw
  refine ⟨(z-j)/w,?_⟩
  rw [mem_Ico,add_mul,one_mul]
  have he := Int.emod_add_mul_ediv (z-j) w
  rw [mul_comm (w:ℤ)] at he
  have h₁ := Int.emod_nonneg (z-j) hw'.ne'
  have h₂ := Int.emod_lt_of_pos (z-j) hw'
  omega

theorem block_le (hm : 0 < m) (hn : 0 < n) (hw : 0 < w)
    (j k : ℤ) (p q : ℝ) (hξ : 0 ≤ ξ) (l : ℤ) (ω : Site → ℝ) :
    block (add_pos hm hn) w (j+k) p q ξ l ω ≤
      ⨆ i : ℤ, block hm w j p q ξ i ω *
        block hn w k p q ξ (l-i) (translate (j+i*w,m) ω) := by
  refine iSup_le fun x => iSup_le fun hx => iSup_le fun y =>
    iSup_le fun hy => iSup_le fun hxy => ?_
  obtain ⟨z,hxz,hzy,h⟩ := split_endpoint ω p q hm hn hxy
  obtain ⟨i,hi⟩ := locate hw j z
  have hz' : z-(j+i*w) ∈ Ico (0:ℤ) (w:ℤ) := by
    rw [mem_Ico,add_mul,one_mul] at hi
    rw [mem_Ico]; omega
  have hy' : y-(j+i*w) ∈ Ico (k+(l-i)*w) (k+(l-i+1)*w) := by
    rw [mem_Ico,add_mul,one_mul] at hy
    rw [mem_Ico,add_mul,one_mul,sub_mul]
    omega
  refine le_iSup_of_le i ?_
  refine (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr
    (mul_le_mul_of_nonneg_left (h (j+i*w)) hξ))).trans ?_
  rw [mul_add,Real.exp_add,ENNReal.ofReal_mul (Real.exp_pos _).le]
  exact mul_le_mul' (le_block hm p q ξ ω hx hi hxz)
    (le_block hn p q ξ _ hz' hy' (by omega))

end LPP.Growth
