# Referee report: Sections 5 and 6 of "An invariance principle for planar growth"

Manuscript: `agents/astra-universality/results/universality.tex`, frozen copy at commit 45d78c5. Line numbers refer to that file. Assignment: Section 5 (lines 431-568), Section 6 (lines 569-699), and their use in Section 7 (lines 700-762).

## Verdict

Yes. Sections 5 and 6 prove the equality (6.3) (`testlaw`, line 590) for the class of random barriers fixed at line 570. That equality is the only output of these sections that Section 7 uses, and Section 7 uses it within that class. I found no error. I checked every exponent, every conditioning step and the one correlation inequality. The main weakness is exposition: the adaptive hybrid argument in Lemma 5.2 is very compressed, and several standard facts are used without a citation. Each gap below can be filled with the material already in the paper.

## Findings, most serious first

### 1. Gap (moderate, fillable): the hybrid argument in Lemma 5.2 is only sketched (lines 558-566)

Claim: the laws of the two adaptive records differ by O(h^60) in total variation, uniformly over grids and rules.

The argument compares hybrids indexed by the cell j where simulation starts. The hybrids are described in words ("use the original pair for strings starting before j, then the simulation, retaining the actual last right increment at the transition"). They are never written as explicit random variables. The reader has to reconstruct the following points.

- Hybrid j and hybrid j+1 differ only on the event that a string starts at cell j. This event is decided by the record through cell j-2 (line 560).
- On that event, hybrid j+1 uses the actual triple (L, Z_{j..k}, M_k). Hybrid j uses the retained M_prev, a fresh left increment, a fresh Brownian middle with noise, and a fresh right increment.
- Once the simulated future is integrated out, the test of the full record becomes a bounded measurable function f_k(history, L, Z_{j..k}, M_k). The end indicator at k does not depend on M_k.
- Summing the product-law expressions over k gives the simulated string exactly, because the middle laws are consistent and the law of the right factor does not depend on k.

I reconstructed each step and it holds. Separation at the cut p-g (sites at distance g, much larger than 2ρ) gives O(h^∞). Lemma 5.1 gives O(h^90) per pair (j,k). There are at most 2n^2 pairs, with n at most h^{-12}. The jump comparison costs n·O(h^∞). The cases j=1 (no history, left increment unused) and a string that runs to the end of the interval also work. A written proof should still define the hybrids as functions of named random variables. Otherwise the measurability of "the history on the start event, with a cemetery value otherwise" (line 560) and the summation over k (line 564) cannot be checked line by line.

Severity: expository. No step fails.

### 2. Gap (minor, fillable): Lemma 3.1 is applied to fields for which it was not stated (lines 442, 447, 601)

Lemma 3.1 (`cost`, line 273) is stated for the subsequential limit S = K/c with its own units. Sections 5 and 6 apply it to P, Q and Q^T at durations up to T+1, with units h^{1/3} and h^{2/3}, and to inputs whose law only has a bounded density relative to B - d|x|.

The proof of Lemma 3.1 uses only the envelope (2.2), and (2.2) follows from (1.5). Lemma 3.4 (`standard`) supplies (1.5) for P on (0, T+1] with T-dependent constants. Lemma 4.1 (`ref`) supplies it for Q and Q^T. The normalized parameter is H = 1, and the drift condition holds: a d-Lipschitz drift has normalized constant d·t^{1/3}, which is at most b/4 by the choice of d at line 570. For density-dominated inputs, multiply the probability bounds by the density bound. So the transfer is valid. It should be stated once, with the hypotheses checked.

### 3. Gap (minor): small unstated points in (6.5) and in Lemma 6.2

- (6.5), line 611. The Hölder step needs the law of the increments of L_0 in the window [x-D, x+D] to have a bounded density relative to the window increments of B - d|·|. This follows from the bounded density on the whole path by taking a conditional expectation, but it is not said. The exit estimate of Lemma 4.1 is stated for inputs B + φ. It is applied to L_0 through density domination. That is valid but also unstated.
- Lemma 6.2, line 650. Harris's inequality needs E_i^- and E_i^+ to be functions of one family of independent coordinates. E_i^+ uses B at the candidates of the block. E_i^- uses B on [x_i-1, x_i+1]. Both lie in [x_i-1, x_i+1] because a block has at most ⌊1/r⌋ cells of length r, hence length at most 1 (line 637). This containment is what makes the outward orientation of increments well defined. It should be stated.

Neither point affects correctness.

### 4. Standard facts used or reproved without a checked citation

