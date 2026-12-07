# Delta check of the repairs to results 3, 4 and 5

Independent referee, fresh context, 2026-12-07. Below, `N` is `work/numerics-busemann-brownian`. Result 3 is `N/kpz_threshold_numerics.md`, result 4 is `N/astra_plan_kpz_threshold.md` and result 5 is Sections A and C and the opening summary of `N/codex-universality/REPORT.md`. K3 is `checks/2026-12-07-kpz-threshold-referee.md` and K2 is `checks/2026-12-07-codex-universality-AC-referee.md`.

## What I checked

The version checked is commit `1f12370`. Every repository file was read with `git show 1f12370:<path>`, and every diff with `git diff 3bfbca1 1f12370 -- <path>`. Line numbers below refer to `1f12370` unless they are marked "old".

- `AGENTS.md` and `writing-style.md`.
- Result 3, 349 lines, against 345 at `3bfbca1`. The diff changes exactly lines 45, 54, 114 to 115, 135, 214, 225, 244 to 257 and 327; lines 244 to 254 are the new Section 5 text, with (KT1) at lines 244 to 248, the Observation at lines 250 to 252 and the conditional statement at line 254.
- Result 4, 143 lines, against 133. The diff changes exactly lines 7, 21, 28, 41, 51, 66, 74, 75, 81 to 98, 102, 117, 121, 125 and 127.
- Result 5, 243 lines, against 241. The diff, made in `dda5923` and unchanged in `1f12370`, changes exactly lines 3, 5 (new), 17, 19, 23, 25, 27, 201, 205, 207 and 226. Section B has no hunk.
- The agent's lists `N/corrections-2026-12-07-kpz-threshold.txt` and `N/codex-universality/corrections-2026-12-07.txt`, and the reports K3, issues 1 to 16, and K2, issues 1 to 11.
- `RULED-OUT.md`, entries RO-6 and RO-7 only, because the changed line 96 of result 4 cites them.
- For the relative links introduced in result 4 and the link in result 3, I checked with `git cat-file -e` that each target exists at `1f12370`: `RULED-OUT.md`, `RESULTS.md`, `N/figures/fig8_laws.png`, `N/figures/fss1_spectrum_unif.png`, `N/rng_zig.h`, `N/scan_analyze.py`, `N/uniform_fss.py`, `N/busemann_ring.c`, `N/planar_p2l.c`, `work/numerics-tracy-widom/lpp_exp.c` and `checks/2026-12-07-kpz-threshold-referee.md`. I did not open any of them.

Sources opened, with versions. Those marked (S) are in `N/neon-open-questions/sources/`; those marked (D) were already in `~/.cache/lpp-referee-sources/`, and I read the arXiv stamp of each.

- Martin, arXiv:math/0301055v4 (S, `martin_shape`): the path convention before (2.1), (2.1) to (2.3), Propositions 2.1 and 2.2, Lemma 3.5.
- Dumaz and Virág, arXiv:1102.4818v1 (S): abstract and Theorem 1.
- Georgiou, Rassoul-Agha and Seppäläinen, arXiv:1510.00859v2 (S, `cocycles`): assumption (2.1), the paragraph before Theorem 3.3, Theorems 3.3 to 3.5, (3.12), (3.13), the paragraph before Theorem 3.5, and (5.2).
- Georgiou, Rassoul-Agha and Seppäläinen, arXiv:1404.7786v4 (S, `flat`): Theorem 2.10, Remark 2.11 and the AI use statement.
- Janjigian, Rassoul-Agha and Seppäläinen, arXiv:2611.33433v1, 24 Nov 2026 (S, `shape`): abstract, the heading of Section 1.7, (A1) to (A3), Theorem 2.1, Theorem 2.2 with (2.5) and its proof.
- Johansson, arXiv:math/9903134v2 (S): (1.8) to (1.10) on PDF page 6 and Conjecture 1.9 on PDF page 12, read with `pdftotext` page by page.
- Deligiannidis and Utev, arXiv:1205.4172v2 (S, `variance`): Section 1 with Theorem 1.1, and the location of Remark 2.5.
- Lee and Yin, arXiv:1206.2251v2 (D): Definition 1.1, Theorem 1.2, (1.4) to (1.6), Remarks 1.3 and 1.4.
- Hambly and Martin, arXiv:math/0604189v1 (D): abstract, introduction and the standing assumption in Section 2.1.
- Berger and Torri, arXiv:1802.03355v2 (D): title and abstract. One web search gave the journal reference, Ann. Probab. 47 (2019), no. 6, 4024 to 4076, from the Project Euclid listing.
- Busani, Seppäläinen and Sorensen, arXiv:2310.09284v3 (D): Theorem 2.3 and its condition (1).
- Whitt, arXiv:0712.1929v1 (D): Theorem 2.1 with conditions (2) and (3), on PDF page 3.

