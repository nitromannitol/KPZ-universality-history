# Referee report N2: Track 2, the single-logarithm differentiability modulus, result R9

Referee: an independent agent in a fresh context, with no access to the author's reasoning. Date: 2026-12-07. Nothing in this report marks a result refereed.

## What was checked

The version checked is commit `780aace`. I read `work/track-2-shape-moduli/differentiability-modulus.md` at that commit in full, lines 1 to 181, with `git show 780aace:<path>`; line numbers below refer to that file. I also read at the same commit `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md` and `notes/2026-11-18-scoping-lpp-vs-fpp.md`, and the rows of `R9` in `RESULTS.md`. The document cites no result of Track 1B and no other file of `work/track-2-shape-moduli/`, so I opened neither.

Sources opened, with versions:

- **OpenAI Part I.** OpenAI, *Strict convexity and differentiability of the planar exponential first-passage limit shape*, preprint of September 24, 2026, Part I. Local copy `~/Dropbox/Curr_Projects/FPP/references/openai-result-212/OpenAI2026StrictConvexity.pdf` with its LaTeX source. I read Sections 2 to 7 in full. Its numbering is: Lemma 3.3 high-density oriented paths, Lemma 3.4 rare fast localized crossings, Lemmas 4.1 to 4.3, Lemma 5.1 simultaneous grid connections, Lemma 5.2 arbitrary endpoints, Lemma 6.1 BK for strict path witnesses, Lemmas 6.2 and 6.3, Propositions 6.4 and 6.5, Lemma 7.1.
- **[JRS-diff]** C. Janjigian, F. Rassoul-Agha, T. Seppäläinen, *Differentiability of the shape function in the planar corner growth model*, arXiv:2611.33433v1, 24 November 2026, from `work/numerics-busemann-brownian/neon-open-questions/sources/shape.pdf`. Read: the abstract, Sections 1 and 2, the overview of Section 6, and Section 8.
- **[JRS-tilt]** the same authors, *Strong existence and uniqueness of the tilt-indexed Busemann process in the planar corner growth model*, arXiv:2507.08757v2, 11 February 2026, `sources/jrs_tilt_busemann.pdf`. Read: assumption (2.2), Remark 3.6 and Theorem 3.10. This is the only 2026 paper by these authors with a Remark 3.6(a) and a Theorem 3.10 matching the citations at lines 37 and 163.
- **[GRS-geod]** N. Georgiou, F. Rassoul-Agha, T. Seppäläinen, *Geodesics and the competition interface for the corner growth model*, Probab. Theory Related Fields 2017, arXiv:1510.00860v3, `sources/geodesics.pdf`. Read: Section 2.2, the standing assumptions and Lemma 4.4. I also opened their *Stationary cocycles and Busemann functions for the corner growth model*, arXiv:1510.00859v2, `sources/cocycles.pdf`, for the standing assumptions.
- **[Martin 2002]** J. B. Martin, *Linear growth for greedy lattice animals*, Stochastic Process. Appl. 98 (2002) 43–66, published version, local copy `~/Dropbox/Curr_Projects/FPP/references/Martin2002.pdf`. Read: the list of numbered results, Theorem 1.1, Theorem 2.3, Lemma 4.1 and Lemma 5.1.
- **[Martin 2004]** J. B. Martin, *Limiting shape for directed percolation models*, Ann. Probab. 32 (2004) 2908–2937, arXiv:math/0301055v4, `sources/martin_shape.pdf`. Read: the list of numbered results and Theorem 5.1.
- **[Talagrand 1995]** M. Talagrand, *Concentration of measure and isoperimetric inequalities in product spaces*, Publ. Math. IHÉS 81 (1995) 73–205, Numdam scan downloaded to `~/.cache/lpp-referee-sources/talagrand1995/t.pdf`. Read: Theorem 4.1.1, Section 8.1 with Theorem 8.1.1, and Theorem 8.2.3.
- **[Adamczak 2005]** R. Adamczak, *Logarithmic Sobolev inequalities and concentration of measure for convex functions and polynomial chaoses*, arXiv:math/0505175v2, downloaded to `~/.cache/lpp-referee-sources/adamczak2005/`. Read: Theorem 3.
- **[Seppäläinen notes]** T. Seppäläinen, *Variational formulas, Busemann functions, and fluctuation exponents for the corner growth model with exponential weights*, lecture notes, arXiv:1709.05771v3, `sources/seppalainen_cgm.pdf`. Read: Lemma 4.6 and the start of its proof.
- The rows of results 26, 33 and 45 in `~/Dropbox/Curr_Projects/FPP/README.md`.
- K. S. Alexander, *Approximation of subadditive functions and convergence rates in limiting-shape results*, Ann. Probab. 25 (1997) 30–55: I could not obtain it, because Project Euclid refused the automated download and I found no preprint. Every statement below that depends on its Theorem 1.8 is marked unchecked.

The only computations I ran were exact evaluations of the document's explicit numerical constants, with `mpmath` at 60 digits under `nice -n 10`. They are arithmetic, not numerics.

