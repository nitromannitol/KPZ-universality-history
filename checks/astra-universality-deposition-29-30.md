# Referee report: deposition.tex, Sections 29 and 30

Manuscript: `agents/astra-universality/results/deposition.tex` at commit 45d78c5.
Scope: Section 29 "Matching the exterior values" (lines 2696-2846), Section 30 "Exchanging the weights" (lines 2847-2958), and how the conclusion of Section 30 is used in Sections 31-33.

## Verdict

I could not break Sections 29 and 30. Assuming the earlier numbered results they cite, the argument proves (toswap), and hence Theorem 22.1 (`response`), in the form that Sections 31-33 use. Every step I checked follows. The writing is very compressed, though, and three load-bearing points are only implicit. I list them as gaps (findings 1-3). None of them looks fatal, but each needs a few written lines before the section counts as checked. I found no errors.

## Findings, most serious first

### 1. Gap (moderate). Ξ_r must not depend on the interior of H_r, and Section 29 never says so.

- Where: Proposition 29.1 (`match`), lines 2718-2721 ("Both use only the two fields in the four time intervals"). Proof, lines 2843 and 2745-2755. Used at line 2893 and line 2931.
- What is claimed: line 2893 says that P_Ξ(K_r) is F_r-measurable "because the additions and the comparisons use only that exterior". Line 2931 (item 3) needs P_Ξ(K_s) to be F_s-measurable. That is what makes L_s unchanged by additions at r inside H_s.
- What is missing: in the proof of Proposition 29.1, the lines and offsets in (offsets) (lines 2746-2753) are built from the witnesses π_J, the maxima M_J and the suffix value c_0. All of these depend on data at time 0, which is inside H_r. Line 2843 reads "Take the eight changes of Proposition 28.1 (`lines`) ... Given passing inputs choose the witnesses". A reader will take this to mean that the change depends on the lines. In that case Ξ_r would depend on the interior, and both measurability claims would fail.
- Why it is fillable: Proposition 28.1 (line 2597) says that the input event and the randomized addition "use the fixed parameters, v, r, α_0, independently of the choice of lines and offsets". Its proof (line 2630) makes the addition a uniform mixture over all box lists, so the operation does not see the lines. Lines enter only the success event, and Proposition 28.1 bounds that event below for each fixed choice of lines. So the needed fact is true, but it carries the argument and has to be stated in Section 29. In particular, say that Ξ_r is the line-independent mixture of Proposition 28.1, and that the witnesses are used only in the analysis.

### 2. Gap (moderate). The invariance of G_r^0 under σ_r is asserted in one sentence.

- Where: lines 2864-2877.
- Claim: "The event G_r is invariant under σ_r ... Change variables in the conditional integral."
- What is missing. σ_r swaps C_r, and C_r is not contained in H_r. So σ_r changes the conditioning σ-field F_r, and invariance is not automatic. The proof needs three facts, none of them written:
  - (a) A_r ∩ J_r^c is invariant under σ_r. This needs J_r to be symmetric under the change of second index b to 3-b. Conditions 2 and 3 of J_r are symmetric. Condition 1 says "the selected original paths exist and are unique" and does not say in which assignments. If it meant only (1,1) and (2,2), J_r would not be symmetric and the involution would fail. The intended reading has to be "in all four assignments". That reading is also what Lemma 23.1 (`transfer`) needs when it is applied to (1,b) and (2,b) at line 2879. State it.
  - (b) Given F_r, the interiors of the two copies of H_r are independent of F_r and exchangeable. σ_r swaps them and maps H_r onto H_r. This holds because the clocks and secondary rewards are i.i.d. and invariant under translation, and the translation between the sites is by an integer vector.
  - (c) The conditional probability is the product-integral version (line 2875). So the identity P(E | F_r)(σ_r ω) = P(E | F_r)(ω) holds for every ω, not just almost surely. This is what lets "each success event" be exactly invariant at line 2881.
- I checked (a)-(c) and they hold under the stated reading, so the claim is correct. The proof should say these things.

### 3. Gap (minor to moderate). The hypotheses of Lemma 23.1 for the old configuration are not all supplied.