No numerics were run.

## Verdicts

### Result 3: `kpz_threshold_numerics.md`

**Claim 1, the repairs.**

- Issue 1, major. Repaired as asked. Lines 244 to 247 state (KT1) word for word as in K3, with the tag (KT1), and line 248 adds the sentence on the centering $(n-1)g$. I rechecked the derivation under (KT1). The concatenation $0\to v-e_1\to v\to v+e_1\to(n,n)$ gives $G_v\ge L(0,v-e_1)+L(v+e_1,(n,n))$, so the through-site bound of result 4, lines 68 to 72, applies with $m_n=ng$ and $b_n=Kn^{1/3}+g$. With $s_k^5\bar F(s_k)\ge\delta/2$ and $n_k=\lfloor(s_k/a)^3\rfloor\ge2$, one gets $\lambda\ge v_0\delta a^{-5}/4$, so $p_0^2\lambda/(1+\lambda)\ge p_0^2\min(\lambda,1)/2\ge c\,a^{-5}$ for $a\ge a_0$, and $-g$ is absorbed once $n_k^{1/3}\ge g$. The portmanteau theorem with the closed set $[a-K-1,\infty)$ and [Dumaz and Virág, Theorem 1], which gives $\mathbb P(\mathrm{TW}_2>x)=x^{-3/2+o(1)}e^{-4x^{3/2}/3}$, give the contradiction. The derivation holds whenever $\limsup_s s^5\bar F(s)$ is finite; when it is infinite, the constants as written are infinite (issue 1 below). The text now says how strong (KT1) is: line 248 says that (KT1) is not known to follow from one-point convergence, and the Observation of lines 250 to 252 shows that (KT1) together with upper leg fluctuations of order $n^{1/3}$ gives a quadratic shape bound at the diagonal. I rechecked that proof in full: Martin's (2.3) is $g(x)=\sup_n n^{-1}\mathbb ET(\lfloor nx\rfloor)$ with the final site excluded, so $\mathbb EL(0,z)\le g(z)+\mathbb E|\omega_0|$; the event of (KT1) without upward leg deviations has probability at least $p_0/2$; concavity, symmetry and homogeneity, Martin Proposition 2.1, give $g(z_k)\le m_kg$; the count of middle-third sites with $|i-j|\le cn^{2/3}$ is below $v_0n^{5/3}$ for $c=v_0/2$ and large $n$; with $z_1=(i-1,j)$ one has $x=(i-j-1)/(i+j-1)$, hence $\frac c2n^{-1/3}\le|x|\le2n^{-1/3}$; and $n=\lfloor(c/(2y))^3\rfloor$ gives $4C_1n^{-2/3}\le2^{14/3}C_1c^{-2}y^2\le2^{10}C_1c^{-2}y^2$. The Observation is correct. One explanatory sentence of line 248 is imprecise (issue 2), and the paragraph uses $L$, $g$ and $\omega_0$ before defining them (issue 4).
- Issue 2. Repaired as asked: full quantifiers, $a_0$, $c$, the Dumaz and Virág locator, and the optional remark on the centering $\mathbb ET_n$, which is correct because $\mathbb ET_n\le ng+\mathbb E|\omega_0|$. The quantifier on $\delta$ needs one more repair, issue 1.
- Issue 3. Repaired as asked. Martin, Lemma 3.5(iii), gives $g(x)\le c\|x\|\int_0^\infty\bar F^{1/2}$ for every law satisfying (2.5); for the nonnegative weights of the note, line 9, (2.5) implies $\mathbb Ew<\infty$, so (2.3) is defined. Proposition 2.2 of the same paper is the more direct locator; either is correct.
- Issue 4. Repaired as asked, using both options K3 offered: the referee's sentences are at line 248, the Observation and its proof are included, and K3 is cited. The citation of a check report in the body conflicts with `writing-style.md`, Section 2 (issue 3).
- Issue 5. Repaired as asked, at the start of line 244.
- Issue 6. Repaired as asked, and extended consistently to the other occurrences of the cap at lines 114, 214, 225 and 327. No letter $s$ for the standard deviation remains.
- Issue 7. Repaired as asked, word for word. The proof uses only large $n$, so $m\in\mathbb R$ is harmless.
- Issue 8. Repaired differently and correctly: "Heuristic." opens the whole paragraph of lines 256 to 257, which also covers a remark and an arithmetic identity. That under-claims and is acceptable.