## Verdicts

### Claim 1. Section 1: the concentration and finite-scale mean bounds

**(DM6), Gaussian case, line 45: accepted.** The half-open passage time is a maximum of linear forms whose coefficient vectors are indicators of $m=|z|_1$ vertices, so it is $\sqrt m$-Lipschitz in Euclidean norm, and the Gaussian concentration inequality gives exactly $2\exp(-t^2/2)$. This is a standard fact and should be cited, not proved: it is the Gaussian concentration inequality for Lipschitz functions of Tsirelson, Ibragimov and Sudakov (1976). I did not open a source for it, so the author should supply the locator.

**(DM7), perturbed exponential case, lines 48 to 53: accepted after repair 6.** Three steps fail as written.

- The locator [Talagrand 1995, Theorem 8.2.3] is wrong. That theorem concerns infima $\inf_a\sum a_iX_i$ of nonnegative variables under penalty conditions. The statement needed is [Talagrand 1995, Theorem 8.1.1]: for $Z=\sup_{a}\sum_i a_iX_i$ with independent $X_i\in[r_i,r_i+1]$ and $\sigma=\sup_a\|a\|_2$, it gives $\mathbb P(|Z-M|\ge u)\le4\exp(-u^2/(4\sigma^2))$. The offsets $r_i$ absorb the conditioned terms $\varepsilon V_v$. Without offsets, the same bound is [Martin 2002, Lemma 5.1].
- The claim that $V\mapsto\mathbb E[\widetilde L^{\mathrm{ex}}(0,z)\mid V]$ "has sub-Gaussian increments of variance proxy $C_V\varepsilon^2m$" is given with no proof and no citation. This function is convex and $\varepsilon\sqrt m$-Lipschitz in $V$, but the $V_v$ are only sub-Gaussian. I know of no dimension-free sub-Gaussian concentration for convex Lipschitz functions under that hypothesis alone. [Adamczak 2005, Theorem 3] needs the narrower class $M(m,\sigma^2)$ and gives only the upper tail.
- Line 53 is not a proof. "Standard sub-exponential upper-tail union bounds over blocks or [Martin 2002, Lemma 5.1]" does not establish the upper tail, because [Martin 2002, Lemma 5.1] assumes $0\le Y_i\le y$, which $L^{\mathrm{ex}}$ does not satisfy.

The truncation estimate at line 48 is correct in substance, but its locator is wrong. [Martin 2002, Lemma 4.1] is an almost-sure limsup statement. The finite-$m$ expectation bound used there is [Martin 2002, Theorem 2.3]: $\sup_n\mathbb E N(n)/n\le c\int_0^\infty(1-F(x))^{1/d}dx$. With the repair, (DM7) holds with $C\exp(-ct)$ in place of $C\exp(-ct^2)$, and every later use survives. Repair 6 gives the details.

**(DM8), lines 55 to 60: accepted after repair 14.** The doubling argument is a self-contained version of the convex-hull approximation method; I checked every inequality in it. Two details need fixing:

- The expected maximum of $q+1$ positive parts with exponential tails is $O(\sqrt q\log^2(2+q))$, not $O(\sqrt q\log(2+q))$.
- The $\rho$ removed coordinate steps must be taken from the larger coordinate, because $\nabla g$ is unbounded near the axes.

With both fixes, (DM8) holds with $\log^2$ in place of $\log$. A sharper rate, $|z|_1^{1/2}\log|z|_1$, is what line 165 attributes to [Alexander 1997, Theorem 1.8], which I could not check. Proving (DM8) in the document is reasonable. Citing Alexander would require verifying his hypotheses for these two laws.

### Claim 2. Lemma 3 and Section 2

**(DM9) to (DM14), lines 64 to 95: accepted.** I checked each step:

- the formula (DM11) and $t_-\le b_*\le t_+$;
- the decomposition $h_\pm=h_*+d_0z_1\mp\alpha r$ and (DM12);
- the bound $0\le d_0\le4\alpha\tau$;
- the split of $A_b(T)-A_b(\tau)$ into two nonnegative one-sided increments, each at most $2\delta_*$;
- (DM13), whose integration actually gives $2\delta_*|r(z)|$, which is stronger;
- (DM14), using $|\bar c-F'_+(w)|\le2A_b(T)\le2(\alpha+\delta_*)\le4\alpha$ for $w\in[b-T,b+T]$.

The requirement $2\tau\le T/32$ is needed so that every slope in $[T/32,T/2]$ falls outside $[b-\tau,b+\tau]$. It holds under every version of the $\tau$ hypothesis discussed below.

**Lemma 3 as stated, line 70: rejected. The corrected statement is accepted after repairs 2, 3, 4, 5 and 6.** Two of its stated constants are false.

