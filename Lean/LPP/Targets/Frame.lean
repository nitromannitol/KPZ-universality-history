module

public import LPP.Targets.Reads
public import LPP.Targets.Local
public import LPP.Successive.Rewards
public import LPP.Targets.Partition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Events for two routes with a prescribed difference of scores, pp. 105–106 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open RewardTubes ConnectionScale RewardTrial Routes

/-- The schedule, normalization, and the two sets of local scales. -/
structure Frame where
  p : Plan
  d : ℝ
  q : ℝ
  A : ℝ
  B : ℝ
  β : ℝ
  R : ℝ
  F₀ : ℝ
  Y : ℝ
  C : ℝ
  c : ℝ
  L : ℝ
  F : ℕ → ℝ
  u : ℕ → ℝ

namespace Frame

variable (r : Frame)

def ξ : ℝ := (r.p.N:ℝ)^(-3:ℝ)
def stations (j : ℕ) := layers (r.p.stop j) (r.p.start (j+1))
def cap : ℝ := 20*r.B*r.A/r.p.N

def reward (j : ℕ) := rewards r.p r.d r.q r.A r.β r.R r.F₀ r.Y j
def allRewards : Set ArrayEnv := {ω | ∀ j ≤ r.p.N, ω ∈ r.reward j}

def matrix (j : ℕ) (σ : ℝ) : Set ArrayEnv :=
  {ω | (r.p.side σ j).Agree (r.p.stop j) (r.p.start (j+1)) r.d r.q ω ∧
    (r.p.side σ j).Flat (r.p.stop j) (r.p.start (j+1)) r.d r.q r.cap 1 0 ω}

def link (j : ℕ) : Set ArrayEnv :=
  {ω | Control ω (r.p.stop j) (r.p.start (j+1)) r.p.v r.p.c r.p.W r.d r.q
    r.A (r.F j) (r.u j) r.p.N r.C r.c r.B r.L r.p.g ∧
    ω ∈ r.matrix j 1 ∧ ω ∈ r.matrix j (-1)}

/-- S is independent of the endpoint prices and the requested target set. -/
def S : Set ArrayEnv := {ω | ω ∈ r.allRewards ∧ ∀ j < r.p.N, ω ∈ r.link j}

structure Valid (zmin : ℝ) : Prop where
  time : r.p.Timed
  space : r.p.Spatial zmin r.L
  count : 2 ≤ r.p.N
  long : 0 < r.A
  budget : 2 ≤ r.B
  floor : 2 ≤ r.F₀
  scales : ∀ j < r.p.N, 0 < r.F j ∧ 10*r.B/r.p.N ≤ r.F j/r.A ∧ r.F j/r.A ≤ 1

def tested (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : Set Site) (m b : ℝ) :=
  Passed μ r.p U r.d r.q r.A r.B r.β r.R r.F₀ r.Y r.C r.c r.L m b r.F r.u

variable (P Q : ℤ → ℝ)

def Bounded : Prop := ∀ σ : ℝ, |σ| = 1 →
  (∀ i, site i (r.p.start 0) ∈ r.p.reward σ 0 → |P i| ≤ r.B*r.A) ∧
  (∀ i, site i (r.p.stop r.p.N) ∈ r.p.reward σ r.p.N → |Q i| ≤ r.B*r.A)

def difference (ω : ArrayEnv) : ℝ :=
  (r.p.V (-1) P Q r.d r.q ω - r.p.V 1 P Q r.d r.q ω)/r.A

def target (y₀ : ℝ) (ω : ArrayEnv) :=
  aim r.A r.p.N y₀ (r.p.V0 (-1) P Q r.d r.q ω) (r.p.V0 1 P Q r.d r.q ω)

def early (y₀ : ℝ) (n : ℕ) : Set ArrayEnv :=
  {ω | ω ∈ r.allRewards ∧ ∀ j < n, ω ∈ r.link j ∧
    (r.p.side 1 j).Flat (r.p.stop j) (r.p.start (j+1)) r.d r.q (r.F j) r.ξ 0 ω ∧
    (r.p.side (-1) j).Flat (r.p.stop j) (r.p.start (j+1)) r.d r.q (r.F j) r.ξ
      (r.target P Q y₀ ω) ω}

variable {r} {zmin : ℝ}

theorem Valid.scale (h : r.Valid zmin) {j : ℕ} (hj : j < r.p.N) :
    Scale r.A r.B r.p.N (r.F j) :=
  ⟨h.long,h.budget,by exact_mod_cast h.count,h.scales j hj |>.1,
    (h.scales j hj).2.1,(h.scales j hj).2.2⟩

theorem Valid.pos (h : r.Valid zmin) : 0 < r.ξ :=
  Real.rpow_pos_of_pos (Nat.cast_pos.mpr h.time.count) _

end Frame
end LPP.Targets