**Claim 2, no other change.** Accepted. The hunks are exactly those listed above, and each belongs to one of issues 1 to 8. No numerical statement changed. Two changed sentences need repairs: the conditional statement of line 254 is vacuous when $\limsup_s s^5\bar F(s)=\infty$ (issue 1), and the explanation at line 248 states the cost of replacing a leg imprecisely (issue 2). The status line, line 3, was not changed and no longer lists every proved statement of the note (issue 5).

**Claim 3, the earlier claims.** K3's Claim 1, the lemma, stands. K3's Claim 2 stands with (KT1) as now displayed and the quantifier repair of issue 1. The note contains no other proved or conditional statement.

**Verdict on result 3: accepted after the repairs of issues 1 to 5 below, all minor.** The major issue 1 of K3 is repaired.

### Result 4: `astra_plan_kpz_threshold.md`

**Claim 1, the repairs.**

- Issue 9. Repaired as asked: "Cited." with [Lee and Yin, arXiv:1206.2251v2, Theorem 1.2 with $k=1$ and Remark 1.3; Remark 1.4], the Hermitian condition $\mathbb E(x_{12})^2=0$ from Definition 1.1, and "Heuristic." before the analogy. All three agree with the source; Remark 1.4 says that the proof is written only for the real symmetric case with $k=1$. The new words "is suggestive, though" are a vague evaluation (issue 8).
- Issue 10. Repaired as asked. The locators agree with arXiv:1510.00859v2: $\beta_{p_1}\in(1/2,1)$ is in the paragraph before Theorem 3.3, Theorem 3.3 gives $g_{pp}=1$ exactly on the percolation cone, and the exponential moment of $\psi$ is in the paragraph before Theorem 3.5, which gives (3.13). The Tracy-Widom sentence names the centering $ng$ and every $\mu$ and $\sigma>0$, but uses $\sigma$ both in the normalization and in the limit (issue 7).
- Issue 11. Repaired as asked. The optional addition, "(the same lower bound holds for every $\alpha\in(5,16/3)$)", claims more than the argument gives (issue 6).
- Issue 12. Repaired as asked. I rechecked $C=3g+2K_0$: the two squares have sides summing to $n-2-|i-j|$, so $G_v\ge ng-(2+n^r)g-2K_0n^r\ge ng-(3g+2K_0)n^r$ with probability at least $(3/4)^2=9/16$ by independence of the disjoint squares. Renaming $K$ to $K_0$ in that sentence is needed for the constant and is consistent.
- Issue 13. Repaired as asked at lines 28 and 75. The added sentence is correct: the $u=0$ marginal of the putative profile is the limit of $(T_n-ng)/n^{1/3}$, namely $a_0\mathrm{TW}_{\mathrm{GUE}}$. Line 27 still uses $a$ as a height scale (issue 9).
- Issue 14. Repaired as asked. With $\varphi$ nonincreasing, $\varepsilon_n=\max(\varphi(n^{1/6})^{1/10},n^{-1/6})$ is nonincreasing and tends to zero, $t=\varepsilon_nn^{1/3}\ge n^{1/6}$, and $|D_{n,A}|\bar F(t)\le4An^{5/3}\varphi(n^{1/6})t^{-5}\le4A\varphi(n^{1/6})^{1/2}\to0$ for $A\ge1$ and large $n$; if $\varphi$ vanishes, then $\bar F(t)=0$ for large $n$.
- Issue 15. Repaired as asked. Line 92 is "Cited." with (A1) to (A3) of JRS Theorem 2.1, which states differentiability on the open quadrant, and condition (1) of BSS Theorem 2.3, marginal convergence to Brownian motion. Line 94 is "Standard." Line 96 is "Heuristic." and contains the three unproved sentences; its sentence on RO-6 and RO-7 agrees with `RULED-OUT.md`, where each entry refutes the implication from the stated structural hypotheses to $\operatorname{Var}F\le CE^{1-\theta}H^\theta$. Line 98 is "Repository status (as of 2026-12-04)."; the date is the date of the request on line 1. All absolute links are gone, the line numbers of the old anchors are kept in the link text, and every target exists.
- Issue 16. Repaired as asked. Hambly and Martin assume "merely for convenience" that $F$ is continuous with $F(0)=0$ and treat $\alpha=0$ in Section 6. Berger and Torri is arXiv:1802.03355 of 2018, published in Ann. Probab. 47 (2019).