- **The first step that fails is at line 142.** The hypothesis $\tau\le c_1a^{200}T^{250}$ does not give $d_0S^2\le\alpha/10000$. Line 142 itself has $S\le C_4\alpha^{-192}T^{-144}$, so $4\alpha\tau S^2\le4c_1C_4^2\,\alpha\,(a/\alpha)^{200}\alpha^{-184}T^{-38}$. For $a=\alpha$ this is unbounded as $\alpha,T\to0$. What is needed is $\tau\le c\,\alpha^{384}T^{288}$, and $\tau\le c_1a^{384}T^{288}$ suffices because $\alpha\ge a$. The bound $d_0\lesssim\alpha S^{-2}$ is used three times: in Step 4.1 at line 143, in (DM17), and in the final contradiction at line 148. The record scale $s$ can equal $S$, so none of these three uses can be weakened.
- **The bound $c_0\ge2^{-2080}$ at line 130 is false under the document's own definitions.** With $K=10$, $C'_{\mathrm{RN}}=\exp(1960\cdot28^2)=e^{1{,}536{,}640}$, so $\log_2C'_{\mathrm{RN}}=2{,}216{,}902.9$. Then:
  - $p_*=q_0^2/(4C'_{\mathrm{RN}})$ with $\log_2 p_*=-2{,}217{,}304.9$;
  - $M_*=\lceil p_*^{-1}\log(4/\zeta)\rceil$;
  - $C_0=200M_*(R_*+1)$;
  - $c_0=(384C_0)^{-1}$ with $\log_2(1/c_0)=2{,}217{,}549.7$.
  
  Even with the Radon–Nikodym term ignored, $p_*\le q_0/(8N_{J_0})=2^{-2134.2}$ forces $c_0\le2^{-2378.9}$. The correct statement is $c_0=(384C_0)^{-1}\ge2^{-2{,}217{,}550}$. This is still a pure number, independent of $\alpha$, $T$, $\tau$ and $b$, so the linear form of (DM10) survives.

With these corrections and the localization repair 4, Lemma 3 holds in the following form. There is a numerical $c_0\ge2^{-2{,}217{,}550}$, and there are exponents $P,Q<\infty$ fixed by the repaired (DM16), such that $A_b(\tau)\ge a$, $A_b(T)\le1$ and $\tau\le c_1(b_{\min},\mathcal L)a^PT^Q$ imply $A_b(T)-A_b(\tau)>c_0a$. One consistent choice is (DM16) with $T^{-16}$ and $P=Q=384$. The author must recheck every use of (DM16) before fixing $P$ and $Q$.

**Every constant that depends on $b_{\min}$** enters only through:

- the bounds on $F'$ on $[b_{\min}/2,2]$, used in $C_{\mathrm{con}}$, in $|h_0(e_i)|\le\eta s$ and in the Lipschitz rounding errors;
- the thresholds $C_{\mathrm{att}}$, $C_{\mathrm{con}}$, $C_3$, $C_4$ and $c_1$;
- the constraint $T_1<b_{\min}/4$.

None of these enters $c_0$, $q_0$, $K$, $B$, $J_0$, $C_1$, $R_*$, $p_*$, $\zeta$, $M_*$ or $C_0$. I checked this dependence and accept it.

### Claim 3. Sections 3 and 4

**Accepted after repairs 4, 5, 9, 10, 11, 12 and 15.** The architecture is the OpenAI Part I scheme, transferred to directed paths, with every loss measured against $h_*$ or $h_\sigma$ so that it carries a factor $\alpha$. I checked the following and accept them:

- the bounds on $l_j$, $d_{\mathrm{att},j}$ and $j_*$, and (DM15);
- the disjointness of the trial strips;
- the transverse ranges $[18w_j,31Bjw_j]$ and the slope bound $31T/200<T/6$ for attachments;
- the attachment deficit $124\alpha Bjw_j$;
- the count of grid pairs $(X,h)$;
- $16C_1B\sum_{j\ge240}j2^{-j}=0.00223<1/256$;
- (DM17);
- the half-open column disjointness and overlap degree 17 in Step 3;
- the connector slopes $T/32\le|r|/d_c\le5T/24$;
- the connector deterministic loss $12C_0c_0as=as/32$;
- the record-scale extraction of Step 4, which needs no monotonicity in $l$;
- the Radon–Nikodym second moments $\exp(20(K+18)^2\alpha^2)$ for the Gaussian shift and $(1-\beta^2)^{-M}\le\exp(1960(K+18)^2\alpha^2)$ for the exponential scaling;
- the bound $32s'\,2^{-(s')^3/2}$, which holds because $2\cdot\frac17e^{6/7}=0.673<2^{-1/2}$;
- the chunk-witness cases;
- the single-step bound for the truncated deficit;
- the splitting bounds $\eta s-5\eta sM_Q$ and $-\eta s-3\eta sM_Q$;
- the count $196^N(2q_0)^{\lfloor N/20\rfloor}$, where $196(2q_0)^{1/20}=0.198$;
- the BK reduction by finite-bit approximation from below for increasing events;
- the final contradiction $d_0\ge\alpha s/(16L)-\alpha/(64S^2)\ge3\alpha/(64S^2)$.

