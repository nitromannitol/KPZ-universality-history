# Notes

Page numbers refer to the original PDF. Each part lists its entries by section.

## Whole-paper edits (8 entries)

- Whole paper: θ₋ = 1/10 and θ₊ = 11/20 (Definitions 2.3 and 5.1) are written as their values wherever the PDF writes θ₋ or θ₊ (rule 12); derived exponents are written as single fractions, for example (1+θ₊)/2 = 31/40.
- Corollary 10.5 (p. 112): its constant C₁ = 2^{10} is written as 2^{10} in Sections 10, 13 and 14 (rule 12).
- Title page: new title "Convergence from the Burgers equation to the directed landscape", authors added, abstract written (the PDF has an empty abstract).
- p. 10-11: the false sentence that the extension to first- and last-passage percolation with general weights remains open is replaced by "First- and last-passage percolation with general weights are treated in the companion papers [BYZ26b, BYZ26a]."
- p. 32, Section 2.11: the sentence reporting that [DZ24] describes first- and last-passage percolation with general weights as far out of reach is kept as printed, and one sentence follows it: "These two models are treated in the companion papers [BYZ26a, BYZ26b]."
- p. 35, Section 3.3: the sentence fixing the arXiv version of [BCK14] used for theorem numbers is deleted (rule 17); the bibliography entry keeps the version.
- Bibliography: the QS23 note drops "(May 2025)"; BYZ26a and BYZ26b are the companion papers, as preprints of 2026.
- Sections 7 and 12: α = 2θ₊/(1+θ₊) = 22/31 is written as its value (rule 12), with derived exponents as single fractions.

## Suspected errors (9 entries)

### Section 8
- p. 88, proof of Lemma 8.6, "Exponential moments": "|X| ≤ Z_r ≤ 3Z_r" has a redundant middle step; the following bound then uses |X| ≤ 3Z_r (factor 9 and the exponent 3λZ_r ≤ Z_r/(2C_2)), which is valid but weaker than needed. Harmless; transcribed as printed.
- p. 86, proof of Lemma 8.4: the constant 6C in the bound on (Y(v_j) − Y(v_{j+1})/2)² is larger than needed (4C suffices from (8.3), (6.10) and q_{2v} ≤ 2q_v). Harmless upper bound; transcribed as printed.

### Section 16
- p. 223, proof of Theorem 16.1: the symbol eps_T is redefined as max(eps_T(m,D,kappa'',Lambda), eps^0_T), reusing the name of the function eps_T of Lemma 16.14 for a new quantity. The mathematics is fine; this is only overloaded notation. Transcribed as printed.
- p. 218, paragraph after Lemma 16.11: "nu_in(Concl_t)" is shorthand for the nu_in-measure of the section {omega_in : omega_out + omega_mid + omega_in in Concl_t}. Transcribed as printed.
- p. 221, proof of Lemma 16.14: "here we used that B_v >= 1 for v >= 1" uses the italic scale function B of Theorem 12.3, evaluated at v. In this section it shares its letter with the sans-serif dyadic interval B_v (\mathsf{B}_v). The fonts are kept as printed. No mathematical error.
- No step was found to be wrong. Checked by hand: the constants in the proof of Lemma 16.10 (K + 2^{1/8} + 1 + delta/8 <= K + 3, and -delta + 3delta/8 <= -delta/2), the bound 3Q xi in (16.16) for xi < 1/4, and the constants 18 Q xi and 3Q sqrt(2k_0/N_T) in the proof of Theorem 16.1. The constant 2(13 C_5)^{2/3} on p. 222 matches E[J^{3/2} 1_{C_kappa}] <= 13 C in Lemma 12.2(a), as transcribed in sec12.tex.

### Section 20
- p. 263, proof of Lemma 20.22(iii): (20.9) is applied with w = δ ∈ (0,1], but Lemma 20.21 is stated for w ∈ [0,t]. When t < 1 and δ > t this is outside the stated range. The proof of the bound on Λ⁰_A (p. 262) handles the same point by writing "with max(t,1) in place of t"; the proof of Lemma 20.22(iii) does not. This is harmless where the lemma is used (δ = t/n ↓ 0), but the remark is missing. Transcribed as printed.

### Appendix A
- p. 275, proof of Lemma A.1(v): the proof shows P(S > z) ≤ 2e^{-z} and then applies (ii), which assumes a bound on P(|X| ≥ u). Getting from ">" to "≥" takes a limit u' ↑ u. This is a small, harmless gap. Transcribed as printed.
- p. 282, proof of Lemma A.9(iii): r is used both for the number of points y_1 < ... < y_r and for the index of the increasing sequence of point sets in "V = lim_{r→∞} V_r". This is a harmless overload of notation. Transcribed as printed.

## Reproved standard results (47 entries)

### Section 4
- p. 48, proof of Lemma 4.5(iii): the second paragraph reproves Fekete's lemma for superadditive sequences, applied to a(t) = E P_t (M. Fekete, Math. Z. 17, 1923). The PDF itself names it and points to Lemma A.5(ii). The proof is kept, and the remark "This is Fekete's lemma, Lemma A.5(ii)" is kept as a sentence.
- p. 50, proof of Lemma 4.5(vii): the insertion argument derives the statement for Lebesgue-almost every inserted tuple from the Mecke equation, then notes "this is Lemma A.2(iv)". It reproves a lemma of the appendix that follows from the Mecke equation. Kept as printed.
- p. 45, Lemma 4.3: measurable enumeration of the points of Π in a bounded rectangle in time order. This is close to the standard fact that locally finite point processes on R^2 are proper ([LP18, Chapter 6]; exact locator not checked, since no source could be consulted). Kept as printed.

### Section 5
- p. 53, Lemma 5.4 proves the standard conversions between tail bounds and the Orlicz norms psi_1 and psi_2 (sub-exponential and sub-Gaussian tails). The proof is kept as printed. A standard source is Vershynin, High-Dimensional Probability (2018), Sections 2.5 and 2.7; that locator is not checked.

### Section 6
- p. 67, Step 2 of the proof of Lemma 6.1: the argument that the limit coordinates K_1, ..., K_n are independent copies of K (expectations of products of bounded continuous functions, then a pi-system argument) reproves the fact that a product of weakly convergent sequences of laws on separable spaces converges to the product law (Billingsley, Convergence of Probability Measures, 2nd ed., Theorem 2.8, key Bil99; locator from memory, not checked). It is a short in-line argument. Kept as printed.
- p. 68, Step 5 of the proof of Lemma 6.1: the lower-tail bound for a sum of independent indicators, obtained from the exponential Markov inequality, is the Chernoff bound (Chernoff 1952). It is a two-line computation. Kept as printed.

### Section 7
- p. 82, Step 5 of the proof of Lemma 7.7: the identity E[Φ(W,X,Δ) | F_+] = Φ̄(X,Δ), for W independent of F_+ and (X,Δ) F_+-measurable, is the standard substitution (freezing) property of conditional expectation, a special case of the disintegration theorem in Kallenberg's Foundations of Modern Probability [Kal21], chapter on conditioning and disintegration (locator not checked). The PDF proves it in one sentence by the monotone class theorem; kept as printed.

### Section 9
- p. 99, proof of Lemma 9.10(c): the identity sum_{l=1}^N f(t_l)(v_l - v_{l-1}) = f(t_{N+1})v_N - f(t_0)v_0 - sum_{l=0}^N (f(t_{l+1}) - f(t_l))v_l is Abel's summation by parts. The PDF checks it in one line ("both sides equal ..."). Kept as printed.