**Claim 2, no other change.** Accepted. Every changed line is a label or a sentence named in issues 9 to 16. Changes beyond the literal wording of K3 stay inside the named sentences: the citations of lines 7 and 21 moved from the end of the paragraph into the sentence, the old paragraph of line 88 was reordered when it was split, and line 74 renames $K$ to $K_0$. One changed sentence claims more than its proof gives, the parenthesis of line 66 (issue 6).

**Claim 3, the earlier claims.** K3's entries 3.1 to 3.13 and the side check of line 77 still stand. Entry 3.8 stands at $\alpha=21/4$; the new extension to $(5,16/3)$ needs the repair of issue 6.

**Verdict on result 4: accepted after the repairs of issues 6 to 9 below, all minor.**

### Result 5: `codex-universality/REPORT.md`, Sections A and C and the opening summary

**Claim 1, the repairs.**

- Issue 1. Repaired as asked, line 17. The inequality $G_{0,v}\ge w_0+G_{e_1,v}$ holds in both endpoint conventions, and (5.2) of arXiv:1510.00859v2 is the recovery property under (2.1). The symbol $G_{x,v}$ is not defined in the report (issue 11).
- Issue 2. Repaired as asked, line 19. The sentence of Section 1 agrees with the source. The source states Theorem 1.1 only for $\gamma\in(0,2)$ and, by Remark 2.5, it fails at $\gamma=0$; the new locator omits the range (issue 10).
- Issue 3. Repaired as asked, line 23. The agent also removed the old heuristic sentences that the new "Proved." block repeats and rewrote "Transferring it ... in its Section 3" so that it keeps an antecedent. The three proved facts are those K2 verified.
- Issue 4. Repaired as asked, line 25: the definition of middle-third sites, the second-moment argument word for word, the threshold without "$1,$", and the exclusion of U1. Johansson's (1.9) is $F_2(s)=\exp(-\int_s^\infty(x-s)u(x)^2dx)$ with $u\sim\mathrm{Ai}$, on PDF page 6, and $1-e^{-y}\le y$ gives the stated bound.
- Issue 5. Repaired as asked, line 27. Martin, Proposition 2.2, needs $\mathbb E|X|<\infty$ and $\int_0^\infty\bar F^{1/2}<\infty$, both true at exponent $21/4$. The arithmetic $10/3+2-21/4=1/12$ and the bound $\mathbb P(W_n>x_n)\ge\frac12n^2x_n^{-21/4}$ for $n^2x_n^{-21/4}\le1$ are correct.
- Issue 6. Repaired as asked, line 201. Conditions (2) and (3) of Whitt, Theorem 2.1(i), are as quoted, and the quadratic variation of the piecewise constant martingale $M_n$ is the sum of its squared jumps.
- Issue 7. Repaired as asked, line 205. GRS-v4 Theorem 2.10(a) needs $\omega_x\le1$, $p_1<1$ and $\mathbb E\omega_0^-<\infty$, which $w-M+1$ satisfies; the AI use statement lists "the extension of Theorem 2.10 to all $p_1<1$" as new in version 4; JRS Theorem 2.2 and its proof make the same translation. The anchor is now `#page=12`, where Conjecture 1.9 is.
- Issue 8. Repaired as asked, line 207. The "Dependency" sentence agrees with the JRS abstract and arXiv stamp. The paragraph cited as "two paragraphs below" is line 211, which defines the mixture.
- Issue 9. Repaired as asked, line 226: $\sqrt{0.528\cdot0.472/1536}=0.0127$.
- Issue 10. Repaired as asked, line 5. The definition of $T_n$ agrees with Section B, line 99, and the centering $ng(1,1)$ equals the $2n$ of line 99 when $M=1$; U1 to U3 are K2's forms, which are the forms K2 verified. The definition of standard Pareto weights is now at line 27 and is also kept at line 31, which is harmless.
- Issue 11. Repaired as asked, line 3, before "Numerical."