The step that fails is the transverse localization claimed at line 114, "$|r-r(p)|\le32Bs$", and used at lines 116 and 146. Repair 4 gives details; the claim fails for small $T$. It cannot be patched by enlarging $R_*$, because $c_0\propto1/R_*$. It is repaired by checkpoint subdivision, as the document already does for connectors at line 130, at the cost of larger exponents. The connector nets at line 130 are undefined, which is repair 5.

### Claim 4. Theorem 1 and Section 5

**Theorem 1.1: accepted, but not new.** The conclusion is true, and the document's own derivation in the first paragraph of Step 5, line 152, is correct once Lemma 3 is repaired. Removing $A_b(T)\le1$ through $M_{\mathrm{lip}}$ only lets $c_0$ depend on $b_{\min}$ and $\mathcal L$, which is harmless there. However, [JRS-diff, Theorem 2.1] proves differentiability of $g$ on the open quadrant for every non-degenerate i.i.d. law with $\mathbb E(\omega_0^-)^{p_1}<\infty$ for some $p_1>1$ and $\mathbb E(\omega_0^+)^{p_2}<\infty$ for some $p_2>4$. That covers $\mathcal N(0,1)$ and $\mathrm{Exp}(1)+\varepsilon V$ with $\|V_0\|_{\psi_2}<\infty$. Repair 1 gives the change to the attribution.

**Theorem 1.2, (DM1) and (DM2): rejected as stated, because $\gamma_0\ge2^{-2100}$ is false. Accepted after repairs 2 to 6 with the corrected constant.** The inversion at lines 154 to 159 is correct:

- Lemma 3 may be applied with $a:=A_b(t'_{j+1})$ in place of $u$, because $a\mapsto c_1a^PT^Q$ is increasing and $A_b(t'_{j+1})\ge u$. This gives $A_b(t'_j)>(1+c_0)A_b(t'_{j+1})$.
- The unrolled recursion (DM21) is exact.
- The factor $\log(1/u)$ coming from $\log(c_1^{-1}u^{-P})$ is absorbed by the $+1$ in $\Gamma_0$.
- The choice $u=(2C_5/\log(1/t))^{\gamma_0}$ gives $A_b(t)<u$.
- The transfer to $f$ through $f'(t)=F(b)-t^{-1}F'(b)$ adds only $O(|h|)$ terms.
- (DM2) follows by integrating (DM1).

With the corrected recursion $t'_{j+1}=c_1u^P(t'_j)^Q$, the exponent is $\Gamma_0=\log Q/\log(1+c_0)+1$. Since $\log_2(1/c_0)\le2{,}217{,}550$, this gives $\gamma_0=1/\Gamma_0\ge2^{-2{,}217{,}560}$ for every $Q\le e^{100}$. The single-logarithm form survives and only the numerical exponent changes.

**Quantifiers.** The constants $C_1(\delta,\mathcal L)$ and $h_0(\delta,\mathcal L)$ are uniform over all $t\in[\delta,1-\delta]$, and $\gamma_0$ is universal. Uniformity in $b\in[b_{\min},1]$ comes from $T_0(\delta,\mathcal L)$, which in turn comes from uniform continuity of $F'$ on $[b_{\min}/2,2]$, and from $c_1$ and $C_5$ depending only on $(\delta,\mathcal L)$. The reflection $t\mapsto1-t$ covers $b\in[1,(1-\delta)/\delta]$. Every statement is deterministic and holds for every direction in the compact range; no almost-sure statement is involved. I accept the quantifiers.

**Controls of rule 6.** The inversion is sharp for its recursion. The function $A(t)=(\log(1/t))^{-\gamma}$ satisfies $A(T)-A(\tau)=(250^{\gamma}-1+o(1))A(\tau)$ when $\log(1/\tau)\sim250\log(1/T)$. So (DM10) can never give more than a single-logarithm modulus. This agrees with Section 7 and with the control of Theorem 2.3. The Cantor staircase of `RO-1` and the corner sequence of `RO-5` are deterministic functions, and (DM10) is a probabilistic input about the last-passage shape, so neither control contradicts it.

### Claim 5. Theorem 2, Section 6, and `RO-11`

**Theorem 2.1, first three assertions: accepted, but classical.** I checked:

- $Z_{N,k}\ge0$ everywhere, by the anti-diagonal crossing of $\pi_{1,2}$ and $\pi_{2,1}$ followed by tail switching;
- $\{Z_{N,k}>0\}$ is contained, up to a null set, in non-coalescence, since a shared vertex forces $Z_{N,k}\le0$ and no endpoint can be shared;
- $\mathbb E Z_{N,k}=-\Delta^2\tau_N(k)$, by the four translations.

The inequality $Z_{N,k}\ge0$ is the deterministic monotonicity of increments in the endpoint, [Seppäläinen notes, Lemma 4.6]. With $w=(k,N-k)$, $v_1=w+e_2$ and $v_2=w+e_1$, write $L^{\mathrm{ex}}(u_1,v)-L^{\mathrm{ex}}(u_2,v)=I_{u_1,v}-J_{u_2,v}$ through the vertex $(1,1)$. That lemma gives $I_{u_1,v_1}\ge I_{u_1,v_2}$ and $J_{u_2,v_1}\le J_{u_2,v_2}$, which is $Z_{N,k}\ge0$. The lemma is stated there for exponential weights, but its proof is a deterministic induction from the north and east boundaries. The claim at line 37 that these parts are new should be dropped.