- Cameron-Martin theorem (the density of Brownian motion shifted by a deterministic drift in the Cameron-Martin space). Used at line 489 ("the density adds drift 2z"), line 611 (sixth norm of the density of -d|·|) and line 655 (the L^b norm of the density of the triangular shift, "by the formula for a constant drift on each linear part"). The formula is derived in words rather than cited. Cite the Cameron-Martin theorem with a locator.
- Reflection principle and the two-sided small-ball bound. Used at line 624 (oscillation bounds) and line 650 (two independent sides of a variance-four Brownian motion stay above -44η with probability at most Cη^2). Section 3 cites [Eth, Theorem 4.9]; Sections 5 and 6 cite nothing.
- Harris inequality for product measures. Cited as [Her, Theorem 6.3]. I checked that statement (ALEA 15, 2018, p. 148). It is exactly the Harris/FKG inequality for countably many independent real coordinates, including the reversed inequality for one increasing and one decreasing function. It matches the use. Hermon credits it to Harris (1960) and to Grimmett (1999), Section 2.2. A primary or textbook citation would be more natural than a percolation paper.
- Full support of Wiener measure on the weighted space E_0 (Section 7, line 706). This is reproved by a short argument. The argument is correct, but it is a standard fact.

### 5. Minor: notation clashes that make checking harder

- r is the cell length in Sections 5 and 6, and the separation parameter in (1.6). Section 5 then applies (1.6) at a third value, ρ/h^{2/3}.
- L and M are generating functions in Lemma 5.1, and also the lower barrier and the half-length of J in Section 6.
- n is the number of cells in Lemma 5.2 and T/h at line 598.
- R is the profile, and also h^{-1/100} at line 616.
- H is the gap length in Section 6 and sqrt(w)/u in Section 3.
- S means one of P, Q, Q^T in Section 5, but only P or Q in Section 6.

### 6. Minor: stated rates are weaker than what is proved

Lemma 5.1 states O(h^90). The proof gives O(h^{100}/sqrt g) plus O(h^∞). The Taylor degree k needed for the second term is about k ≥ 240·A to reach h^A, which is allowed because k is arbitrary. This is harmless.

## Steps checked and found correct (proved)

### Section 5