- Where: line 2931 ("Both original assignments are then confined after the change and were confined before by U and E_r ... Apply (exactweights) with the exterior equalities in K_r").
- What Lemma 23.1 needs (line 2196): confinement, matching of exterior values, finite values, matching of secondary values among primary maximizers, and uniqueness of selected paths in both problems.
- After the change, J_r supplies confinement and uniqueness. K_r supplies the primary and secondary matching (Proposition 29.1, item 2, covers secondary values through the exchange at lines 2836-2840).
- Before the change, uniqueness and finiteness are not part of U, E_r or L_r. They hold almost surely under the original law, because the secondary rewards are continuous and searches are finite by (word). That is one line, but it should be written. Without it, item 2 of "Preserving earlier tests" holds only "up to null sets". That is enough for (momentL), but the text should say that it is enough.

### 4. Gap (minor). The density and independence bookkeeping in "Probability of the operation" is only sketched.

- Where: line 2843.
- "Hence their density bounds multiply." The eight operations act on disjoint sets of coordinates. The inner rows act on sample b at |y| ≤ d+1. The outer rows act on sample k for |u| in [1,2]. So the product bound holds for the unconditional mixtures. If the operation is applied only on the further input event and is the identity elsewhere, the density is at most the product plus one. Either way it is bounded.
- "The eight conditional probabilities ... multiply." Each success event depends only on its own row, after that row's change, and on its own fresh randomness. Given the input, these are conditionally independent. I checked this, and it is correct. But it should be said, because the inner-row success for b uses two fields whose exteriors come from both samples.

### 5. Minor. Notation collisions make the section hard to check.

- D_1 is the bound from Lemma 25.2 (`near`) at line 2711, and the box-radius factor in Proposition 28.1 at line 2610. Both appear in the same argument.
- J is a class index, the list length (line 2881 onward) and part of the event name J_r.
- L_r (an event, line 2895) sits next to L (the shell length, which appears as L/r in (matcherror)), L_n and L_*. Line 2897 separates only L_r from L_n.
- B is the spacing integer (line 2888), but B is also the parameter of Proposition 25.1 (`compact`), B_r is an event, and B is Brownian motion in Section 31.
- σ is the slack threshold, σ_r is the interchange, σ(v) is in Section 31, and σ = -df' is in Section 17.
- τ is the error in (matcherror) and τ_0 is in (groups).
- D is the cylinder half-width, and D^J_{k,b} are the prefix values at line 2838.

None of these causes an error that I could find, but each one slowed the check.

### 6. Could not verify (outside my assignment, taken as given)

I relied on the following earlier results. For each one I checked that it is used under its stated hypotheses, but I did not check its proof.

- Lemma 23.1 (`transfer`). Exact transfer of (X_o, Y_o) under confinement and matching. Used at lines 2879 and 2931. The hypotheses are met: the windows W_± are finite and nonempty, the sites lie strictly inside the experiments, and confinement covers both states of each displacement.
- Proposition 28.1 (`lines`). Used in all eight rows. Its hypotheses hold:
  - d ≥ 2 depends only on C_1(Z).
  - The two lines are separated by min(δ_1, 1/2).
  - ε < δ/20 is chosen after h.
  - H > d+1.
  - In the inner rows, the two fields share clocks on |y| ≤ D ⊃ {|y| ≤ d+1}, independently of the joint exterior.

  I did not check that its proof really covers two fields that differ on |y| > D.
- Proposition 27.1 (`manymeet`). Used twice, with R_0 = 4, range D_0 and tolerances 1/16 and w/10. The requirements R_0 ≥ 4 and 0 < η < 1/4 hold. Smaller σ only shrinks the tested family, so σ may be decreased after it is chosen.
- Proposition 24.2 (`frequency`), version 1. Used with D fixed after Z, which that proposition allows.
- Proposition 25.1 (`compact`). It is deterministic on the interval tests, and it is applied in the mixed assignments. The tests needed there come from input item 1 (outside |u| ≤ h) and from admissibility (inside).
- Lemma 25.2 (`near`) and (centerline). These give D_1(Z) and the confinement of the original assignments at every radius with E_r.
- Proposition 23.2 (`keep`) and (reduction), (totalmass).
- The cited Armstrong source labels (`y:*`, `x:*`). I did not open them.

## Steps checked and found correct

Section 29 (Proposition 29.1):