**Theorem 2.1, the uniform $L^p$ bound: rejected.** The first step that fails is at line 163.

- "Crossing monotonicity of finite-horizon differences [GRS 2017, Lemma 4.4]" is not what that lemma says. [GRS-geod, Lemma 4.4] orders semi-infinite geodesics relative to cocycle geodesics. It is proved under the standing assumption $\mathbb P(\omega_0\ge c)=1$, which excludes $\mathcal N(0,1)$.
- "[Janjigian–Rassoul-Agha–Seppäläinen 2026, Theorem 3.10]" gives existence, uniqueness, monotonicity and the means $\mathbb E B^h(0,e_i)=-h\cdot e_i$ of the Busemann process under $2+\epsilon$ moments. It does not state $L^p$ bounds for every $p$, so the citation upgrades the theorem.
- The symbols $B^{(\delta/2)}$ and $B^{(1-\delta/2)}$ are undefined, and the claim that the bracketing fails only on an "exponentially rare event" is unproved. Strict concavity of $g$ is open for both laws. If $g$ were affine on an interval containing $[\delta/2,1-\delta/2]$, Busemann geodesics in direction $\delta/2$ would be directed only into that facet and need not bracket $v_j$ with high probability. The fallback bound $\max_{|P|=N}\sum|\omega_v|=O(N)$ then needs a failure probability $o(N^{-p})$ for every $p$, which nothing in the document supplies.

**Theorem 2.2: accepted only as a reduction conditional on more than (DM4).** The Hölder step, with $p=\theta_*/(\theta_*-\theta)$, gives $\mathbb E Z_{N,k}\le M_pC_*^{\theta/\theta_*}N^{-\theta}$. The double summation gives $C''h^2N^{1-\theta}+C''N^{-1-\theta}$. The optimization at $N=\lceil|h|^{-4/(3-2\theta)}\rceil$ gives exponent $2/(3-2\theta)=1+(2\theta-1)/(3-2\theta)$. The dyadic telescoping for the concave $f$ converges. I checked all of these. The reduction also uses two inputs that are not proved in the document:

- the uniform $L^p$ bound of Theorem 2.1, which is not proved;
- the rate $\sup_t|f-f_N|\le C_7N^{-1/2}\log N$ attributed to [Alexander 1997, Theorem 1.8], which is unchecked.

With only the document's own (DM8), the rate is $N^{-1/4}\log^2N$. The same optimization then gives exponent $2/(5-4\theta)$, so (DM5) would need $\theta_*>3/4$ and $\alpha<(4\theta_*-3)/(5-4\theta_*)$. The label should be "conditional on (DM4), on a uniform $L^p$ bound for $Z_{N,k}$, and on the mean-to-shape rate $N^{-1/2}\log N$".

**Theorem 2.3: accepted, proved.** I checked the following:

- $Nf^{\mathrm{ctl}}(k/N)-\tau_N^{\mathrm{ctl}}(k)=\sqrt{u_k^2+N}-|u_k|\in(0,\sqrt N]$;
- $-\psi''(u)=N(u^2+N)^{-3/2}\in(0,N^{-1/2}]$;
- $-\Delta^2\tau_N^{\mathrm{ctl}}(k)=-\int_{-2}^2(2-|s|)\psi''(u_k+s)\,ds\in(0,4N^{-1/2}]$, since the step in $u$ is $2$;
- the telescoped sum, which is at most $2+2=4$;
- the corner of $f^{\mathrm{ctl}}$, whose derivative jumps by $-4$.

**`RO-11`.** The first clause follows from Theorem 2.3, but only with a narrower scope than recorded. The control shows that four deterministic properties together do not imply differentiability: discrete concavity, telescoping $O(1)$, a $\sqrt N$ mean-to-shape rate, and $\max_k(-\Delta^2\tau_N)\le CN^{-1/2}$. It does not show anything about the last-passage shape itself, which is differentiable by [JRS-diff, Theorem 2.1]. The second clause, that monotone $L_k$ in the corner-exclusion method cannot yield $C^{1,\alpha}$, rests on Section 7 item 1. That item is an accounting heuristic about what the method's sufficient conditions require, not a proof that the method fails. Under rule 4 it must be labelled heuristic or removed. The arithmetic in it is correct: every recursion $\tau=c\,u^PT^Q$ with $Q>1$ inverts to a single-logarithm modulus.

### Claim 6. Novelty against the baseline, and Section 7

