module

public import LPP.Tubes.Time
public import LPP.RewardTubes.Free
public import LPP.Priced.FarMiddle

/-! # Schedule and windows of the two routes, §8.3 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Routes
open LocalKernel Layer RewardTubes Priced

/-- The reward indices are 0,...,N and the connection indices are 0,...,N-1.
The sign σ is -1 on the left and 1 on the right. -/
structure Plan where
  t₀ : ℤ
  total : ℤ
  τ : ℤ
  N : ℕ
  v : ℝ
  c : ℝ
  W : ℝ
  α : ℝ
  g : ℝ
  z₁ : ℝ
  z₂ : ℝ

namespace Plan
variable (p : Plan)

def remaining : ℤ := p.total - ((p.N:ℤ)+1)*p.τ

/-- The jth reward starts after j rewards and a rounded share of the
available connection time. -/
def start (j : ℕ) : ℤ := p.t₀ + (j:ℤ)*p.τ + Tubes.time p.remaining p.N j

def stop (j : ℕ) : ℤ := p.start j + p.τ

def length (j : ℕ) : ℤ := p.start (j+1) - p.stop j

def z (j : ℕ) : ℝ := (1-(j:ℝ)/p.N)*p.z₁ + ((j:ℝ)/p.N)*p.z₂

def rewardOrigin (σ : ℝ) (j : ℕ) : ℝ :=
  origin p.c p.W (rounded p.v p.c p.W (p.start j) (σ*p.z j))

def linkOrigin (σ : ℝ) (j : ℕ) : ℝ := origin p.c p.W (σ*p.z j)

def reward (σ : ℝ) (j : ℕ) : Set Site := tube p.v (p.rewardOrigin σ j) p.W p.α

def link (σ : ℝ) (j : ℕ) : Set Site := tube p.v (p.linkOrigin σ j) p.W p.g

def input (σ : ℝ) (j : ℕ) : Finset ℤ :=
  band p.v (p.linkOrigin σ j) p.W (2*p.α) (p.stop j)

def output (σ : ℝ) (j : ℕ) : Finset ℤ :=
  band p.v (p.linkOrigin σ (j+1)) p.W (2*p.α) (p.start (j+1))

/-- Both restrictions are imposed on the common cut at each junction. -/
def route (σ : ℝ) : Set Site :=
  {a | (∀ j ≤ p.N, layer a ∈ Icc (p.start j) (p.stop j) → a ∈ p.reward σ j) ∧
    (∀ j < p.N, layer a ∈ Icc (p.stop j) (p.start (j+1)) → a ∈ p.link σ j)}

def Follows (σ : ℝ) {a b : Site} (π : Path a b) : Prop := Stays (p.route σ) π

/-- Sufficient time for full positive connections, with both halves positive. -/
structure Timed : Prop where
  count : 0 < p.N
  duration : 0 < p.τ
  enough : 2*(p.N:ℤ) ≤ p.remaining

/-- Spatial assumptions on the unrounded centers, windows and tubes. -/
structure Spatial (zmin L : ℝ) : Prop where
  width : 0 < p.W
  rounding : 1/(2*p.W) ≤ p.α
  start : zmin ≤ p.z₁
  order : p.z₁ ≤ p.z₂
  finish : p.z₂ ≤ L
  radius : 0 < p.g
  gap : p.g < zmin/8
  drift : 2*p.α+L/p.N ≤ p.g/2

end Plan
end LPP.Routes