- Order of choices: Z, then d(Z), C_1(Z), C_2(Z,d), then D, D_0, then σ, δ_1(Z,σ), w, σ', h, then H (after D), ε (after h and δ), η, n. The constant in τ and in Cw^β depends only on Z through C_1, d and C_2. It does not depend on D, H, S_i, σ, σ' or the filling. D_0 can absorb the bound on the restored path because that bound depends only on Z, d and C_2.
- -ε_n ≤ x_J + z_J ≤ 0, and z_B(0) = o(1) by moving the suffix start by 2ε_n (Proposition 25.1 and input item 1).
- The separation δ_1 at u = -2 and u = -1/2. After the suffix exchange from u + 1/8, the new A path follows π_B on [-1/4,-1/8]. It has no common mark there with π_A. Both have slack below σ and stay within D_1 ≤ D_0, which contradicts item 3.
- Lower bound M_J^k + S_* - τ. The telescoping of offsets gives M_J^k + S_* + x_J^b(-1/2) + z_A^b(1/2) + (central piece). The central piece is at least -x_J^b(-1/2) - z_A^b(1/2) - τ, using x_J(0) + z_A(0) = o(1) and the short lower estimate in the filled assignment. Through a station of a window there is an extra Cw^β.
- Upper bound. Paths with no distinguished use exist in original sample k, including the displacement by item 1. The prefix and suffix have normalized scores at most C_D. The inequality Σ_{i∉I} S_i + Σ_{i∈I}(S_i - b_i) ≤ 1 + 7C_D holds: two outer pieces plus at most five remaining pieces. With H > 1 + 7C_D + 4(d+1) and S_i ≥ 10H, every row is used and b_i ≥ S_i - H. The extreme uses are in rows 1 and 4. The pieces across u = ±1 have duration at most 2ε, so the line indices agree across -1.
- (mismatch). For l = J this follows by optimality. For l ≠ J, the new class-J path follows π_l^k on [-5/4,-1]. If its slack were at most σ, it would stay within D_1 by item 1 and would contradict item 3 with π_J^k. This gives the bound x_l^k(-2) - σ + τ, which is stronger than the stated -σ/2.
- The restored path in sample b. It keeps the bands [-3/8,-1/4] and [1/4,3/8], because it is modified only on [-1/2,-7/16], [-h,1/8] and [7/16,1/2]. It uses original sample b data outside [-h,h], since it stays within |y| ≤ C_2 < D, uses no added marks, and those times lie outside the filling.
- The slack bound for s_b, and (restorecost). I redid the sum of the four row bounds with their offsets plus (mismatch). The c_0^k terms and the x, z terms of sample k cancel exactly.
- (newmax): |M^{k,b}_J - M^k_J - S_*| ≤ τ ≤ 1. For relevant paths, l = J and s_b ≤ min(σ,σ')/10 hold once 2τ + 4L_*/Q_r < min(σ,σ',w)/20. Confinement follows: window positions are within τ + w/10 + ε_n < w, and the path stays within C_2 < D/2 in between.
- Matching. The best path through any window station qualifies under (qualify). Its restoration has slack at most σ. The best path in sample b through any station has slack at most Cw^β + τ < σ and stays within D_1. Item 3 gives a common used mark on the band. In the transposed rule, a common mark means a common state just before the mark. Both pieces from the meeting to the window use only original sample b data in C_r, which is common to both. Exchanging the pieces gives the lexicographic inequality, and swapping the two stations gives equality. So both the primary and the secondary differences are constant. For continuations, the constant does not depend on the class, as Lemma 23.1 requires.
- (k,b) and (b,b) are handled by the same proof. So K_r's requirement that each original sample matches its own old exterior values is item 2 with k = b.

Section 30:

- m(1) ≤ C(log n)^C. An exception of probability O(n^{-c}) has m-mass O(n^{-c/3}) by Cauchy-Schwarz.
- C_s ⊂ H_r for s ≤ hr. Also C_r ∩ {|u| ≤ h} = H_r. So A_r is invariant under every σ_s with s ≤ r, by the subset definition. G_r^0 is F_r-measurable, so G_r is invariant under σ_s for s ≤ hr. G_r is invariant under σ_r given finding 2.
- G_r implies J_r almost surely, by Fubini. On J_r, Lemma 23.1 applied to (1,b) and (2,b) gives the exchange of (X_o, Y_o) with (X̄, Ȳ). The weight product is preserved. |Δ(σ_r ω) - Δ(ω)| ≤ 4Q_r follows from J_r(3) and (newmax): each Δ^{k,b} is within 2Q_r of M_A^k - M_B^k.
- The map ω to σ_{r_{j_*}}(ω) is a measure-preserving involution, given r_{i+1} ≤ h r_i.
- The rows at r are the shells [r/2,r] and [r,2r] on each side, since r/L is a power of 2. The changed region at r lies in H_s for s ≥ 2^B r, by 2^{1-B} ≤ h and W_r ≤ W_s. So F_s, B_s, P_s and P_Ξ(K_s) are unchanged. A_s is unchanged because of P_r before and after. This gives item 3 of "Preserving earlier tests".
- (protection). V_I ≤ Z 2^{Bλ_0/2} implies E(I,s) for all s ≥ 2^B r, because χ(h_I,s) ≥ 2^B. The second test follows from (density) and Markov's inequality.
- Parity independence. Each test at r uses only absolute time distances in [r/2,2r]. This gives the bound 2·2^{|D_n|} η^{δ_*|D_n|/2}, and a fixed small η makes it O(n^{-10}) over polynomially many pairs. The total failure fraction is a bounded multiple of δ_* = 1/200, which is below 0.1.
- (manyL). On a successful operation, the new exterior matches the old one, and every filling that passes A_r is admissible. So J_r holds for almost every filling, using (density) for the null sets. That gives G_r^0. Subtracting the protection failure leaves probability p_*/2 for K_r.
- (momentL). On U ∩ L_{r_j} ∩ {j_* > j}, a successful operation makes j_* = j and preserves the weights and a_j. Applying (density) to f = ΛΛ̄ 1_{j_*=j} λ^{a_j} gives the one-step inequality. Summing over j gives the geometric series (λ^{a_{j_*}} - 1)/(λ - 1). Then absorb, using λ^{|D_n|} ≤ n^{c_1/2}. λ_* depends only on p_*, C_Ξ, c_1 and h_0, and none of these depends on λ_*.
- Random lists. The spacing is at least 2^{B+1}. The expected number of missed L tests is at most 0.2J. By Chernoff, P(a_{J+1} < J/2) ≤ e^{-0.09J}. λ^{-J/2} with J ≥ c_B log n gives a power of n.
- Final step. Q_r/Q_n ≤ C n^{-h_0/80}, by ρ = 1/10 in (growthQ) and r ≤ n^{1-h_0/8}. Averaging with the image gives C n^{-h_0/80} m(1) + m(j_* = J+1).
- From (toswap) to Theorem 22.1. The two samples are independent, and Σ E Ȳ = 1 + O(n^{-c}) by (reduction) with constant test. Γ_{n,v} depends only on n and v.

Use in Sections 31-33:

- Section 31, singleton groups {0} and {k} with φ = 1. I checked that R(1) = G(k+1) - G(k), by the call remainder identity and stationarity. The range s ≤ k ≤ W n^{τ_0} - 1 satisfies (groups), since a_0 ≤ τ_0. The comparison of Γ_{n,v} and Γ_{t,v} for n ≤ t ≤ 2n uses one N that is admissible at both scales.
- Proposition 31.1 (`gauss`). The test Qφ(Q·), divided by Cε^{-2}, meets ‖φ‖_∞, Lip φ ≤ 1. The offers include independent Gaussian noise. Theorem 22.1 is stated for deterministic offers, so conditioning on the noise is legitimate. The sites lie in [-n^β W, n^β W] ⊂ [-n^{τ_0} W, n^{τ_0} W], and the gaps are at least s ≥ n^{-τ_0} W. The lag in Theorem 22.1 is played by the noise on the shortened gap, and Δ is formed without it, as the text says.
- So Sections 31-33 use Theorem 22.1 only within its stated uniformity over N, groups and offers. I found no use outside it. Uniformity over the slightly enlarged velocity interval rests on the uniformity claims of all the earlier results. I did not check those.

Standard facts: I found none reproved at length in Sections 29-30. The exchange argument at lines 2836-2840 is the usual exchange argument for exact differences, not a named theorem. The Chernoff step is cited as exponential Markov.

## What I did not check

- The proofs of Lemma 23.1, Proposition 23.2, Proposition 24.2, Proposition 25.1, Lemma 25.2, Proposition 26.1, Proposition 27.1 and Proposition 28.1. Above all, I did not check that Proposition 28.1's proof covers two fields that differ outside the common region, or that its success bound holds for every choice of lines at once, as distinct from each fixed choice. Section 29 needs only the fixed-choice version, because the lines are fixed by the input.
- Whether the interval tests of Lemma 24.1 (`joined`) and Proposition 25.1 hold in the mixed assignments with the same Z. I took this from input item 1 and from Proposition 24.2, version 1.
- The measurability claims (lines 2706 and 2875), beyond noting that they are plausible.
- The cited Armstrong source (FPP-fluctuations, version 20261213T145302Z) and the companion paper CLT.
- Sections 31-33 beyond how they use Theorem 22.1 and (ratioG).

---

Referee: Claude Opus 5.5 in a fresh context, with no access to the author's reasoning or to the adviser's suggestions, 15 December 2026.