### Section 10
- p. 120, proof of Lemma 10.13: the PDF names Hadamard's inequality (det G <= prod_j G_jj for positive semidefinite G) and then proves it through the AM-GM inequality applied to the eigenvalues of the normalized matrix. Standard result: Hadamard's determinant inequality (J. Hadamard, 1893); for example in Horn and Johnson, Matrix Analysis. Locator not checked. Proof kept.
- pp. 112-113, proof of Lemma 10.6(b): shows that the image of a Poisson process on I x R with intensity Lebesgue measure under the measure-preserving bijection T_lambda is again such a process, by checking independent Poisson counts on disjoint sets. Standard result: the mapping theorem for Poisson processes (Kingman, Poisson Processes, 1993, Section 2.3; Last and Penrose, Lectures on the Poisson Process, 2017, Theorem 5.1). Locators from memory, not checked. Proof kept.
- p. 113, proof of Proposition 10.4: derives P(E_{m,V} | Pi_{R\I}) = phi(Pi_{R\I}) from Fubini's theorem for the independent pair (Pi_{R\I}, Pi_I). This is the standard substitution formula for conditional probabilities given one of two independent random elements (for example in Kallenberg, Foundations of Modern Probability). Locator not checked. Proof kept.

### Section 11
- p. 124-125, proof of Lemma 11.2, second paragraph: proves E[f(X,Y) | G] = phi(Y) with phi(y) = E f(X,y), for X independent of G and Y G-measurable, using the monotone class theorem. This is the standard "freezing" consequence of the disintegration theorem, for example Kallenberg, Foundations of Modern Probability, disintegration theorem (Theorem 6.4 in the 2nd edition). I have not checked this locator. Proof kept.
- p. 128, Lemma 11.9: the PDF says "the following form of Lemma 4.5(ix), which we prove for completeness". It proves the ordering of geodesics whose endpoints are ordered by the max/min exchange argument. This is a version of the paper's own Lemma 4.5(ix) and a standard monotonicity argument for geodesics in planar last-passage models. Proof kept.

### Section 12
- p. 143, Lemma 12.5 is the multivariate Mecke equation for the Poisson process Π_K, conditionally on σ(Π_{R\K}, Ξ). A source is Last and Penrose, Lectures on the Poisson Process, Theorem 4.4. I wrote this locator from memory and did not check it. The paper's proof takes four lines and deduces the lemma from its own Lemma A.2(iii), the conditional Mecke equation, so in effect it is already a citation plus a reduction.
- p. 142, Lemma 12.4(a): E(π) = E(ℓ) + E(π − ℓ) for a path π and its chord ℓ. This is the orthogonal splitting of the Dirichlet energy into the affine part and a part vanishing at both ends, proved by expanding the square. It is elementary and not a named theorem. No action suggested.

### Section 13
- p. 167, after the proof of Lemma 13.3: the "Fatou form" of the portmanteau theorem (if Z_N => Z in a metric space and f >= 0 is continuous, then E f(Z) <= liminf E f(Z_N)) is proved in two lines by truncation and monotone convergence. Standard; see, for example, Billingsley, Convergence of Probability Measures, 2nd ed., Theorem 3.4 (locator from memory, not checked). Proof kept.
- p. 172, part (g): the argument that O_p has a unique maximizer when the convex function Phi is differentiable at p shows that each maximizer x_i gives a subgradient x_i - y of Phi at p. This is the standard fact that a convex function is differentiable exactly where its subdifferential is a single point; see Rockafellar, Convex Analysis, Theorem 25.1 (locator from memory, not checked). Proof kept.

### Section 14
- p. 178, Lemma 14.8(a): for a G-measurable X and a Y independent of G, E[h(X,Y) | G] = H(X) with H(x) = E h(x,Y). This is the standard substitution property of conditional expectation, a special case of the disintegration theorem, see Kallenberg, Foundations of Modern Probability (locator not checked). The proof by the monotone class theorem is kept.
- p. 178, Lemma 14.8(b), first assertion: E[Z | Pi_{R\J}, Psi] = E[Z | Pi_{R\J}] when Psi is independent of (Z, Pi_{R\J}). This is the standard fact that adding an independent sigma-field does not change a conditional expectation, see Williams, Probability with Martingales, Section 9.7(k) (locator not checked). The proof by a pi-system is kept.

### Section 15
- p. 194, Lemma 15.4(iii) with its proof through the disintegration of Lemma A.7(ii): the statement follows from the universal measurability of analytic sets (Lusin). Z(A) is analytic, hence Z_*P-measurable, so it contains a Borel set G with Z_*P(Z(A) \ G) = 0, and A is contained in Z^{-1}(Z(A)). Source: Kechris, Classical Descriptive Set Theory, Theorem 21.10. I have not checked this locator. Transcribed as printed.
- p. 193-194, Lemma 15.3(iv),(v): elementary facts. (iv) splits the discrete kinetic energy into the chord term plus the energy of the deviations, and (v) is the Cauchy-Schwarz inequality. Transcribed as printed; the coordinator may judge whether a one-line citation is preferable.

### Section 16
- p. 211, Lemma 16.2: the composition identity F_{s,t}(x,y) = sup_z {F_{s,u}(x,z) + F_{u,t}(z,y)}, that is, the dynamic programming principle for last-passage values. It is standard, but it is proved here for this paper's Poisson model with the half-open convention. Proof kept. No source locator checked.
- p. 214, Lemma 16.5: the proof uses the independence of the restrictions of a Poisson process to disjoint sets, a standard fact, to identify a conditional law. The lemma itself is specific to the random grid. Proof kept. Listed only as borderline.
- p. 214, Lemma 16.6: the core step is the Pythagorean identity for orthogonal L^2 martingale increments, sum ||Z_{u_{n+1}} - Z_{u_n}||^2 = ||Z_{u_s} - Z_{u_0}||^2. The grouping into k_0 residue classes is specific to the paper. Proof kept. Listed only as borderline.

### Section 17
- p. 230, proof of Lemma 17.6, paragraph "We now show that h is constant on Omega_m": the mollification argument reproves that a continuous function whose distributional first derivatives vanish on a connected open set is constant (see, for example, L. Hormander, The Analysis of Linear Partial Differential Operators I, Section 3.1; theorem number not checked, and the book is not in the bibliography). Proof kept as printed.