- **Qualitative differentiability, Theorem 1.1: not new.** The sentence at line 37 that it "was previously open ... as noted in [Janjigian–Rassoul-Agha–Seppäläinen 2026, Remark 3.6(a)]" was accurate as of [JRS-tilt], February 2026. It is superseded by [JRS-diff, Theorem 2.1], 24 November 2026.
- **The single-logarithm modulus: new as far as I can tell.** [JRS-diff, Section 8.3] states that its proof by contradiction does not give a modulus of differentiability. A web search found no modulus of differentiability for lattice last-passage shapes.
- **Against the baseline.** The modulus $|h|(\log(1/|h|))^{-\gamma_0}$ is stronger in form than the first-passage moduli of the baseline. Those are $|h|(\log\log(1/|h|))^{-1/130}$ in FPP result 33 and $X^{-1/3}\log X(\log\log X)^{1/3}$ with $X=\log\log(1/|h|)$ in FPP result 45; I checked both rows in the FPP README. The comparison is across models, however. The theorem is not a $C^{1,\alpha}$ modulus, so under `AGENTS.md` it is quantitative progress beyond the qualitative baseline but not one of the listed main targets. The phrase "exponentially beating FPP Result 33" in `RESULTS.md` should say "improves the iterated logarithm to a single logarithm, in directed last-passage percolation".
- **Section 7: accepted with the labels changed.** The open problem (DM23) is stated correctly. Item 2 is Theorem 2.3 and is proved. Item 1 is heuristic.

## Issues

1. **Major. Lines 6 and 37: attribution of Theorem 1.1.** Qualitative differentiability of $g$ on $(0,\infty)^2$ for both laws is [JRS-diff, Theorem 2.1], under assumptions (A1) to (A3) of that paper. Repair: in line 37, attribute Theorem 1.1 to [JRS-diff, Theorem 2.1], delete "Even qualitative differentiability ... was previously open ...", and state that the new content of Theorem 1 is the modulus (DM1) and (DM2). Keep the proof in Step 5 only as a remark, or replace it by the citation.

2. **Major. Lines 5, 70, 130 and 159: the numerical constants.** The statements $c_0\ge2^{-2080}$, $\Gamma_0\le2^{2100}$ and $\gamma_0\ge2^{-2100}$ are false for the document's own definitions in (DM18), because $C'_{\mathrm{RN}}=e^{1{,}536{,}640}$. Repair: write $c_0:=(384C_0)^{-1}\ge2^{-2{,}217{,}550}$, $\Gamma_0:=\log Q/\log(1+c_0)+1\le2^{2{,}217{,}560}$ and $\gamma_0\ge2^{-2{,}217{,}560}$, where $Q$ is the corrected $T$-exponent of issue 3. Add a sentence saying that $C'_{\mathrm{RN}}$ dominates $p_*$. The coordinator should change the value in the `R9` rows of `RESULTS.md` and `README.md`.

3. **Major. Lines 70, 142, 152 and 154: the $\tau$ hypothesis of Lemma 3.** The condition $\tau\le c_1a^{200}T^{250}$ does not give $d_0S^2\le\alpha/10000$, since $S^2\le C_4^2\alpha^{-384}T^{-288}$. Repair: replace it everywhere by $\tau\le c_1a^{2p_S}T^{2q_S}$, where $S\le C_4\alpha^{-p_S}T^{-q_S}$. With the current (DM16) this is $\tau\le c_1a^{384}T^{288}$, and with the repair of issue 4 it is, for example, $\tau\le c_1a^{384}T^{384}$. Then use $t'_{j+1}:=c_1u^{2p_S}(t'_j)^{2q_S}$ in Step 5 and replace $250$ by $2q_S$ and $200$ by $2p_S$ in (DM21).

4. **Major. Lines 109 to 116 and 146: transverse localization of the endpoint extensions.** Each attachment $p\to u_t^-$ and $u_t^+\to q$ is a geodesic in the rectangle spanned by its endpoints. In that rectangle the transverse coordinate ranges over an interval of length at least $b_*d_{\mathrm{att},j}\ge100b_{\min}Bjw_j/T$. Each stopping jump has horizontal span up to $d_*+l_{j_*-1}\le16w_{j_*}/T+64d_{\mathrm{att},j_*}+1$, so its transverse extent is again of order $w_{j_*}/T$, which can reach order $s/T$ when $L$ is close to $B_*s$. The claim $|r-r(p)|\le32Bs$ therefore fails once $T$ is below a fixed numerical threshold, of order $2^{-225}$. In that case the extended crossing at line 146 need not lie in $|r|\le R_*s$, and Step 3 does not apply to it. Enlarging $R_*$ to order $T^{-1}$ would make $c_0$ of order $T$ and destroy (DM10).

   Repair: as for the connectors at line 130, replace every attachment and every stopping jump by a concatenation of geodesics between lattice checkpoints rounded from the joining segment, with consecutive checkpoints at $\ell^1$ distance at most $w_j$, or at most $w_{j_*}$ for stopping jumps. Then:
   - each piece stays within $w_j+2$ of the segment;
   - an attachment uses $O(Bj/T)$ pieces and a stopping jump uses $O(Bj_*/T)$ pieces;
   - by linearity of $h_*$ and (DM14), the deterministic loss is unchanged up to rounding terms $4\alpha$ per piece;
   - the mean-gap loss is at most $C(Bj/T)w_j^{3/4}\log(2+w_j)$, which is at most $\alpha Bjw_j$ once $w_j^{1/4}\ge C\alpha^{-1}T^{-1}\log(2+w_j)$.
   
   The last condition holds if (DM16) is strengthened to $s_0\ge C_{\mathrm{att}}\alpha^{-16}T^{-16}$, since $w_j\ge s^{1/3}$ and $\log(2+w_j)\le C\log(1/(\alpha T))$. Change $C_3$ and $C_4$ accordingly, and update the exponents of issue 3. The union bound over the pieces, which are deterministic pairs, is covered by (DM7) as repaired in issue 6.