**Claim 2, no other change.** Accepted. The hunks are exactly the eleven lines listed above, each inside one of issues 1 to 11, and Section B is unchanged. One changed citation states a cited theorem beyond its range (issue 10).

**Claim 3, the earlier claims.** K2's A1 to A7 and C1 to C6 still stand at `1f12370`.

**Verdict on result 5: accepted after the repairs of issues 10 and 11 below, both minor.**

## Issues

No fatal or major issue was found.

1. **Minor.** Result 3, line 254. The statement allows $\delta:=\limsup_{s\to\infty}s^5\bar F(s)=+\infty$, which happens with $g<\infty$, for example for Pareto weights with $2<\alpha<5$. Then $a_0$ and $c$ are infinite, the first conclusion is vacuous, and the step "take $s_k$ with $s_k^5\bar F(s_k)\ge\delta/2$" fails, so "Consequently" does not follow as written. Repair: replace "and $\delta:=\limsup_{s\to\infty}s^5\bar F(s)>0$, and assume (KT1)" by "and $\limsup_{s\to\infty}s^5\bar F(s)>0$, let $\delta:=\min\{1,\limsup_{s\to\infty}s^5\bar F(s)\}$, and assume (KT1)". The derivation is then unchanged.
2. **Minor.** Result 3, line 248. "replacing an off-diagonal leg by a diagonal one costs order $n^{2/3}$ unless $g(1,1)-g(1+x,1-x)\le Cx^2$ near $x=0$" is imprecise: by concavity the cost is at most of order $n^{2/3}$, and it can be of intermediate order, for example $n^{1/2}$ if $g(1,1)-g(1+x,1-x)\asymp|x|^{3/2}$. Repair: replace that sentence by "A leg of length $m$ of order $n$ ending at $m(1+x,1-x)$ with $|x|$ of order $n^{-1/3}$ has shape deficit $m(g(1,1)-g(1+x,1-x))$, which concavity bounds by order $n^{2/3}$ and which is at most of order $n^{1/3}$ for all such legs if and only if $g(1,1)-g(1+x,1-x)\le Cx^2$ near $x=0$."
3. **Minor.** Result 3, line 248. "(see the Observation below, from `../../checks/2026-12-07-kpz-threshold-referee.md`, Claim 2)" records in the body of the note what a check found, which `writing-style.md`, Section 2, puts in `checks/` or the corrections file, and it uses parentheses to explain. The corrections file already records the source. Repair: replace "quadratic bound (see the Observation below, from `../../checks/2026-12-07-kpz-threshold-referee.md`, Claim 2)." by "quadratic bound; see the Observation below."
4. **Minor.** Result 3, lines 244 to 252. $L(x,y)$ and its endpoint convention, $g$ and $\omega_0$ are used in (KT1) and line 248 before they are defined; $g(\cdot)$ is defined only inside the Observation, and the note calls its weights $w$, line 9. Repair: after "replace $ng$ by $(n-1)g$." at line 244 insert "Here $L(x,y)$ is the maximal weight of an up-right path from $x$ to $y$ with both endpoint weights included, $\omega_v$ is the weight $w$ at the site $v$, $g(\cdot)$ is the shape function, and $g:=g(1,1)=\lim_{n\to\infty}T_n/n$." and delete "Write $g(\cdot)$ for the shape function, so that $g=g(1,1)$." from line 250.
5. **Minor.** Result 3, line 3. "with one elementary proved lemma (Section 3)" no longer describes the note, which now has a proved observation and a conditional statement in Section 5. Repair: replace it by "with one elementary proved lemma (Section 3), and in Section 5 one proved observation and one statement conditional on (KT1)".
6. **Minor.** Result 4, line 66. "(the same lower bound holds for every $\alpha\in(5,16/3)$)" claims more than the argument gives: for $\alpha\in(5,16/3)$ the whole-square bound gives $c_\alpha n^{16/3-\alpha}$, which is weaker than $cn^{1/12}$ when $\alpha>21/4$. Repair: delete the parenthesis and add after "with a moment above five." the sentence "For every $\alpha\in(5,16/3)$ the same argument gives $\mathbb E[((T_n-ng)/n^{1/3})_+^5]\ge c_\alpha n^{16/3-\alpha}$, which tends to infinity."
7. **Minor.** Result 4, line 7. "$(T_n-ng)/(\sigma n^{1/3})$ cannot converge to $\mu+\sigma\,\mathrm{TW}_{\mathrm{GUE}}$" uses $\sigma$ twice; the statement is true but not the one K3 asked for. Repair: replace "the shape-centered passage time $(T_n-ng)/(\sigma n^{1/3})$ cannot converge to $\mu+\sigma\,\mathrm{TW}_{\mathrm{GUE}}$ for any scale $\sigma>0$ and shift $\mu\in\mathbb R$ with the centering $ng$" by "$(T_n-ng)/n^{1/3}$ cannot converge in law to $\mu+\sigma\,\mathrm{TW}_{\mathrm{GUE}}$ for any $\mu\in\mathbb R$ and $\sigma>0$; this uses the centering $ng$".
8. **Minor.** Result 4, line 21. "The analogy with LPP is suggestive, though their" is a vague evaluation, `writing-style.md`, Section 5. Repair: replace it by "We use the theorem for LPP only as an analogy. Their".
9. **Minor.** Result 4, line 27. The first row of the table still writes the height scale as $a$, which line 75 uses as the level parameter; issue 13 of K3 repaired only line 28. Repair: write "$(T_n-ng)/(a_0n^{1/3})\Rightarrow\mathrm{TW}_2$ for some $a_0>0$".
10. **Minor.** Result 5, line 19. Deligiannidis and Utev, Theorem 1.1, holds for $\gamma\in(0,2)$ and a positive slowly varying $L$, and by their Remark 2.5 it fails at $\gamma=0$; the locator states it without the range. Repair: replace "Theorem 1.1: $V(n)\sim K_0n^\gamma L(n)$ with $L$ slowly varying if and only if the spectral condition (i) holds" by "Theorem 1.1: for $\gamma\in(0,2)$ and $L$ positive and slowly varying, $V(n)\sim K_0n^\gamma L(n)$ if and only if the spectral condition (i) holds". The use in the report is at $\gamma=1$ and is unaffected.
11. **Minor.** Result 5, line 17. $G_{x,v}$ is not defined in the report, and line 25 uses $G_v$ for a different object. Repair: after "exists along some sequence $v_N\geq e_1$" insert ", where $G_{x,v}$ is the maximal weight of an up-right path from $x$ to $v$,".

## What remains open or unchecked

- Open: (KT1) for every non-integrable law, including the exact $s^{-5}$ tail. By the Observation of result 3 it contains a quadratic shape bound at the diagonal unless the legs' upper fluctuations exceed the scale $n^{1/3}$, so the one-point law at the exact $s^{-5}$ tail stays open. Also open: sufficiency of $s^5\bar F(s)\to0$ for any KPZ statement, the lower bound on $C_n$ of result 3, line 146, and the isolated diagonal marginal for $4\le\alpha\le5$.
- Unchecked: the registry sentence of result 4, line 98, because `RESULTS.md` is out of bounds; the proofs and the Lean formalization of arXiv:2611.33433v1 and the proofs of GRS-v4 Theorem 2.10, of which I checked statements and hypotheses only; the claims "not yet refereed" and "has not appeared in a refereed version" beyond the v1 date of arXiv:2611.33433; the line numbers kept in the link texts of result 4, which are unchanged from `3bfbca1` and point into code I did not open; every numerical statement; Section B of result 5 and Sections C and D of result 4 beyond the changed links.

Referee report complete.