### Section 18
- p. 239, proof of Proposition 18.7, "The construction for the Poisson model": the Laplace functional computation showing that Pi^{(x)} = (Pi cap Sigma_x) cup (Pi'_x minus Sigma_x) is a Poisson process with intensity Lebesgue measure reproves the restriction and superposition theorems for Poisson processes (for example [LP18], restriction and superposition theorems in Chapters 5 and 3; theorem numbers not checked). Proof kept as printed.
- p. 234, Section 18.2: the independence of L(.,r;.,s) and L(.,s;.,t) for r < s < t is derived from the independent increments of [DOV22] and continuity. This is a standard consequence of the definition of the directed landscape. No locator was checked, so the proof is kept.

### Section 19
- p. 243, Lemma 19.4 and its proof are the gluing lemma for two couplings with a common marginal, built from regular conditional laws. See for example Villani, Optimal Transport: Old and New (2009), Chapter 1, "Gluing lemma". That locator is from memory and has not been checked. Kept as printed.
- p. 244, proof of Lemma 19.6, Step 4: the sentence "Two holomorphic functions on the connected set U that agree on the open set U∩R² coincide: their Taylor coefficients ... by the identity theorem, on U" proves the uniqueness theorem for holomorphic functions of several variables that agree on an open subset of R^n. This is standard, for example Range, Holomorphic Functions and Integral Representations in Several Complex Variables, Chapter I. That locator has not been checked. Kept as printed.

### Section 20
- pp. 256–257, Lemma 20.14: under the uniform product measure times Lebesgue measure, the adjoint of the TASEP semigroup on Z/nZ is its conjugate by the height flip R. This is the standard time reversal of stationary TASEP, which is TASEP with the opposite jump direction. A source is Liggett's monograph on interacting particle systems [Lig85], Chapter VIII. I have not checked the exact locator.
- p. 258, Lemma 20.16: Donsker's invariance principle in the weighted space (C_0, ‖·‖_{C_0}). The tightness at infinity comes from Doob's maximal inequality. This is a routine extension of Donsker's theorem rather than a named theorem.
- pp. 266–267, proof of Theorem 20.24, Step 3: the density-plus-Laplace-transform argument reproves that the Wiener exponentials exp(∫g dB), g ∈ L², are total in L² of the Brownian σ-field. A source is Revuz–Yor, Continuous Martingales and Brownian Motion, Chapter V, Lemma 3.1. I have not checked the locator, and the book is not in the bibliography.
- p. 267, proof of Theorem 20.24, Step 4: reproves the full support of Wiener measure, extended to the weighted norm ‖·‖_{C_0} on C_0^{(0)}. The compact-interval part is the standard fact that Brownian motion stays in any uniform tube with positive probability.

### Appendix A
- p. 274–275, Lemma A.1(i)–(iv) proves standard properties of the Orlicz norms ψ_1 and ψ_2: the norm property, the passage from tail bounds to norms and back, moment bounds and the maximal inequality. Sources: A. W. van der Vaart and J. A. Wellner, Weak Convergence and Empirical Processes, Springer 1996, Section 2.2. Lemma 2.2.1 there is the converse in (ii) with the same constant (1+A)^{1/j}d, and Lemma 2.2.2 is the maximal inequality (iv) up to the constant (unchecked). Also R. Vershynin, High-Dimensional Probability, CUP 2018, Proposition 2.5.2 and Section 2.7, for (i)–(iii) up to constants (unchecked). Part (v) is an elementary union bound, not a named theorem.
- p. 275, Lemma A.2(ii) is the reduced form of the multivariate Mecke equation [LP18, Theorem 4.4], which the proof cites for (i). Parts (iii) and (iv) are derived consequences, not named theorems.
- p. 276–277, Lemma A.4 reproves the Efron–Stein inequality: [BLM13, Theorem 3.1], cited in the proof, together with B. Efron and C. Stein, Ann. Statist. 9 (1981) [ES81]. The form with independent copies ξ_i′ is J. M. Steele, Ann. Statist. 14 (1986) 753–758 (unchecked). The paper says "we include the short argument".
- p. 277, Lemma A.5(i) reproves Fekete's lemma [Fek23]. Lemma A.5(ii) reproves its continuous-parameter version, for example E. Hille and R. S. Phillips, Functional Analysis and Semi-Groups, AMS 1957, Section 7.6 (unchecked). No measurability is needed here, since a ≥ 0.
- p. 278, Lemma A.6(i), second claim: E f(X) ≤ liminf E f(X_n) for continuous f ≥ 0. This is standard, for example [Bil99, Theorem 3.4] combined with the mapping theorem [Bil99, Theorem 2.7] (unchecked).
- p. 278, Lemma A.6(iv) reproves the continuous mapping theorem, [Bil99, Theorem 2.7] (unchecked), via Skorokhod representation.
- p. 278, Lemma A.6(v) reproves the "converging together" theorem, [Bil99, Theorem 3.1] (unchecked).
- p. 278, Lemma A.6(vi) reproves convergence of expectations under uniform integrability, [Bil99, Theorem 3.5] (unchecked), via Vitali's theorem.
- p. 278–279, Lemma A.6(vii) and (viii) prove the tightness criterion and the Arzelà–Ascoli theorem in C(E) for σ-compact E. The paper cites [Bil99, Theorems 7.3 and 7.2] for E = [0,1]. For E = [0,∞), see W. Whitt, Ann. Math. Statist. 41 (1970) 939–944 (unchecked).
- p. 279, Lemma A.6(ix) proves three standard facts: tightness on countable products, by a Tychonoff argument; the subsequence criterion, [Bil99, Theorem 2.6] (unchecked); and the fact that tightness plus convergence of the laws of finitely many coordinates gives convergence in law, [Bil99, Theorem 7.1] for C[0,1] (unchecked).
- p. 279–280, Lemma A.7(ii), last statement, proves the gluing of two couplings along a common marginal. This is the gluing lemma, for example C. Villani, Optimal Transport: Old and New, Springer 2009, Chapter 1 (unchecked). Part (iii) states standard facts of general topology (Tychonoff's theorem, cluster points of nets), with a two-line proof.
- p. 280, Lemma A.8(i) reproves the Karlin–McGregor formula [KM59]. The paper says "we include its proof for completeness". Parts (ii)–(iv) are explicit bounds derived from (i), not standard named results.
- p. 282, Lemma A.9(i) reproves the Cameron–Martin theorem with its explicit density: R. H. Cameron and W. T. Martin, Ann. of Math. 45 (1944) 386–396. The proof cites [MP10, Theorem 1.38] for the equivalence of the laws. Part (ii) is a direct Gaussian computation plus Hölder's inequality.
- p. 282, Lemma A.9(iii) reproves that exponentials of Wiener integrals of step functions are total in L²(σ(B)), for example B. Øksendal, Stochastic Differential Equations, 6th ed., Springer 2003, Lemma 4.3.2 (unchecked), or D. Nualart, The Malliavin Calculus and Related Topics, 2nd ed., Springer 2006, Lemma 1.1.2 (unchecked).

## Renamings (94 entries)

### Section 1
- p. 1, "Kardar–Parisi–Zhang (KPZ) equation" -> "Kardar--Parisi--Zhang equation, or KPZ equation" (rule 6, no parenthesis).
- p. 3, "Gaussian unitary ensemble (GUE) and ... Gaussian orthogonal ensemble (GOE)" -> the parentheses are replaced by the clause "which we call the GUE and the GOE Tracy--Widom distributions" (rule 6).
- p. 9, "(TASEP; see [Lig85, Lig99])" -> "\cite{Lig85,Lig99}, or TASEP" (rule 6).
- p. 9, abbreviation "(ASEP)" dropped: it is never used again in the paper (rule 11).

### Section 2
- pp. 17-20, Definition 2.3 and the discussion of Step 1: theta_- -> 1/10 and theta_+ -> 11/20 everywhere (phi(z) = min(z^{1/10}, z^{11/20}); ratio bounds (t/s)^{1/10}, (t/s)^{11/20}; m^{1/10}; n^{11/20}; Ct^{1/10}; (t/u)^{1/10}; (t/u)^{11/20}; "since 1/10 < 1/5"; "since 11/20 > 1/2"). The clause "Let theta_- = 1/10, theta_+ = 11/20" in Definition 2.3 is dropped.
- No other renamings. Every named object of the PDF (score, kinetic energy, loss, strip, chord, scale function, spatial cells, crossing event, deletion loss, last common point, translation estimate, point bound, near-uniqueness bound, tilted loss, dyadic intervals, unit kernel, reference kernel, admissible, input, output, height change, barriers, narrow wedge combination) is kept with the PDF's definition.

### Section 3
- p. 33, opening sentence "The goal of this section is to define ... and to state ..." -> "In this section we define ... and state ...".
- p. 35, "in the variational (Lax–Oleinik) interpretation of [BCK14]" -> "in the Lax–Oleinik variational interpretation of [BCK14]" (aside in parentheses removed).
- p. 37, proof of Proposition 3.4, Step 1: added the goal sentence "We construct the event Ω_0, express the increments of H through scores of semi-infinite geodesics, and prove the integrability of H(p), the existence of semi-infinite geodesics, their coincidence on (−∞, s_0] and their uniqueness at points of Π" (Rule 9). Steps 2 to 5 already open with goal sentences.
- p. 38, Step 2: "This is the calibration identity (compare the proof of [BCK14, Lemma 7.2])" -> "This is the calibration identity; a similar argument appears in the proof of [BCK14, Lemma 7.2]" (no "compare").
- p. 40, Definition 3.7(a): the display "Y_t = γ(−t), A_t = ..." now joins the two definitions with "and". The three-part display W, C_t, V_t is split: W(x) := H(0,x) − H(0,0) moves into the sentence, and C_t and V_t stay in a display joined by "and". Definition 3.7(c): the M_N and H_N displays are joined by "and", and "X_N = H_N(0,·)" becomes "we let X_N := H_N(0,·)". All of this follows the comma rule (Rule 7); the mathematics is unchanged.
- Throughout: defining equalities use := (Rule 8); parenthetical asides rewritten as clauses or sentences (Rule 6), e.g. p. 33 "(tail bounds, moment bounds, ...)", p. 36 "(Equation (2.1) of [BCK14] also contains ...)" and "(rightmost in the coordinates of [BCK14], ...)", p. 37 "(Since the half-open convention ...)", p. 39 "(the set of points of the sequence (x_k) of that lemma)", "(For the converse direction, ...)", "(see Step 4)", Remark 3.5 "(and, almost surely, for any given deterministic s < t)"; "(see Lemma A.6)" and "(see Proposition 3.4(b))" become bare references in parentheses.
- Figure 3 caption: "Points of the Poisson process Π (filled circles)" -> "The filled circles are points of the Poisson process Π." The rest of the content is kept.

### Section 4
- p. 45, Lemma 4.4, and p. 48, proof of Lemma 4.5(ii): C_L := e^2 √(2π) is replaced by its value (Rule 12). The statement now reads "... ≤ [e^2 √(2π) (t/j)^{3/2}]^j", the clause "where C_L = e^2√(2π)" is dropped, and j_0 := ⌈(2e^2√(2π))^{2/3} t⌉. Other sections use the symbol C_L for different constants (Lemma 6.7, the DOV22 global bound), so this replacement does not touch them.
- p. 43, opening sentence "The goal of this section is to prove Lemma 4.5" -> "In this section we prove Lemma 4.5".
- C_A = 2A^2/t_0, C_S = 2S^3 and a_j are kept as names: they depend on parameters and are used several times.
- Defined names kept: list for the strip over [s,t), polygon, listed score, open energy (also used on pp. 84 and 95), energy, supermodular, invariant under separate translations of its arguments.
- Comma rule (Rule 7) rewrites with the mathematics unchanged: Definition 4.1(b) "[r_{i−1}, r_i], 1 ≤ i ≤ j+1" -> "... for 1 ≤ i ≤ j+1". Lemma 4.5(i) "if t ∈ [t_0,t_1], x,y ∈ [−A,A], and ℓ is ..." -> "if t ∈ [t_0,t_1] and x,y ∈ [−A,A], and if ℓ is ...". Lemma 4.5(viii) "x_1 ≤ x_2, y_1 ≤ y_2" -> "x_1 ≤ x_2 and y_1 ≤ y_2". Lemma 4.5(ix) "Let s < t, x_− ≤ x_+ and y_− ≤ y_+ be deterministic" -> "Let s < t be deterministic, let x_− ≤ x_+ and y_− ≤ y_+ be deterministic". The set D in the proof of (iii) uses "and" between its two conditions.
- Parenthetical asides rewritten (Rule 6): Lemma 4.3 "(a product of two bounded intervals)", its proof "(relative to a fixed corner of Q)" and "(time first, then space)"; Lemma 4.5(i) "(not necessarily deterministic)" -> "deterministic or not"; proof of (iv) "(including the endpoints (0,0) and (t,0))"; proof of (vii) "(or s, respectively t, if there is no such neighbour)" and "(applied to the configuration μ)"; proof of (ix) "(at whose ends γ = γ_−, since ...)"; "(see also Lemma A.1)" -> "from (3.1) and Lemma A.1".
- Defining equalities use := (Rule 8).

### Section 5
- p. 51, Definition 5.1: the clause "Let θ₋ = 1/10 and θ₊ = 11/20" is dropped, and φ(z) = min(z^{1/10}, z^{11/20}). The next sentence reads "Since 1/10 < 11/20, ...".
- pp. 51 to 62: θ₋ -> 1/10 and θ₊ -> 11/20 wherever the PDF writes them. This covers Proposition 5.2(b), Lemma 5.3(b) to (d) and its proof, the remark after the definition of E_t, the proof of Claim 5.9 (where (v/t)^{θ₋} becomes (v/t)^{1/10}), Claim 5.12 (where t^{-θ₋} becomes t^{-1/10}, t^{-2θ₋} becomes t^{-1/5}, and sup over u ≥ t^{θ₋} becomes sup over u ≥ t^{1/10}), and Claim 5.15 (where m^{θ₋} becomes m^{1/10}).
- p. 52, Lemma 5.3(e): the PDF prints (t/s)^{(1+θ₋)/2} ≤ B_t/B_s ≤ (t/s)^{(1+θ₊)/2} = (t/s)^{31/40}. This now reads (t/s)^{11/20} ≤ B_t/B_s ≤ (t/s)^{31/40}, with the arithmetic done.
- p. 52, proof of Lemma 5.3(a): t^{θ₊}u^{1/2-θ₊} ≤ t^{θ₊}max(1,t)^{1/2-θ₊} becomes t^{11/20}u^{-1/20} ≤ t^{11/20}max(1,t)^{-1/20}. The justification "θ₊ > 1/2" becomes "the exponent -1/20 is negative".
- p. 52, proof of Lemma 5.3(b): ϑ(x) = min(θ₋x, θ₊x) becomes min(x/10, 11x/20), with slopes 1/10 and 11/20.
- No coined names were renamed. These defined names are kept as printed: scale function, tent function, condition H(C_0), terminal increment, initial increment, boundary increments of level j, spatial cell of width R, chain of length n, record. No symbols were inlined.

### Section 6
- p. 65, (6.1) and throughout: theta_- -> 1/10 and theta_+ -> 11/20; the clause "theta_- = 1/10, theta_+ = 11/20" in the recall sentence is dropped.
- p. 65, 67, 68, 69, 76: exponents (1+theta_+)/2 -> 31/40 (the PDF itself states (1+theta_+)/2 = 31/40 on p. 68), (1-theta_+)/2 -> 9/40, (1+theta_-)/2 -> 11/20, (1-theta_-)/2 -> 9/20. On p. 68 "Since (1+theta_+)/2 = 31/40 < 1" becomes "Since 31/40 < 1".
- p. 73, Section 6.4: phi(z) = min(z^{theta_-}, z^{theta_+}) -> min(z^{1/10}, z^{11/20}); log phi(e^xi) = min(theta_- xi, theta_+ xi) -> min(xi/10, 11 xi/20).
- p. 74, Step 6 of the proof of Lemma 6.6: exponents 1/2 - theta_+ and theta_+ - 1/2 written as 1/2 - 11/20 and 11/20 - 1/2, so that "As 11/20 > 1/2" keeps its role.
- p. 71-73, proof of Lemma 6.5: constant C_2 = 60^{1/4} replaced by its value (rule 12): Lambda = 60^{1/4} sqrt(T h_T), 3/C_2^4 = 0.05 -> 3/60 = 0.05, and C_2 -> 60^{1/4} in the final computation.
- p. 68, Step 5 of the proof of Lemma 6.1: symbol E_i = E_i^{hat d}, used once, inlined into the definition of G'_n.
- Cr written as \mathrm{Cr} (upright, as printed).

### Section 7
- pp. 77, 79, 80, 81: θ₊ -> 11/20 and θ₋ -> 1/10 throughout, per the global decision. Derived exponents written as values: (1+θ₊) -> 31/20, 2θ₊ -> 11/10, (1+θ₋) -> 11/10, 2θ₋ -> 1/5, 1−θ₊ -> 9/20 (η_k = k^{9/20}; "α/2 = 11/31 < 9/20"; "9/20 − α/2 > 0"), θ₊−1 -> −9/20 (n^{−9/20} in the proof of Lemma 7.3; k^{−9/20} in the proof of Lemma 7.4). The sentence "Recall that θ₋ = 1/10 and θ₊ = 11/20 are the exponents in the ratio bounds of Proposition 5.2(b)" is dropped.
- pp. 77-83: α = 2θ₊/(1+θ₊) = 22/31 is written as its value (rule 12): z^α -> z^{22/31}, D^α -> D^{22/31}, k^{α/2} -> k^{11/31}, (j+1)^{pα} -> (j+1)^{22p/31}, "α/2 = 11/31 < 9/20" -> "11/31 < 9/20". The sentence defining α is dropped.
- pp. 77, 83: κ = 2θ₋/(1+θ₋) = 2/11 -> the value 2/11 (rule 12; κ is used only in (7.1) and in the proof of Lemma 7.8). This also avoids a clash with the unrelated κ of Corollary 8.11(c).
- p. 79, proof of Lemma 7.2: R_± inlined into the definition of R = R_+ + R_− (rule 11; R_± were used only there).
- p. 77: "The goal of this section is to show that" -> "In this section we show that".
- p. 81, Figure 7 caption: parentheses removed ("(upwards)" -> "running upwards"); "1 ≤ i ≤ k" joined with "for".

### Section 8
- p. 85, proof of Lemma 8.4: θ₊ -> 11/20 and the clause "where we recall that θ₊ = 11/20" dropped; (8.2) reads (t/s')^{(1+11/20)/2} = (t/s')^{31/40}.
- p. 86, proof of Lemma 8.4: 2^{θ₊} -> 2^{11/20}.
- p. 92, proof of Corollary 8.11(a): C'_D = 2^{7/4}C_D inlined into the definition of φ_D (rule 11; used once).
- p. 88-90, proof of Proposition 8.8: the step titles "Step 1: the problem without points in the strip over J", "Step 2: a measurable event containing E_av", "Step 3: a sum over finite subsets of ω", "Step 4: the Mecke formula and the Harris–FKG inequality" -> "Step k." followed by a goal sentence with the same content (rule 9).
- pp. 85-88, 91: goal sentences added after the italic run-in labels Reductions, A decomposition of the deviation, Bounds on K^w, K^1 and K^2, Telescoping, Enclosure (Lemma 8.4), The mean, Exponential moments (Lemma 8.6), Ordering, Mean separation, The bound (Proposition 8.9) (rule 9).
- p. 83: "The goal of this section is to prove Proposition 8.8, which states the following" -> "In this section we prove Proposition 8.8 ... Proposition 8.8 states that ...".
- Parentheses rewritten (rule 6): p. 83 "(their last common point, Definition 8.10)"; p. 86 "(of durations v_j or 2v_j, all at least one)"; p. 87 "(both ends of J are mesh times)"; p. 88 "(jointly as random fields)"; p. 90 "(Lemma A.2(iii), with K = J × R and ζ = η)" and "(equivalently, Lemma A.3(ii) with K = J × R)"; Figure 8 caption "(black dots)", "(open circles)", "(black dots on γ)"; display conditions "(t ≥ s' ≥ 1)" in (8.2) and "(0 ≤ j < m)" in (8.4) -> "for ...".

### Section 9
- p. 96, proof of Lemma 9.8(a): the constant C_0 = e^2 sqrt(2 pi) is used only in this paragraph. It is replaced by its value e^2\sqrt{2\pi} in its three uses (rule 12).

### Section 10
- pp. 117, 121-122: the constant C-bar_kappa = 512/kappa + 2 (defined in Lemma 10.10, used in Lemma 10.10(c), its proof and the proof of Proposition 10.12) is replaced by its value 512/kappa + 2 everywhere (rule 12). The clause "and let C-bar_kappa = 512/kappa + 2" in the statement of Lemma 10.10 is removed. A search of the whole PDF finds C-bar_kappa only in Section 10. In (10.20) the term 3 C-bar_kappa reads 3(512/kappa + 2), and in the choice of C_sharp "in place of C and of 3 C-bar_kappa" reads "of 3(512/kappa + 2)".
- No coined names were renamed. Kept: endpoint pair, enumeration, polygonal path, grid and grid intervals of mesh s', dyadic interval, ancestor, parent, last common point, separation event, independent resampling, u-separated, maximal, solution (local to the proof of Lemma 10.3), "Translation of the configuration" (run-in heading).
- No symbol was inlined; every symbol introduced in the section is used more than once or its single use cannot be inlined without making a formula unreadable (N_Theta, c_{j,theta}).

### Section 11
- p. 125 onward: the exponent nu = 10^6 is defined and used only in this section, so by rule 12 I replaced it by its value. The display "nu := 10^6" and the sentence fixing it are removed. Derived exponents are written as numbers: L_u^nu -> L_u^{10^6}; nu/2 -> 500000; nu/20 -> 50000 (the PDF already wrote L_U^{-nu/20} q_U = L_U^{-50000} q_U, which now reads q_u <= L_U^{-50000} q_U); 31nu/40 -> 775000; 1+31nu/40 -> 775001; 2+31nu/40 -> 775002; 2^nu -> 2^{10^6}.
  - p. 129, Lemma 11.10: "If A_0 is large enough, depending only on nu" -> "If A_0 is larger than an absolute constant". In its proof, "j >= j_0(nu)" -> "j >= j_0 for an absolute constant j_0".
  - p. 137, proof of Proposition 11.20: "depends only on these constants, on nu, C_* and kappa" -> "only on these constants, on C_* and on kappa".
- p. 126, 129, 130, 135-136: C_nu = (4*2^nu)^{31/40} is defined in Lemma 11.10(c) and used only here, so I replaced it by its value (4*2^{10^6})^{31/40} in Lemma 11.10(c), (11.9) and Step 1 of Lemma 11.22. It is removed from item (2) of the list of constants on p. 126, together with the phrase "With the constant C_nu of Lemma 11.10(c)" before (11.9).
- p. 129-130, 136: theta_0 = (101/100) 2^{-9/40} is defined in (11.8) and used only here, so I replaced it by its value in (11.8), in "Note that theta_0 < 0.87", and in Step 4 of the proof of Lemma 11.22. It is removed from (11.8) as a separate definition and from item (3) of the list of constants. Display (11.8) keeps its number.
- p. 126, 130, 139: C_0 = 3 + ceil(31nu/40) is now written as C_0 = 3 + 31*10^6/40 = 775003. The ceiling is dropped because 31*10^6/40 is an integer. I kept the name C_0 because Proposition 11.4 is used in Sections 12, 14 and 16. "we recall that C_0 = 3 + ceil(31nu/40)" -> "C_0 = 775003", and likewise at the end of the proof of Proposition 11.4(ii).
- p. 126, Figure 13: the row labels "B_{4v}, K_{B_{4v}}" become "B_{4v} and K_{B_{4v}}", for the comma rule.
- p. 124, Definition 11.1: "G_Q := sigma(Pi_{R\K_Q}, Phi_Q) (completed)" becomes "let G_Q be the completed sigma-field G_Q := sigma(...)", for the parenthesis rule.
- No coined names were renamed. The run-in headings, including "Avoidance events", are kept.

### Section 12
- pp. 143, 145, 146: C̄_L -> its value 3^{3/2}e^2√(2π) (Rule 12). It is defined in Lemma 12.6 and used only in Step 2 of Section 12.2. The second bound of Lemma 12.6 and the definition of C′ now show the value.
- pp. 144 to 146: C_κ = 512/κ -> 512/κ (Rule 12, used only in Section 12.2). I dropped the clause "and let C_κ = 512/κ". The resulting expressions are "Then 512/κ ≥ 9", λ_B ≤ 512v/κ, T < 512v/κ ≤ 1024R^{1/4}/κ, (512v/κ)^{1/2}, C′ = max{3, (512/κ)(2·3^{3/2}e^2√(2π))^{2/3}}, (1024vR^{C_1}/κ)^2 and (2048R^{1/4+C_1}/κ)^2. This also removes a clash with the event 𝒞_κ.
- p. 152: θ₊ -> 11/20, and the clause naming it is dropped. α = 2θ₊/(1+θ₊) = 22/31 is written as its value, as in Section 7 (rule 12): d^α -> d^{22/31}, d_1^{1-α} -> d_1^{9/31}, d_1^{2α} -> d_1^{44/31}; the sentence defining α is dropped. The derivation of (12.19) reads q_T/q_s ≤ (T/s)^{11/20} = d^{-11/10}(q_s/q_T)^{11/20}, that is (q_T/q_s)^{31/20} ≤ d^{-11/10}, and taking the power 20/31 gives q_T/q_s ≤ d^{-22/31}.
- p. 155: C′_2 inlined (Rule 11). The display now ends with "≤ C_p q_s, where C_p is the constant of (7.4) with p = 2". I avoided C_2 because Section 12.2 uses C_2 for another constant.
- p. 148: "let p₋ = (t₋, x₋) be the last point ..." -> "let p₋ be the last point ..., let t₋ be its time". The symbol x₋ is never used.
- p. 147: "We note that the interval B is a deterministic summation index throughout: it is never recomputed from the configuration ω, ..." now reads "Throughout, the interval B is a deterministic summation index and does not depend on the configuration ω, ...". p. 151: the remark "We note that no optimality of the configuration with the last common point moved to another position is used here." is deleted (rule 2; it describes the proof rather than stating a fact used in it).

### Section 13
- p. 167, proof of Lemma 13.3: symbol K_H inlined; it is defined and used once in the same paragraph.
- pp. 171-172, part (f3): C = 2^{10}, the constant C_1 of Corollary 10.5, written as its value. The bound "C * 2 eta N^{1/3} * N(t-s)/(N^{2/3}b/2)^2 = 8C eta(t-s)/b^2" becomes "2^{10} * 2 eta N^{1/3} * N(t-s)/(N^{2/3}b/2)^2 = 2^{13} eta(t-s)/b^2", and 8C becomes 2^{13} in the next display. The clause naming the constant reads "where 2^{10} is the constant C_1 of Corollary 10.5".

### Section 14
- pp. 182 and 187: the constant C_t, defined as "the constant C_1 of Corollary 10.5(a)", has a known value. Corollary 10.5 on p. 112 states C_1 = 2^{10}, the constant C_k of (10.4) for k = 1. Following rule 12, C_t is replaced by 2^{10} everywhere: in the choice of beta, in "whose constant is 2^{10}", in the bound 5 * 2^{10} beta/(eta c_1^2), in C_{h,n}, and in the bound 2^{10} m T^{1/3} T/(4R^2). The sentence that defines C_t is dropped.
- No other renamings. No symbols inlined. Two wording changes required by the banned-word rule of the agent brief: on p. 180 the clause that relates (14.6) to (11.7) now reads "relative to (11.7)", and on p. 189 the sentence relating S(P') to S(P) now reads "Setting S(P') against S(P)".

### Section 15
- p. 198 to 209, "tol" (defined p. 198 as tol = δ/200) -> its value δ/200 (rule 12). tol/3 -> δ/600; "6 tol" -> 6δ/200; "3 tol" -> 3δ/200; "4 tol" -> 4δ/200. The definition "Let tol = δ/200" is removed. In the constants list, item (8) becomes "ρ_0 ∈ (0,1] and N_0: the continuity estimate in Section 15.4". The list in the proof of Lemma 15.2 becomes "R_*, ρ_0 and N_0".
- p. 206, δ_0 (defined at the start of the proof of Lemma 15.12 as δ_0 = δ/1000) -> its value δ/1000 (rule 12); "9δ_0" -> 9δ/1000.
- p. 204, the run-in heading "Smallness of ζ compared with 𝔮" -> "Smallness of ζ relative to 𝔮", because the word "compared" is banned.

### Section 16
- p. 210, "the random variable to which C is compared" -> "the random variable that C is measured against". This avoids the banned word "compare".
- p. 209, "we compare different durations" -> "we relate different durations".
- p. 222, "the two durations are compared only through" -> "the two durations are related only through".
- p. 212, proof of Lemma 16.3(b): the fraktur symbol for the finite set of lists of Lemma 4.5(i) is used only once. It is inlined as "this finite set".
- p. 218, proof of Lemma 16.11: E_f and G_f, the sets E and G of Lemma 15.2, are each used only once. They are inlined as "the set G given by Lemma 15.2" and "the set E given by Lemma 15.2".
- p. 221, proof of Lemma 16.14: eps'_T is used only once. It is inlined as "It remains to bound P(Omega_T^c) by a quantity that depends only on m and D and tends to 0 as T -> infinity".
- Kept on purpose: v_-^+ and v_+^+ on p. 210 are each used once, but they follow the pattern of v_i^+ and v_j^+ defined just above. The events N^k_{r,r'} and N^k_{r,empty} on p. 212 are each used once, but inlining them would make the display for v_k^+(r) unreadable.
- No coined names were renamed. Kept: last common point, outgoing velocity, deletion loss, terminals, tuple, exterior conditions, rational exterior conditions, continuity event, symmetric terminals, Concl_t.

### Section 19
- p. 250, Claim 3: the set 𝒯₀ = {(†,0)} is used once, in the display that defines it. It is inlined as {(†,0)} in that display.
- Verb "compare" removed (no change of mathematical names): p. 241, "Lemma 19.7 uses it to compare the laws" -> "to relate the laws"; "Section 19.3 compares the outputs" -> "treats the outputs". p. 244, Steps 2 and 3, "We compare J_r and J" / "J_r and J_s" -> "We bound the difference between ...". p. 246, "Until we compare the two kernels, we drop i" -> "We drop i from the notation until we treat both kernels together". "Comparing the two kernels, we find" -> "Taking the difference for the two kernels, we find". The section title and the subsection titles "Comparison of the outputs on an interval" and "Comparison between two barriers" are kept as printed.

### Section 20
- p. 251, opening paragraph: "(TASEP)" became "abbreviated TASEP". Rule 6 forbids explanatory parentheses.
- p. 257, Scaling paragraph: the measure μ^ε = ∫Law(S^ε + c) dc was used once, in the same paragraph, so I inlined it: (Σ_ε)_#μ_Z = ε^{-1/2}∫Law(S^ε+c) dc.
- pp. 256–258: the run-in headings "TASEP height functions.", "TASEP on Z/nZ.", "Scaling." and "Passage to the limit." are upright in the PDF. I set them in italic (\emph) like the other run-in headings of the section ("Finite-dimensional distributions.", "Tightness.").
- p. 260, proof of Lemma 20.18: "For the reader's convenience, we record why hypothesis (H1) ... also follows" became "Hypothesis (H1) ... also follows directly from Assumption 20.9, as we now show." This follows Rule 1.
- I kept all defined names: barrier input, lower barrier, upper barrier, Brownian reference measure, pairing, narrow wedge combination, sites, values, oscillation, "holds uniformly", unit kernel, reference kernel.

### Section 21
- p. 270, Step 4: "Γ′ is calibrated for (t_k, y_k)" (coined, used three times in one paragraph) -> direct description "continuous function Γ′:[0,∞)→R with Γ′(0)=y_k such that (21.2) holds with Γ′ in place of Γ^k"; the last use becomes "Γ^k is the unique such function".
- p. 268, 269, 270, 271: defining equalities now use \coloneqq (b, a, 𝒟, ℒ_σ, 𝔥_t f, Γ_N^k, X, K_{s,t}f, X_{s_0}, Γ^k(r), γ_N, Φ, Φ_N, Φ̃_N, Ψ^R). "We write X = H(0,·)" -> "Let X ≔ H(0,·)".
- No symbol inlined; no θ₋/θ₊ in this section.

### Appendix A
- p. 280–281, Lemma A.8(ii) and the proofs of (ii)–(iv): the constant C_KM = 12e^{-1/2}/π is defined and used only in Appendix A. Following rule 12 it is written as its value: "We have 12e^{-1/2}/π < 3 and P(...) ≤ (12e^{-1/2}/π) σ^{-3}(...)". Also "2C_KM < 6" -> "24e^{-1/2}/π < 6", "2C_KM ε³/σ³" -> "24e^{-1/2}ε³/(πσ³)", "C_KM σ^{-3}(a_1+δ)..." -> "12e^{-1/2}π^{-1}σ^{-3}(a_1+δ)...", and "2C_KM ε′³/σ³" -> "24e^{-1/2}ε′³/(πσ³)".
- p. 273: "decreasing (on K) if −f is increasing (on K)" -> "decreasing, respectively decreasing on K, if −f is increasing, respectively increasing on K". This rewrites a parenthesis and changes no name.
- p. 278, Lemma A.6(ix): the aside "(for instance, S = C(E) and the evaluations at the points of E)" is now a closing sentence of the item: "The assumption on the Borel σ-field holds, for instance, for S = C(E) and the evaluations at the points of E."
- p. 279: "(respectively ...)" asides in the proof of Lemma A.7(ii) are now two parallel clauses.
- p. 275: "(for k = 1, the Mecke equation [LP18, Theorem 4.1])" is now a clause after a semicolon.
- Defining equalities use \coloneqq throughout.

## Unsure formulas (15 entries)

### Section 1
- p. 2, Hopf–Cole substitution: the glyph is the straight phi; transcribed as `\phi`.

### Section 3
- p. 36, Figure 3: the positions of the points, the polygons and the labels were measured on a 300 dpi render of the original and rebuilt in TikZ with unit 0.85 cm; the render was checked against the original page. No formula of the section was unclear.

### Section 6
- p. 68, Step 4 of the proof of Lemma 6.1: the integer labels are printed as a dotless j (pdftotext reads U+0237); transcribed as \jmath_i.
- p. 69 onward: the crossing-event parameter is a fraktur capital H (pdftotext reads "H"); transcribed as \mathfrak{H}, with \mathfrak{H}_* in (6.5).
- p. 73: the scale function is printed with the straight phi glyph; transcribed as \phi. The test functions in Step 2 of the proof of Lemma 6.1 (p. 67) are printed with the curly glyph; transcribed as \varphi_i.

### Section 7
- pp. 80-82: the letter in Lemma 6.6 (A, 𝔥), Lemma 7.6 (p_𝔥, s_𝔥) and Step 5 of Lemma 7.7 (𝔥 = C_1+1) is a fraktur capital H in the page image (pdftotext gives a plain H). Typeset as \mathfrak H.

### Section 9
- p. 105 to 106, proof of Proposition 9.5: the symbol before (y) in the limsup display is a calligraphic B with a bar, \bar{\mathcal{B}}. At low resolution it looks like a tilde, so I checked it at 400 dpi.
- p. 106: in "P_T(y) - gT = K_T(0,y)" the K is an italic K_T, not the sans-serif \mathsf{K} of Definition 9.7. Checked at 400 dpi.
- Figure 10(b), p. 100: the gains are drawn as maxima of explicit parabolas, fitted to the peaks, zeros and kinks of the original drawing. The figure is schematic, so the exact curve shapes carry no mathematical content.

### Section 16
- pp. 215 to 218: the tuple symbol and its superscript in f^t and g^t_k are fraktur t (\mathfrak{t}), checked at 400 dpi. This matches sec14.tex. The modified tuples on p. 216 are fraktur s.
- p. 222: the bound c_Q(T) <= 2(13 C_5)^{2/3}, checked at 400 dpi.
- Figure 23, p. 213: coordinates of the dots, paths, strips and ticks were measured from a 300 dpi render and rebuilt in TikZ in centimetres. The render of the rebuilt figure was checked against the original.
- No formula needed proof-check.pdf.

### Appendix A
- p. 276, proof of Lemma A.3(ii): "For η ∈ N" is read as the configuration space 𝖭 (sans-serif), not ℕ, because f_η(μ) = f(μ+η) and P_ν-almost every η. The glyph matches the sans-serif 𝖭 of "f, g : 𝖭 → R".
- Otherwise none. All formulas were legible at 220 dpi.

## Forward references in proofs (46 entries)

### Section 1
- p. 7, proof of Corollary 1.7 uses Theorem 12.3, Definition 3.7, Theorem 3.8, Theorem 17.1(c) and Proposition 3.4(d). The corollary restates later results, so this is inherent.

### Section 3
- p. 37, proof of Proposition 3.4, Step 1: the definition of Ω_0 uses Lemma 4.5(i).
- p. 39, proof of Proposition 3.4, Step 5: uses Lemma 4.5(vi) and Lemma 4.5(i).
- p. 39, Remark 3.5, justification: uses Lemma 4.5(i) and Lemma 4.5(vi).
- The opening paragraph of the PDF states that the proofs in Section 3.3 use Lemma 4.5, which does not depend on Section 3.3; this is kept. Prose outside proofs also points forward to Lemma 4.5(i), (iii), (v), (vi), Lemmas A.1 and A.6, Definition 13.2, Lemma 13.3, Theorem 13.5, Theorem 17.1 and Sections 6, 7, 12, 13, 17 and 21, as printed.

### Section 4
- p. 43, Section 4.1: the Mecke equation is recalled from Lemma A.2(i). Proofs of Lemma 4.4 and of Lemma 4.5(i), (vii) use it.
- p. 48, proof of Lemma 4.5(iii): uses Lemma A.5(ii) (Fekete's lemma).
- p. 48, proof of Lemma 4.5(iv): uses Lemma A.4 (Efron–Stein inequality), and uses part (vii) of the same lemma, which is proved later. The PDF states that the proof of (vii) does not use (iv).
- p. 50, proof of Lemma 4.5(vii): uses Lemma A.2(ii) and Lemma A.2(iv).

### Section 6
- p. 67, Step 2 of the proof of Lemma 6.1 uses Lemma 6.7, applied to the strips over [0, iu) and [iu, nu); the PDF notes that the proof of Lemma 6.7 does not use Lemma 6.1.

### Section 7
- p. 79 (proof of Lemma 7.2, Lemma 7.3) and p. 80 (proof of Lemma 7.4): Lemma A.1(ii),(iii) of the appendix at the end of the paper.

### Section 8
- p. 89, proof of Proposition 8.8, Step 2: uses the measurable enumeration (p_n) of the points of Π from Section 10.1 and display (10.1). (The index n of p_n clashes with the number n of mesh intervals; kept as printed.)
- p. 84, text before Lemma 8.2 (not a proof): "In the configurations considered below, these geodesics exist by Lemma 8.2."
- pp. 84, 90: proofs of Lemma 8.2 and Proposition 8.8 cite Lemmas A.2 and A.3 of the appendix at the end of the paper.

### Section 9
- p. 97, text after Definition 9.9 (not inside a proof): "By Lemma 9.10(b) below".
- p. 100, proof of Lemma 9.12(a): uses "the argument at the end of the proof of (b) below". This is the same proof.
- p. 100, proof of Lemma 9.12(b): uses the measurable enumeration of Section 10.1 and display (10.1).
- p. 103, proof of Lemma 9.14(b): uses the enumeration of Section 10.1 and the paragraph on configurations, uniqueness and measurability in Section 12.1.
- p. 105, proof of Proposition 9.5, "Measurability in y": uses Section 10.1, display (10.1) and Section 12.1.

### Section 10
- p. 121, proof of Proposition 10.12: "We next prove the inequalities (10.19) and (10.20) below." Both displays are proved later in the same proof. Kept as printed.
- p. 120, proof of Lemma 10.14 refers to Figure 12, which is printed on the following page.

### Section 11
- p. 129, proof of Lemma 11.12 ends with "The required joint measurability is shown in Remark 11.15(c)".
- p. 134, the paragraph after Proposition 11.20 sketches its proof using Lemmas 11.21 and 11.22, which come after it. It is not in a proof environment. The formal "Proof of Proposition 11.20" follows Lemma 11.22, as printed.
- p. 126, the outline of the proof of Proposition 11.4(ii) refers to Definitions 11.13, 11.14, 11.18 and 11.19 and to Lemmas 11.16 and 11.25. This is an outline, not a proof.
- p. 134, the text after Definition 11.19 says item (3c) is used in the proof of Lemma 11.25. This is not in a proof.
- p. 135, the caption of Figure 14 refers to Step 1 of the proof of Lemma 11.22, which follows the figure.

### Section 12
- p. 141, Section 12.1, paragraph on configurations, uniqueness and measurability: it states that the points p₋, q₁, q₂ and the event 𝒱 "used in Section 12.3" are Borel functions of finitely many points. These objects are defined only in Section 12.3.
- p. 144, item (S1) cites item (S3) of the same list ("Changing x_B on a null event does not affect (S3)").
- p. 149, caption of Figure 16 cites display (12.16), which appears on p. 150. This is a caption, not a proof.

### Section 14
- No forward references to numbered items. There are internal references inside the proof of Theorem 14.3 that are kept as printed: Step 0 uses v >= t-bar "by the choice of v_0 in Step 1", and the definition of T_3(B) in Step 1 uses "the null event N defined below", which is defined later in Step 1. Outside proofs, the remark after Definition 14.2 cites Lemma 14.10 "below".

### Section 15
- p. 199, proof of Lemma 15.7, after (a): "The constant C_1 in the proof of Lemma 15.12 depends on ψ." This refers to Lemma 15.12. In the original it is the parenthetical "(the constant C_1 in the proof of Lemma 15.12 will)".
- p. 199, proof of Lemma 15.7(c) uses part (f) of the same lemma, which is proved at the end of that proof.
- p. 194, proof of Lemma 15.4(iii) uses Lemma A.7(ii) (Appendix A).
- p. 198, the continuity-estimate argument in Section 15.4 uses Lemma A.6(vii) (Appendix A). This argument is not a proof environment.
- These forward references appear outside proofs, as printed:
  - the constants list (p. 195) cites Lemmas 15.7, 15.9, 15.11 and 15.12 and displays (15.10) and (15.12);
  - "Times and sites" and "A continuity estimate" (p. 197-198) cite Lemma 15.7 and Section 15.6;
  - Section 15.5 (p. 200) cites Lemma 15.12;
  - "Smallness of ζ relative to 𝔮" (p. 204) uses the constants C_5 and C_6 from the first part of the proof of Lemma 15.11, before that lemma is stated;
  - the caption of Figure 21 cites Lemmas 15.12 and 15.13.

### Section 16
- p. 212, proof of Lemma 16.3(b): it uses the measurability of the event that both geodesics are unique, "see the proof of Lemma 16.11".
- Not in proofs, kept as printed: p. 210, Section 16.1 cites "Lemma 16.3(b) below" and "Definition 16.17 below". p. 213, the caption of Figure 23 cites Definition 16.12 and Lemma 16.13. p. 209, the overview cites (16.3) and (16.14).

### Section 18
- p. 231, the paragraph after Definition 18.1 (not inside a proof) uses the bound (18.2) and Lemma 18.2(b), which come later. Kept as printed.

### Section 19
- p. 243, proof of Lemma 19.4 uses Lemma A.7(ii) from the appendix.
- p. 243, the paragraph after Definition 19.5 cites Lemma 19.6(b) "below". This paragraph is not inside a proof.
- p. 243, proof of Lemma 19.6, first paragraph: "or for several sites in Step 5" points ahead to a later step of the same proof.

### Section 21
- p. 271, proof of Theorem 3.8, Step 4, uses Lemma A.6(ix).
- p. 271, proof of Theorem 3.8, Step 5, uses Lemma A.6(iv),(v).
- p. 271–272, proof of Theorem 3.8, Step 6, uses Lemma A.6(iv),(v) and Lemma A.6(vi).
- p. 273, proof of Corollary 21.2, uses Lemma A.6(i) and Lemma A.6(iv).
These all point to the appendix.

### Appendix A
- p. 278, proof of Lemma A.6(vii), necessity, uses Lemma A.6(viii), a later part of the same lemma.

## Other changes (4 entries)

- p. 11, Section 1.4: the paragraph "From this overview, we see that our contributions are threefold:" and its three bullets are deleted (rule 1). Each fact stated in the bullets also appears elsewhere in Section 1.
- p. 32, Section 2.11: the priority claim "To our knowledge, convergence to the KPZ fixed point or to the directed landscape had not been proved before for a fixed model without known exact formulas." is deleted (rule 1).
- p. 32, Section 2.11: the priority claim "To our knowledge, the exponents 1/3 and 2/3 had not been proved before for a model whose stationary measure is not known explicitly." is deleted (rule 1).
- p. 33, Section 2.11: the priority claim "Finally, to our knowledge, the asymptotic independence of Step 5 has no counterpart in previous work: it shows that ..." now reads "The asymptotic independence of Step 5 shows that ..." (rule 1).