- Scales (line 436). ρ/h^{2/3} = h^{-1/240}, l/ρ = h^{-1/240}, l/g = 2h^{1/120}. So h^{2/3} ≪ ρ ≪ l ≪ g, with power ratios.
- Separation (1) (line 444). The normalized start distance has all moments (Lemma 3.1). The radius ρ/2 is h^{-1/240}/2 normalized units, which gives O(h^∞) uniformly over h^{-12} sites. Adding a deterministic Lipschitz drift is allowed, because the normalized slope is O(h^{1/3}).
- Separation (2) (lines 445-447). Restrict to the normalized radius (ρ/h^{2/3})^α. Conditional on B, each restricted change is an h^{1/3}-Lipschitz function of its own section in the supremum norm. Sites across a cut are at least 4ρ apart, which is more than three normalized separation units. Hypothesis (1.6) for P (Lemma 3.4, small h, possibly smaller α) and for Q, Q^T (Lemma 4.1) then costs C_m k^a h^{m/240} times a fixed power of 1/h. Applying it conditionally on B is legitimate because B is independent of the kernel. The polynomial truncation at h^{-1} is fine.
- Lemma 5.1, first step (lines 465-497).
  - Output increments on [p-2l, p] and [q, q+2l] are exact independent N(0, 4l) variables, independent of Z, by (3.5) (`Pcurrent`).
  - The algebra Y(p)-Y(p-2l) = U_l + (B(p-l)-Y(p-2l)) is correct. The bracketed pieces have the laws of V_l at p-2l and U_l at q+2l.
  - Cuts at p-l and q+l leave sites at distance l ≥ 2ρ.
  - (5.1) follows coefficientwise.
  - For p=q, U_l+V_l = B(p+l)-B(p-l), so F_1(z,z) = 1 exactly.
  - The differentiation giving (5.2) is correct. The omitted Gaussian term has tilted mean zero. The tilt is drift 2z on [p-l, p+l].
  - Localization and (3.5) with a = 2z give mean hz^2. The finite-difference argument transfers O(h^∞) to every fixed derivative.
  - L ≃ exp(hz^3/3) and M ≃ exp(-hz^3/3). Then F_φ ≃ Eφ(B_I)·L(u)M(v), which is (5.3). Moments of U_l^S and -V_l^{S'} agree for any S, S' in {P, Q, Q^T}.
  - No exponential moment of a score is used. The series are formal throughout, as stated.
- Lemma 5.1, second step (lines 499-502).
  - After resampling outside [p-l, q+l], the triple at distance g equals the triple at distance l convolved with independent N(0, 2(g-l)) variables, up to O(h^∞).
  - Dropping ξ_p and ξ_q costs C h^{100}/sqrt g. Conditioning on ξ_p and translating the other Gaussians gives the Lipschitz bound C_j g^{-j/2}|I| h^{-100}.
  - The Taylor remainder is C_k (l/g)^{k/2}, using ||U_l||_k ≤ C_k sqrt l (valid since h^{1/3} ≪ sqrt l).
  - The one-dimensional comparison of U_g^S with -V_g^{S'} follows the same way.
- Lemma 5.2 table (lines 524-534). For the column -S'_h(-B), I checked that L_C = -U_g^{S'}[-B] + ξ_p and M_C = -V_g^{S'}[-B] - ξ_q, and that the middle factor has the law of B_I + ξ^0. The increase across a skipped cell is exactly M_C + L_{C'}, and the midpoint value B(q+g) cancels.
- Lemma 5.2, independence structure (lines 560-562).
  - The history uses B increments left of p-g and changes at sites at or left of p-2g. The triple uses B increments right of p-g and changes at sites at or right of p. The common subtraction removes absolute levels.
  - After integrating the observation noise of standard deviation h^{100}, the test is C·sqrt(N)·h^{-100}-Lipschitz in the true levels, by translating the Gaussian density. So it is Lipschitz in the changes even though the rule can be discontinuous.
  - No choice depends on noise that is later treated as independent: the rule sees only noisy observations, and the noise is integrated before decoupling.
- Lemma 5.2, jump comparison (line 566). From Y to X the increases are V_g^S + N versus N - U_g^{S'}. From X to Y they are N + U_g^S versus N - V_g^{S'}. Both distances are O(h^∞) by the one-dimensional part of Lemma 5.1, with S and S' exchanged where needed. A common rule contracts total variation.

### Section 6

- Reduction (line 598). Using (2.3) (`mc`) at a fixed time triple for S and for Q, J_S(s+h) is the expectation in experiment (+) with Y = S_h B and X = B. J_S(s) is the expectation in experiment (-) with X = -Q^T_h(-B) and Y = B. The barriers A = Q_{T-s-h}L and U = -S_s^T V have the same law in both, and are independent of the step kernel and of B. Also J_S(T) = E H_{L,-V}(S_T B, B), and J_S(0) does not depend on S.
- Moment bounds (lines 601-605). The tail C_m(1+w^{-2/3})z^{-m} gives moments uniform in w ∈ (0, T+1]. W bounds every admissible |c| and half the length.
- (6.5) (line 611). D = (log 1/h)^{2/3} makes the Gaussian exit bound of Lemma 4.1 O(h^∞). The sixth norm of the drift density is exp(C d^2 D) = h^{-o(1)}. Hölder and Brownian invariance of Q give the bound. It holds conditionally on U, because A_0 is independent of U and B. Only the lower barrier is compared locally to Brownian motion, so no exit estimate for P is needed. This is the right design: hypothesis 2 gives only polynomial tails for P.
- Good event (lines 618-624). η^2/r = h^{-1/300} and (h^3)^2/h^{10} = h^{-4}. The change estimate at threshold η/4 = h^{1/3}R/4 holds on O(M) windows. The exterior bounds give A ≤ -5d|x|/8, U ≥ 5d|x|/8 and |X|, |Y| ≤ d|x|/4, so admissibility on J equals admissibility on the line.
- Lemma 6.2 (lines 629-660).
  - The window -η ≤ U(x_i)-A_0(x_i)-c_1 ≤ 41η and the length bound 42η are correct.
  - Both events E_i^± hold with margin 43η ≤ 44η.
  - c_1 is independent of everything, so integrating its bounded density gives a factor Cη.
  - Harris: conditional on U and on the replacement path W, E_i^- is increasing and E_i^+ is decreasing in the outward increments of B. So P ≤ P(E_i^-)·p_i ≤ Cη^2 p_i. Then (6.5) gives h^{-o(1)} η^{5/3} p_i^{5/6}.
  - Coloring: there are ⌈3η^2/r⌉+3 colors, and candidates of one color are more than 2η^2 apart. The 45η tent makes a strict winner. The tent has ∫τ'^2 = 2·45^2, so the density has L^b norm e^{Cb}. Then p_i ≤ e^{Cb} w_i^{1-1/b}, and the w_i in one color sum to at most 1.
  - With b = sqrt(log 1/h), the sum of p_i per block is at most h^{-o(1)} η^2/r. Hölder over at most 1/r cells finishes the block.
  - The total is R η^{16/3}/r = h^{479/450}, and 479/450 > 21/20.
  - I compared this with [SP, Lemma 65.5] (`work/zongrui/General SPDE last checkpoint.pdf`, p. 245-246). It is the same argument with other parameters. The citation matches.
- Proof of Proposition 6.1 (lines 662-698).
  - The grid has at most about 4M h^{-10} ≤ h^{-12} sites and depends only on the barriers.
  - Discretization costs 3h^3, using minimizers of U so that no modulus of U is needed. Noise costs at most twice the largest error.
  - Equivalence of the alternating test with the simultaneous test: for a feasible z the initial margin is at least dM/4 - o(1) > 10η. The margins sum to at least 39η. An observed cell keeps its margin above 8η. A skipped cell has old margin in (6η, 12η] and new margin at least 27η. I checked all four sub-cases (Y or X observed, skip after Y or after X) and the use of A + 40η ≤ U.
  - The rule at fixed z depends only on the barriers and the observations, so Lemma 5.2 applies conditionally on the barriers.
  - Integration over |z| ≤ h^{-1} costs O(h^59).
  - The step error is O(h^{21/20}). There are T/h steps, so the total is O(h^{1/20}) → 0. Since J_S(T) and J_S(0) do not depend on h, (6.3) follows. The order of limits is correct.

### How Section 7 uses these results

- Line 708 passes from the random barriers of line 570 to deterministic L, V in -d|·| + E.
  - Conditioning on small balls gives densities 1/P(ball), which are bounded. P(ball) > 0 by the full-support argument at line 706, which I checked.
  - c_1 is uniform on a shrinking interval and c_2 = V(0), as Section 6 requires.
  - Maximizers are confined because d|x| dominates sublinear terms. Domination by W gives the limit.
  - d depends on T. This is consistent, since the spike functions L_n, V_n use the same d.
- Spike argument (lines 711-721). The limits are max(a, V_*) and U_*. The negative right derivative of H at a is P{V_* ≤ a, U_* < -a}, by bounded difference quotients. At a = 0 these events form a π-system that generates the joint finite-dimensional laws of (B, S_T B). This gives (B, P_T B) =law (B, Q_T B).
- Dauvergne and Zhang. I read Theorem 1.3, (2) and (6) in arXiv:2412.13032v3. The four hypotheses (fixed-time KPZ fixed point marginals on NW, independence over disjoint intervals, the monotonicity "g ≤ K_{s,r}f implies K_{r,t}g ≤ K_{s,t}f", and shift commutation) match what Section 7 verifies at line 726. The output space UC_0 in (2) contains continuous functions bounded above.

### External citations checked

- [U, Section C13] is Section C13, "Comparing observations of two profiles", in `unified/kpz-unified-proof.tex`, which contains `lem:outer` and `lem:alternate`. The structure matches. That version assumes exact locality. The manuscript replaces it by (1.6) plus observation noise, as [SP, Section 65.4] does (Lemma 65.3 there uses noise σ_* = r^{-600}). The manuscript gives its own proofs, so it does not depend on these sources.
- [U, Section C14] compares both barriers locally to Brownian motion. That would need Gaussian exit tails for P, which the present hypotheses do not give. The manuscript correctly switches to the one-sided argument of [SP, Lemma 65.5].
- [Her, Theorem 6.3] was checked as described in finding 4.

## Lemmas from Sections 1-4 relied on, and whether their hypotheses hold where used

- (3.5) `Pcurrent` for P, and Lemma 4.1 for Q and Q^T. Exact Brownian invariance and mean t·a^2/4. Used in Lemma 5.1 with a = 2z, |z| ≤ 1. Hypotheses hold.
- Lemma 3.1 `cost`. Used with H = 1 and normalized drift slope O(h^{1/3}) in Section 5, and at most b/4 in Section 6 by the choice of d. Valid through (2.2), as in finding 2.
- Lemma 3.4 `standard`. (1.5) for P on (0, T+1], with the lower bound only near the diagonal (only the diagonal is used), and (1.6) at small h. Used within its range.
- Lemma 4.1 `ref`. Gaussian exit bound for Q at durations in [0, T] with Lipschitz drift. Used in (6.5) with D = (log 1/h)^{2/3}. Valid.
- (2.3) `mc` at fixed time triples, translation invariance, and independence of slabs. Used at line 598 for countably many triples.

## What I did not check

- The proofs of Sections 1-4. I took Lemmas 3.1, 3.4 and 4.1, Proposition 3.3 and (3.5) as given. In particular I did not check the verification of (1.6) for Q through Brownian last passage (lines 398-407), which Section 5 relies on for Q and Q^T.
- The rest of Section 7: the removal of g_0 and g_1 (line 734), the unit formulas, the uniformity paragraph (line 743) and Corollary 7.2.
- Section 8 and the applications.
- The cited results of Dauvergne, Ortmann and Virág, and of Busani, Seppäläinen and Sorensen. These enter Sections 5 and 6 only through Lemma 4.1.
- Beyond the structural comparison above, I did not check [U] and [SP] line by line. The manuscript's proofs do not use them as black boxes.

---

Referee: Claude Opus 5.5 in a fresh context, with no access to the author's reasoning or to the adviser's suggestions, 15 December 2026.