5. **Major. Line 130: connector nets.** The quantity $\gamma_{\mathrm{net}}$ is never defined, and the text does not say how trial endpoints reach the nets. In directed last-passage percolation a vertical segment of length $\ell$ has deficit about $(\bar c-\mathbb E\omega_0)\ell$ against $h_\sigma$, not $O(\alpha\ell)$, so vertical attachments to nets would need $\gamma_{\mathrm{net}}\le c\alpha$. Repair: delete the nets. For every deterministic pair, with $p$ on column $X_i+n$ satisfying $|r(p)-Y_v|\le S_0/4$ and $q$ on column $X_{i+1}$ satisfying $|r(q)-Y_{v'}|\le S_0/4$, use the checkpoint concatenation directly. There are at most $(S_0/2+2)^2$ pairs, each with $\lceil16D_0\rceil$ pieces, and a union bound under (DM19) covers them because $S_0\le C_0s$.

6. **Major. Lines 43 to 53: (DM7) and the upper tail for the perturbed exponential law.** Correct the locators as follows:
   - conditional concentration: [Talagrand 1995, Theorem 8.1.1], not Theorem 8.2.3;
   - truncation in expectation: [Martin 2002, Theorem 2.3], not Lemma 4.1;
   - Lemma 4.1 is correct where it is used at line 148, as an almost-sure limsup.
   
   Replace the unproved sub-Gaussian claim for $\mathbb E[\widetilde L^{\mathrm{ex}}\mid V]$, and the vague line 53, by the following argument. For $t\ge1$ set $\lambda_t:=K_V\sqrt{t\log(2+m)}$ and $\bar V_v:=\max\{\min\{V_v,\lambda_t\},-\lambda_t\}$.
   - On the event that $|V_v|\le\lambda_t$ for every vertex of the box $[0,z]$, the weights $\min\{\omega_v^0,y_0\}+\varepsilon\bar V_v$ are at most $\omega_v^\varepsilon$ on that box. The complement of this event has probability at most $C(m+1)^2(2+m)^{-K_V^2t/\|V_0\|_{\psi_2}^2}\le Ce^{-t}$.
   - Apply [Talagrand 1995, Theorem 8.1.1] jointly to the bounded coordinates $(\min\{\omega_v^0,y_0\},\bar V_v)$, with intervals of length $\max\{y_0,2\varepsilon\lambda_t\}$ and $\sigma^2\le m(1+\varepsilon^2)$.
   - Control the differences of means by [Martin 2002, Theorem 2.3].
   
   This gives
   $$\mathbb P\bigl(L^{\mathrm{ex}}(0,z)<\mathbb E L^{\mathrm{ex}}(0,z)-t\sqrt{|z|_1}\log(2+|z|_1)\bigr)\le C_{\mathcal L}e^{-c_{\mathcal L}t},\qquad t\ge1,$$
   and the same bound for the upper tail. For the upper tail, add an exponential Markov bound on $\sum_{v\in[0,z]}(\omega_v^0-y_0)_+$ with $y_0=3\log(2+m)$, using $\mathbb E e^{(\omega^0-y_0)_+/2}=1+e^{-y_0}$. Then replace $e^{-c_{\mathcal L}t^2}$ by $e^{-c_{\mathcal L}t}$ in (DM7) for this law and recheck the union bounds at lines 114, 116, 130 and 144. They survive, because the deviations used there are polynomially large in $s$, with at least a positive power of $\alpha T\sqrt{w_j}$, while the targets are at worst $e^{-1024j}$ with $j\le\log_2s$.

7. **Major. Lines 24 and 163: the uniform $L^p$ bound for $Z_{N,k}$.** The proof is not valid. [GRS-geod, Lemma 4.4] is a different statement and assumes $\omega_0\ge c$; [JRS-tilt, Theorem 3.10] gives no $L^p$ bounds; $B^{(\delta/2)}$ is undefined; and the "exponentially rare" bracketing failure is unproved without strict concavity. Repair: either prove the bound, for instance from a quantitative directedness estimate for Busemann geodesics with a polynomial rate of every order, or relabel it as a hypothesis. Then relabel Theorem 2.1's last sentence and Theorem 2.2 as conditional on it.

8. **Major. Lines 18, 25 to 33 and 165: hypotheses of Theorem 2.2.** The reduction also uses the rate $\sup_t|f-f_N|\le C_7N^{-1/2}\log N$ from [Alexander 1997, Theorem 1.8], which I could not check, and whose hypotheses must be verified for these laws. With only (DM8), the range is $\theta_*>3/4$ and $\alpha<(4\theta_*-3)/(5-4\theta_*)$. Repair: state which rate is used. Either verify Alexander's hypotheses with a locator, or add the rate to the hypotheses of Theorem 2.2.

9. **Minor. Line 143.** The bound should read $\mathbb P(E_{\bar c,\alpha}(s',(s')^3))\le\sqrt{C'_{\mathrm{RN}}p_*}+q_0/4\le3q_0/4$, not $q_0/2$. Only $\le q_0$ is used afterwards. Repair: change the constant.

10. **Minor. Line 103.** The bound $j_*\le\lfloor2k/3\rfloor$ needs $\lfloor2k/3\rfloor\ge J_0=240$, which "$k\ge30$" does not give. It holds because $B_*s\le L\le s^3$ forces $s^2\ge B_*\ge2^{972}$, so $k\ge486$. Repair: say so.

11. **Minor. Line 125.** The number of multiples of $l_{J_0}$ in $[-7L,7L]$ is at most $14\cdot2^{4J_0+2}+1$. Repair: set $N_{J_0}:=(14\cdot2^{4J_0+2}+1)^2$ and recompute $p_*$; the dominant term $q_0^2/(4C'_{\mathrm{RN}})$ is unchanged.

12. **Minor. Lines 39, 116, 130, 135 and 146: OpenAI locators.** "OpenAI Part I" is never defined, and the note has no list of references. [OpenAI Part I, Lemma 4.7] does not exist: Section 4 has Lemmas 4.1 to 4.3, and the greedy decomposition into at most 16 intervals per level is in the proof of Lemma 5.2. [OpenAI Part I, Lemma 5.1] is the simultaneous grid connections; the BK inequality is Lemma 6.1. Lemma 3.3, contour counting, and Lemma 3.4, the auxiliary grid, are cited correctly. Repair: add a reference list with the preprint's title and date, and correct the two locators. Also note that Lemma 3.3 is stated with a sup-distance radius, here $k_0=8$, not with an overlap degree.

13. **Minor. Line 3: Martin locators.** [Martin 2002] has no Theorem 2.4; its numbered results are Theorem 1.1, Lemma 2.1, Proposition 2.2, Theorem 2.3, and so on. The shape theorem for these models is [Martin 2004, Theorem 5.1], which [JRS-diff] cites with Remark 5.1(ii). Repair: replace the citation. [GRS 2017, Section 2.2] as general background is fine.

14. **Minor. Line 60.** Replace $C'_0\sqrt q\log(2+q)$ by $C'_0\sqrt q\log^2(2+q)$, since this is a maximum over $q+1$ terms with exponential tails. Specify that the $\rho$ steps are removed from the larger coordinate. Then (DM8) holds with $\log^2(2+|z|_1)$. Nothing downstream changes beyond constants.

15. **Minor. Line 135: start of the infinite concatenation.** In directed last-passage percolation the initial trial at site $0$ may start below the origin, and then no directed path joins them. Repair: start from a deterministic lattice point $o$ below and to the left of every trial start at site $0$, for example $o=(-1,-S_0-2)$, and apply the shape theorem from $o$. Also add one sentence noting that Lemma 3.3 is applied with the dependence radius $k_0=8$.

16. **Minor. Line 37: novelty of Theorem 2.1.** Replace "all three parts of Theorem 2 are new" by an attribution of $Z_{N,k}\ge0$ to the deterministic increment monotonicity [Seppäläinen notes, Lemma 4.6].

17. **Minor. `RO-11` in `RULED-OUT.md`, for the coordinator.** Narrow the first clause to "the four deterministic properties ... together do not imply differentiability". Mark the second clause, about monotone $L_k$, heuristic, with the reference to Section 7 item 1, or remove it. Also mark Section 7 item 1 at line 180 "heuristic".

## What remains open or unchecked

- I could not open [Alexander 1997], so the rate $N^{-1/2}\log N$ used at line 165, and with it the exponent range of Theorem 2.2, is unchecked. Neither Theorem 1 nor Lemma 3 depends on it.
- I did not open a source for the Gaussian concentration inequality behind (DM6). The statement is standard, but its locator is unchecked.
- I did not check the figure `slope-t-grid.svg`.
- The repaired exponents of issues 3 and 4 are indicative. The author must re-derive (DM16), (DM19), $C_3$, $C_4$ and the $\tau$ hypothesis consistently after the checkpoint subdivision. I checked only that one consistent choice exists, with $\alpha^{-16}T^{-16}$ and $\tau\le c_1a^{384}T^{384}$.
- After the repairs, whether a uniform $L^p$ bound for $Z_{N,k}$ holds at fixed $\delta$ for these laws remains open, and Theorem 2.2 is conditional on it.
- The unconditional polynomial modulus (DM23) remains open. The single-logarithm modulus is the strongest form the corner-exclusion recursion can give.

Referee report complete.
