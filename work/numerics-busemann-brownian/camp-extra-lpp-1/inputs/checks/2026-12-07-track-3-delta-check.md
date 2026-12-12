# Delta check: Track 3, strip coalescence, result R13

Independent referee, fresh context, 2026-12-07. Brief: `scripts/suna/briefs/2026-12-07-referee-delta-T3.md`.

## What was checked

The version checked is commit `091281f`. Every repository file was read with `git show 091281f:<path>`. Line numbers below are those of `work/track-3-coalescence/strip-coalescence-lpp.md` at `091281f` (132 lines, read in full) unless they are marked "old", in which case they are those of the same file at `780aace` (112 lines).

- History. The note is identical at `780aace` and `3beeb5f`, so the line numbers of referee report N3 refer to the text I compared against. It was changed in `1ed6d73` and is identical at `1ed6d73` and `091281f`. I read the changes with `git diff 780aace 091281f` and compared the two versions sentence by sentence. I read the corrections file `work/track-3-coalescence/corrections-2026-12-07.txt` at `091281f` in full (65 lines).
- Referee report N3, `checks/2026-12-07-track-3-strip-coalescence-referee.md`. The brief asks for it at `780aace`, but it does not exist in that commit: it was added in `3beeb5f` and is unchanged through `091281f`. I read it at `091281f`, in full.
- Root files at `091281f`: `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md` in full (entry RO-14, line 20), and the two R13 lines of `RESULTS.md` (lines 26 and 66). I also read `notes/2026-11-18-scoping-lpp-vs-fpp.md` in full.
- Local copy `~/Dropbox/Curr_Projects/FPP`, HEAD `638aa7ea7` (2026-11-02), read only.
  - `work/nitromannitol/astra-curvature/unrestricted-four-point-8.md` at HEAD (Result 80), lines 1 to 20 and 55 to 95, which contain Lemma 3 and (UF87) to (UF89).
  - `work/nitromannitol/astra-curvature/polynomial-rectangle-7.md` at HEAD (Result 76), lines 1 to 30 and 108 to 150, which contain (PA2), (PA3) and (PA13) to (PA18).
  - `README.md` at HEAD, lines 88, 90, 206 and 210: Results 76 and 80 are both listed as "Checked".
  - Three untracked files in the working tree. `Cubic-Strip-Geodesic-Coalescence-Window-Dot-20261206.md` in full (22 lines). Sections 1 and 2 and the start of Section 3 of `Cubic-Strip-Coalescence-For-Continuous-And-Mixed-Laws-Dot-20261206.md`. Section 1 and the start of Section 2 of `Cubic-Strip-Common-Geodesic-Segment-And-Profile-Coupling-Dot-20261206.md`.
- Sources cited by the changed lines.
  - J. B. Martin, Limiting shape for directed percolation models: `work/numerics-busemann-brownian/neon-open-questions/sources/martin_shape.pdf`, which is `arXiv:math/0301055v4` of 6 April 2005, the reprint of Ann. Probab. 32 (2004) 2908–2937. Its Section 2 is "Notation and main results".
  - T. Seppäläinen, Lecture notes on the corner growth model, version of February 8, 2009: `sources/seppalainen_cgm_2009.pdf`. It is byte-identical to `~/.cache/lpp-referee-sources/seppalainen_cgm_2009.pdf`. Chapter 1, Section 1.1 is "The corner growth model".
  - J. D. Esary, F. Proschan and D. W. Walkup (1967): not obtained. Project Euclid returned an HTML page, and the DTIC report AD0649612 was not retrievable. The Project Euclid record found by web search confirms the bibliographic data: Ann. Math. Statist. 38(5), 1466–1474, DOI 10.1214/aoms/1177698701.
  - T. E. Harris (1960): not obtained. The note now cites it without a locator, as attribution only.
- Literature. One web search for strip coalescence windows in last-passage percolation with general weights. It found only results for exponential weights: Basu–Sarkar–Sly, arXiv:1704.05219, and Busani–Ferrari, arXiv:2008.07844.
- Not opened, as the brief requires: `checkpoint.md`, `log.md`, `PROMPT.md`, `PROGRESS.md`, other files of `notes/`, other files of `work/track-3-coalescence/` (the note cites no numbered statement in them), `work/numerics-busemann-brownian/` beyond its `sources/` folder, and every other report in `checks/`.
- Numerics, used only as sanity checks: Python scripts in a scratch directory outside the repository, under `nice -n 10`, one core.
  - Exact dynamic programming for Theorem 3, part 3(b): $h\in\{4,6,8\}$ and even $L$ from $4h-4$ to $4h+10$. Every case gives $Z_Q=2M$, and every constrained vertex has weight $0$.
  - Exact dynamic programming for part 3(c): $3\le n\le12$ and $0\le r\le n-2$. Every case gives $Z=4(n-r)M$.
  - Local search for part 3(a): $h\in\{3,4,5\}$, $2h\le L\le4h+2$, every admissible $s(a)$, three choices of $(s(b),s(b'))$, with and without the constraint near $\{b,b'\}$, and $M=40$. No configuration exceeded the stated bounds. The largest value found was $90=2M+10$ for $h=4$, against the bound $8(h-1)+2M=104$.
  - Part 2: 9000 Gaussian samples over $(N,k)\in\{(2,1),(4,1),(4,2),(6,3),(6,5),(8,4)\}$. In every sample $\{Z_{N+2,k}>0\}=\{\omega_{u_0}<R_0\}$, $Z_{N+2,k}\le2(R_0-\omega_{u_0})_+$, $p_{b'}\le p_b$ and $q_b\le q_{b'}$.
  - Every decimal constant of Steps 2 to 4.

## Verdicts

### Claim 1. The issues of report N3, one entry per issue.

1. **Issue 1 (fatal), Theorem 3, part 3 in the strip: repaired as asked, with further proved content and one wrong gloss.**
   - The false strip assertion and the phrase "while proving sharpness of the $2h$ cap scale" are gone.
   - N3's lemma is now part 3(a) with the bound `(SC20)`, lines 35 to 37, with a complete proof at lines 110 to 112. I checked every step.
     - $\tau\le h-s(a)-1\le2h-1$, with $\tau=2h-1$ only if $s(a)=-h$.
     - $|s(g(\tau))-s(a)|\le\tau$, so Step 1 gives $\alpha\in\mathcal P_Q(a,g(\tau))$.
     - The sum $\sum_{t<\tau}(\omega_{g(t)}-\omega_{\alpha(t)})$ has at most $2h-2$ constrained levels, which contribute at most $4(h-1)$, and at most one free level $t=2h-2$, which contributes at most $2M$.
     - The reflection $(x,y)\mapsto(y,x)$ gives the second bracket.
     - The two indicators exclude each other since $2<2h$.
     - When $h$ is odd, level $0$ has even $s$, so neither indicator can equal $1$.
   - The added statements are also proved and correct.
     - The short-strip bound $8h-6$ for $2h\le L\le4h-5$. Both $g[2h-2,L]$ and $\alpha[2h-2,2h-1]\cdot g[2h-1,L]$ have $L-2h+2\le2h-3$ steps to $b'$.
     - The right-end bound through the inversion $T(x,y)=(-x,-y)$. The map sends level $t$ to $-t$ and $s$ to $-s$, reverses paths and preserves $Z$. The new starts are $\tilde a=Tb'$ and $\tilde a'=Tb$ with $s(\tilde a')=s(\tilde a)+2$. The indicators become $\mathbf 1_{\{s(b')=h\}}$ and $\mathbf 1_{\{s(b)=-h\}}$, and they vanish when $h$ is even and $L$ is odd.
   - The refutation of the old claim is kept as the "In particular" sentence of line 37 and as Section 6, item 3. As worded, the sentence "refuting any growth of order $(h-2)M$ in the strip for every $h\ge3$" is false at $h=4$: part 3(b) gives $Z_Q=2M=(h-2)M$ there (issue 2 below).
2. **Issue 2 (major), Theorem 3, part 1: repaired as asked.**
   - Lines 29 to 31 now assume $e_x=\{x_1,x_2\}\in E$ and $e_y=\{y_1,y_2\}\in E$, and that every pair in $\{x_1,x_2\}\times\{y_1,y_2\}$ is connected in $(V,E\setminus\{e_x,e_y\})$. These are the hypotheses of `FPP` Result 80, Lemma 3: two distinguished edges $aa'$ and $bb'$, and finite terminal distances after their deletion.
   - The note's $Q_G$ is $-Q$ for the $Q$ of (UF81). This does not matter, because only $|Q_G|$ enters.
   - The representation (UF89) uses only nonnegative edge lengths, so it applies to half-Gaussian weights. I checked its edge-addition step: adding an edge of length $Y$ at $\{y_1,y_2\}$ replaces $(u,v)$ by $(\min(u,v+Y),\min(v,u+Y))$. I relied on the FPP check for the cited algebra (SW7) to (SW10), which I did not open.
   - `(SC17)` is correct. The nine endpoint inequalities listed at line 100 are exactly the conditions for the intersection of the three intervals to have length greater than $z$. They remain strictly positive after $(x,y)\mapsto(x-z/2,y-z/2)$. The exponent expands as $-(x'^2+y'^2)/2-z(x'+y')/2-z^2/4$, with $x'+y'>|m|$.
   - The four-cycle counterexample is kept, at lines 31 and 102, and is correct: $Q_G=T(p,q)+T(x_2,y_2)-T(p,y_2)-T(x_2,q)>1.8+1.8-1.1-1.1$.
3. **Issue 3 (major), Theorem 3, part 2: repaired as asked.** The repair has three parts, all correct.
   - The threshold now takes values in $[-\infty,\infty)$, with the conventions $\Phi(-\infty)=0$ and $-\infty-z/2=-\infty$.
   - It is now defined by $R_0=\max(\{p_b:p_b>p_{b'}\}\cup\{q_{b'}:q_{b'}>q_b\})$.
   - The four cases of `(SC18)` give $\{Z_{N+2,k}>0\}=\{\omega_{u_0}<R_0\}$ and $Z_{N+2,k}\le2(R_0-\omega_{u_0})_+$. On $\{-\infty<R_0\le0\}$, integrating the Mills ratio bound $\phi(t)/(1-\Phi(t))>t$ over $[a_0,a_0+u]$ gives `(SC7)`.
4. **Issue 4 (minor): repaired as asked.**
   - The false integral identity is replaced by $\max(A,C+x)=C+x+(A-C-x)_+$. Applied to the four passage times it gives the first form of `(SC18)`, and the second form follows from $p_{b'}\le p_b$ and $q_b\le q_{b'}$.
   - Line 106 now names the parallel pairs.
   - For $k=1$, $b'=(1,N+1)$ is unreachable from $(2,0)$, so $A_{b'}=p_{b'}=-\infty$. The other seven passage times are finite for $1\le k\le N-1$; I checked each reachability.
5. **Issue 5 (major), Theorem 3, part 3 on $\mathbb Z^2$: repaired as asked.**
   - $r$ is now an integer with $0\le r\le n-2$.
   - The proof at line 116 is complete. For $v\in R_n$ the distances to $\{a,a'\}$ and to $\{b,b'\}$ are $t-1$ and $2n+1-t$. Hence $|I|=2(n-r)-1$.
   - On a path in $\mathcal P(a,b')$, the gap between the last visit to $y=0$ and the first visit to $y=n+1$ has at least $n$ levels and meets $I$ in at least $n-r$ levels. The path along $y=0$ and then $x=n$ attains $-M$.
   - The conclusion is the exact value $Z=4(n-r)M$ with $\omega_v=0$ in the balls. This is stronger than the old claim.
6. **Issue 6 (major), Section 6 and the scope of RO-14: repaired as asked in the note; RO-14 itself is not yet repaired.**
   - Item 1, line 123, states the proved scope: `(SC5)` for deterministic $\eta$. With $\Delta>20(h+1)$ it gives $m\ge\frac{400}{3C_2}h(h+1)^2$ for $h\ge2$, since $\lfloor h/2\rfloor\ge h/3$ there. The item labels the general claim heuristic and says that random or event-dependent maps and buffer losses $o(h)$ are not excluded.
   - Item 2, line 124, defines $\mu_{h,m}$ and is labelled heuristic.
   - Item 3, line 125, is new and needs a precision repair (issue 3 below).
   - RO-14 in `RULED-OUT.md` at `091281f` still contains the false clause "`Thm 3(3)` constructs $|\omega_v|\le1$ within radius $2h-3$ of terminals with $Z_Q\ge4(h-2)M$", and states the first clause without its scope. Only the coordinator may edit that file; the corrections file flags it. Issue 8 below gives replacement text.
7. **Issue 7 (major), attribution in Section 3: repaired, but one statement in the repair is wrong.**
   - Line 43 now states four things. Theorem 1, part 1 is standard. Theorem 3, part 1 is a half-Gaussian variant of `FPP` Result 80, Lemma 3, (UF87) to (UF89); I checked that locator. The window of Result 76 is $5e^{2\cdot10^7}(h+1)^8$, from (PA2) and (PA3); I checked that too. The gain from $8$ to $3$ comes from the median comparison and the off-path change of measure.
   - The wrong part is the list of features "specific to the directed setting". It includes "simultaneous passage of all crossing geodesics through a single common vertex rather than pairwise intersection alone", and the same sentence describes the cited FPP notes as giving "pairwise crossing intersection".
   - The second cited note, `Cubic-Strip-Coalescence-For-Continuous-And-Mixed-Laws-Dot-20261206.md`, Section 1, claims "a single vertex common to all crossing geodesics when $\nu$ is atomless". That note builds on `Cubic-Strip-Common-Geodesic-Segment-And-Profile-Coupling-Dot-20261206.md`, Section 1, which upgrades the exponential pairwise window to one vertex common to every crossing.
   - Issue 1 below gives the repair.
   - The worker also put the record of these notes in the body, although N3 asked for it in `STATUS.md` or `RESULTS.md` (issue 6 below).
8. **Issue 8 (minor), Step 1: repaired as asked.** Line 56 has $s(b)\le s(b')$ and requires all four pairs to be reachable. Line 54 proves reachability whenever $|s(v)-s(u)|\le t_1-t_0$. Line 7 adds the convention $L=-\infty$.
9. **Issue 9 (minor), `(SC11)`: repaired as asked.** I checked the values $0.07376$ at $h=1$, $0.06762$ at $h=2$, and $f_1(3)+f_2(3)=0.05557$, and that $H^2/h>h+2$. The ratio bounds are $5e^{-9/4}=0.527$ and $\frac54e^{-1}$.
10. **Issue 10 (minor), `(SC12)`: repaired as asked.** The ratio bounds are $6e^{-11/4}=0.384$ and $\frac32e^{-7/4}=0.261$, and the value at $h=1$ is $0.12956$.
11. **Issue 11 (minor), `(SC15)`: repaired as asked.** The bound is $4e^{-9/2}=0.0444<1/2$ at $h=1$, with ratio at most $6e^{-9/4}=0.632$. The analogous perturbed cap bound at line 92 is also correct: $8e^{-11/2}=0.0327\le2$.
12. **Issue 12 (minor), placement of slabs: repaired as asked.** Steps 2 and 3 are stated for every starting level $t_0$. Line 85 adds the restriction argument: a sub-slab contains every vertex of $Q$ on its levels, so restrictions of crossing geodesics are crossing geodesics. Step 4 applies both to $S_{[2h+1,L],h}$.
13. **Issue 13 (minor), positive association: repaired by N3's second option.** Line 76 proves the inequality by induction for $[0,1]$-valued nondecreasing functions of independent real coordinates. The proof is correct. The final consequence $\mathbb P(A\cap B^c)\ge\mathbb P(A)\mathbb P(B^c)$ follows from $\mathbb P(A^c\cap B)\ge\mathbb P(A^c)\mathbb P(B)$ by one line of algebra that the note leaves out. Harris (1960) and Esary–Proschan–Walkup (1967) are cited without locators, for attribution only.
14. **Issue 14 (minor), scope of the perturbed law: repaired differently and correctly.** The worker extended Theorem 1 to every $\varepsilon\ge0$ and every variance proxy $\sigma_V\ge0$ instead of restricting the summaries. The new proof is checked in full under Claim 3, Steps 2 to 4. The summary in `RESULTS.md`, line 66, still says $\varepsilon\in[0,1]$ (issue 8 below).
15. **Issue 15 (minor), wording and citations: repaired as asked.**
    - Line 16 now reads "the crossing geodesics of $Q$ have no common vertex".
    - Line 9 cites Martin 2004, Section 2 and Seppäläinen 2009, Chapter 1, Section 1.1, and both locators match the sources.
    - Martin 2006 has been removed.
    - Every part of Theorem 3 is now proved, so the label "(proved)" is justified.

### Claim 2. Theorem 3 as now stated: accepted after the minor repair of issue 2.

Every part is proved at lines 100 to 116, with the hypotheses and quantifiers stated in lines 27 to 39.

- **Part 1 (proved).** For every finite graph and four distinct vertices with the two distinguished edges and the connectivity hypothesis, almost surely, for every $z\ge0$, `(SC6)` holds; `(SC17)` is stronger by the factor $e^{-z|m|/2}$.
  - Known result: `FPP` Result 80, Lemma 3, (UF87), proves the exponential version with the factor $e^{-z}$ ("Checked" in FPP `README.md`, line 210). The half-Gaussian version is the same representation (UF89) integrated against the half-normal density. I know no published locator for it.
- **Part 2 (proved).** For every $N\ge2$ and $1\le k\le N-1$, with i.i.d. $\mathcal N(0,1)$ weights, the statements of lines 32 and 33 hold.
  - $A_w,B_w,C_w$ are $\mathcal F^{-u_0}$-measurable, since no path from $(2,0)$ or $(0,2)$ visits $(1,1)$.
  - The crossing inequality is applied to the level-$2$ starts $(2,0)$ with $s=-2$ and $(1,1)$ with $s=0$, and to $(1,1)$ and $(0,2)$ with $s=2$. Both have the right orientation.
  - The tie characterization uses Theorem 1, part 1 on $\mathbb Z^2$.
  - Known result: none found. It is an elementary decomposition of $Z$ through the common successor $u_0$.
- **Part 3(a) (proved).** The quantifiers are $h\ge3$, $L\ge2h$, $s(a')=s(a)+2$, $s(b)<s(b')$ and $M\ge1$. The bound uses only the constraint near $\{a,a'\}$; the short-strip and right-end clauses add the constraint near $\{b,b'\}$, and the right-end clause adds $s(b')=s(b)+2$. All are correct; see Claim 1, entry 1.
  - The phrase "graph distance" may be read in $\mathbb Z^2$ or in $Q$. Either reading works, because the proof uses only prefixes and suffixes of paths in $Q$.
- **Part 3(b) (proved).** The quantifiers are $h\ge4$ even, $L\ge4h-4$ even, $M>0$, and terminals $s(a)=-h$, $s(a')=-h+2$, $s(b)=h-2$, $s(b')=h$. Then $J=[2h-2,L-2h+2]$ has $K=L-4h+5\ge1$ levels.
  - Every crossing has weight at most $KM$. A crossing with one $-M$ vertex in $J$ has weight at most $(K-2)M$.
  - The three explicit paths give $L_Q(a,b)=L_Q(a',b')=L_Q(a',b)=KM$.
  - Every path in $\mathcal P_Q(a,b')$ has $s\le h-2$ at level $2h-2$ and $s\ge-h+2$ at level $L-2h+2$. If it avoided $[-h+2,h-2]$ on $J$, parity would put it at $-h$ and then at $h$, which is impossible for $K=1$ and forces a transverse crossing inside $J$ for $K\ge2$.
  - The explicit path attains $(K-2)M$, so $Z_Q=2M$.
  - The constrained vertices have $t\le2h-3$ or $t\ge L-2h+3$, so they lie outside $J$.
  - Together with the short-strip clause of 3(a), this shows that the threshold $L\le4h-5$ is sharp for even $L$, and that the coefficient $2$ of $M$ in `(SC20)` is attained.
- **Part 3(c) (proved).** See Claim 1, entry 5.
- **Known results for part 3.** None found. Parts 3(a) to 3(c) are deterministic statements about four passage times.

### Claim 3. The other changed lines: in scope and correct, with the minor issues 4 to 7 below.

Every changed line lies in the scope of the corrections file except lines 47 and 49 (Section 4), which that file does not list. Their changes are the locator "in `FPP` Result 76", the removal of the undefined $\mu_m$, the starting level $t_0$, "positive association", and the mention of the perturbed scaling. They follow from issues 7, 12, 13 and 14, and they describe the proof correctly. The one exception is the account of Result 76 in line 47 (issue 5 below).

The new proof of the general perturbed case, lines 5, 14 to 20, 71 to 73, 81, 87 and 92, was checked in full.

- **Weight law.** The marginal law is continuous, since $\omega^0_v$ has a density and is independent of $V_v$. This gives $\Omega_{\mathrm{uniq}}$ and the atomless median.
- **Moment generating function.** For $|t|\le\theta_\varepsilon=1/(2S_\varepsilon)\le1/2$ we have $-t-\log(1-t)\le t^2/(2(1-|t|))\le t^2$. Hence $\mathbb E e^{t\widetilde\omega^\varepsilon_v}\le e^{(1+\varepsilon^2\sigma_V^2/2)t^2}\le e^{\frac32S_\varepsilon^2t^2}$, because $\frac32S_\varepsilon^2\ge1+\frac12\varepsilon^2\sigma_V^2$.
- **Chernoff exponents.** $2h\cdot\frac32S_\varepsilon^2\theta_\varepsilon^2=\frac34h$, with thresholds $\theta_\varepsilon\cdot7S_\varepsilon H=\frac72H$ and $\theta_\varepsilon\cdot5S_\varepsilon H=\frac52H$. On $K_{\mathrm{left}}$, $(2h+1)\cdot\frac38\le\frac34H$.
- **Core length and scaling.** With $m=\lceil60025S_\varepsilon^2\rceil hH^2$ and $\eta=245S_\varepsilon H/m$:
  - $\eta\le245/(60025S_\varepsilon hH)\le1/490$ and $mh\eta^2\le1$;
  - the scaled loss is $\eta m/5=49S_\varepsilon H>2K_0=48S_\varepsilon H$;
  - $m\ge240100$, and $\mathbb P(\mathcal G^c)\le\frac H2(e^{0.6}/2)^m$, which is below $10^{-9700}$ at $m=240100$, $H=2$, and decreases in $m$ faster than $H\le\sqrt m$ grows.
- **Likelihood ratio.** The second moment is $\lambda^2/(2\lambda-1)=(1-\eta^2)^{-1}$ for $\lambda=1/(1-\eta)$. Then $\log(1-\eta^2)\ge-\eta^2/(1-\eta^2)$ gives $0.2499\,e^{-1/(1-0.0021^2)}=0.09193$.
- **Level counts.** $4h<60025H^2\le\lceil60025S_\varepsilon^2\rceil H^2$, and $(1-0.034)^{21}=0.48364$.
- **Tails of the cap.** $\mathbb P(D_{\mathrm{left}}>28S_\varepsilon H+z)\le4e^{-z/(8S_\varepsilon)}$ and $\mathbb ED_{\mathrm{left}}\le28S_\varepsilon H+32S_\varepsilon\le60S_\varepsilon H$.
- **Special case.** For $\varepsilon\le1$ and $\sigma_V\le1$, $S_\varepsilon=1$ and every old constant is recovered.
- **Hypotheses.** The monotonicity used for positive association needs $\varepsilon\ge0$, which is assumed. This covers the testbed of `AGENTS.md`: every fixed $\varepsilon>0$, with bounded $V$ by Hoeffding's lemma or Gaussian $V$.

Other changed lines checked: the definitions of lines 7 and 9; Step 1 (lines 54 to 60); the Gaussian level count $m+4h\le307H^3$ at line 85. Proposition 2 and Step 5 are unchanged and were not rechecked beyond report N3.

### Claim 4. The document as a whole.

- **Claims that stand.**
  - Theorem 1, parts 1 to 3, proved. This covers Gaussian weights and perturbed exponential weights for every $\varepsilon\ge0$ and $\sigma_V\ge0$, with $W_h^\varepsilon=21\lceil60025S_\varepsilon^2\rceil H^3$. Accepted.
  - Proposition 2, proved. Accepted by N3, unchanged.
  - Theorem 3, parts 1, 2 and 3(a) to 3(c), proved. Accepted after the minor repair of issue 2.
  - Section 6. `(SC19)` is an open statement, and the expectation at $a=3/2$ is marked as such. Item 1 is proved within the Step 3 scheme and heuristic beyond it. Item 2 is heuristic. Item 3 is proved, after the precision repair of issue 3.
- **Issues remaining.** One major, on attribution (issue 1), and minor issues 2 to 7, all in the note. Issue 8 is in the shared files, for the coordinator.
- **The baseline of `AGENTS.md`.** No claim of the note goes strictly beyond the baseline.
  - A strip coalescence window, a conditional tail at one vertex, and bounds on terminal domination are not among the main targets. None of them gives an unconditional variance power saving, a polynomial shape modulus, sublinear power wandering, a power-law diagonal variance lower bound, or a coalescence exponent above $1/2$, and the note claims no such consequence.
  - Against the registered first-passage results the window exponent drops from $8$ to $3$. The untracked FPP notes of 2026-12-06 claim exponent $3$, and a common vertex, for undirected first-passage percolation by the same architecture.
  - The note no longer overstates novelty. It also no longer says which parts are new or that the results are auxiliary, which `writing-style.md`, Section 1, item 3 asks for (issue 4 below).
- **arXiv:2611.33433v1.** The note neither cites nor uses it, so no claim depends on that version 1 preprint.

## Issues

1. **Major. Section 3, line 43: wrong attribution of the common vertex.** The sentence lists "simultaneous passage of all crossing geodesics through a single common vertex rather than pairwise intersection alone" as specific to the directed setting, and calls the FPP notes a "cubic window ... for pairwise crossing intersection". The cited `Cubic-Strip-Coalescence-For-Continuous-And-Mixed-Laws-Dot-20261206.md`, Section 1, claims a single vertex common to all crossing geodesics for atomless laws. `Cubic-Strip-Common-Geodesic-Segment-And-Profile-Coupling-Dot-20261206.md`, Section 1, claims the same for exponential weights, with a proof that does not use planarity. **Repair:** replace "a cubic window $O((h+1)^3)$ for pairwise crossing intersection in undirected first-passage percolation is also obtained" with "a cubic window $O((h+1)^3)$ in undirected first-passage percolation, for pairwise intersection and, for atomless laws, for a single vertex common to all crossing geodesics, is also claimed". Delete "simultaneous passage of all crossing geodesics through a single common vertex rather than pairwise intersection alone," from the directed-specific list. That list then reads: "the absence of vertical seams, explicit numerical prefactors ..., and applicability to signed vertex weights including Gaussian weights". Optionally add that in the directed strip the common vertex follows from Step 1 in one paragraph.
2. **Minor. Theorem 3, part 3(a), line 37: a false gloss.** "refuting any growth of order $(h-2)M$ in the strip for every $h\ge3$" is false at $h=4$ when "order" is read at fixed $h$, because part 3(b) gives $Z_Q=2M=(h-2)M$. **Repair:** replace the sentence with "In particular, $Z_Q(a,a';b,b')\le8(h-1)$ for every $M\ge1$ when $h$ is odd, and $Z_Q(a,a';b,b')\le8(h-1)+2M$ when $h$ is even; hence $Z_Q(a,a';b,b')<4(h-2)M$ for every $h\ge3$ and every $M>4(h-1)/(2h-5)$." The last inequality follows from $4(h-2)M-2M-8(h-1)=(4h-10)M-8(h-1)$.
3. **Minor. Section 6, item 3, line 125: hypotheses missing from the summary.** The bounded cases need hypotheses that the item does not state. The odd-$h$ case needs only $s(a')=s(a)+2$ and the constraint near $\{a,a'\}$. The case "$L$ odd" with $h$ even needs $s(b')=s(b)+2$ and the constraint near $\{b,b'\}$. The case $2h\le L\le4h-5$ needs the constraint near $\{b,b'\}$. The value $2M$ is attained only for the terminals $s(a)=-h$, $s(a')=-h+2$, $s(b)=h-2$, $s(b')=h$. **Repair:** after "with adjacent ordered terminals" insert "$s(a')=s(a)+2$ and $s(b')=s(b)+2$, and $|\omega_v|\le1$ within graph distance $2h-3$ of $\{a,a',b,b'\}$". After "$Z_Q=2M$" insert "for $s(a)=-h$ and $s(b')=h$". In "Exact dichotomy", line 43, the same scope applies.
4. **Minor. Section 3, line 43: novelty and baseline not stated.**
   - The section no longer says which parts are new, nor that the results are auxiliary with respect to `AGENTS.md`. **Repair:** add "Theorem 1, parts 2 and 3, and Theorem 3, parts 2 and 3, are new as stated for directed last-passage percolation as far as we know. None of the results is among the main targets of `AGENTS.md`: they give no variance bound, wandering exponent or coalescence exponent."
   - In the same line, "matches the uniform Gaussian shift of Step 3 up to a factor of at most $3$" holds only for $h\ge2$, since `(SC5)` is $0$ at $h=1$. **Repair:** add "for $h\ge2$".
5. **Minor. Section 4, line 47: account of Result 76.** The note says Result 76 needed $(h+1)^8$ "because paths could backtrack arbitrarily" and because of "global Gaussian fluctuations of order $\sqrt{Nm}/N$". Result 76 handles backtracking at no cost: `polynomial-rectangle-7.md`, Section 3, says its slab segments "are chronologically disjoint, even when $p$ backtracks". Its fluctuation bound is a variance bound with Chebyshev's inequality, not a Gaussian one. The exponent comes from $N_H=\lceil AH^4\rceil$ and $L_H=N_H^2$ in (PA2). **Repair:** replace the causal list with "In `FPP` Result 76 the window is $L_H=N_H^2$ with $N_H=\lceil e^{10^7}H^4\rceil$ (PA2). The comparison of slab crossings with the deterministic slab mean costs the Chebyshev loss $64000H^3/N$ in (PA16) and needs $\sqrt{N/H}\ge64H\log N$ in (PA13), and the window consists of $N$ slabs of length $N$." No proof depends on this paragraph.
6. **Minor. Section 3, line 43: the FPP notes are not in any commit.** The cited FPP notes are untracked files in the working tree of the local FPP copy at HEAD `638aa7ea7`. They are not in any commit, so a reader of either repository cannot check the locator. N3's repair asked for this record in `STATUS.md` or `RESULTS.md`. **Repair:** after "which are unrefereed and outside the `FPP` results registry" add "and are untracked files in the working copy of the FPP repository, not committed as of 2026-12-07", or move the record as N3 asked.
7. **Minor. Lines 124 and 5, 116: notation and style.** In line 124, $\Gamma_Q(a_-,b_-)$ should be $\Gamma_{Q_1}(a_-,b_-)$, the slab that contains $C^\circ$. Several new sentences explain in parentheses, against `writing-style.md`, Section 5: line 5, "(in particular $|V_v|\le1$ with $\sigma_V=1$)", and line 116, "(giving $\|v-a\|_1=t-1$)". **Repair:** rewrite each as a clause.
8. **For the coordinator. `RULED-OUT.md`, RO-14, and `RESULTS.md`, line 66.**
   - **RO-14, ruled-out claim:** "Within the scheme of Step 3 of `strip-coalescence-lpp.md`, a deterministic off-path shift that lowers every crossing of $C^\circ\setminus p_0$ by $\Delta>20(h+1)$ at Cameron–Martin cost at most $C_2$ allows a core length $m<\frac{400}{3C_2}h(h+1)^2$; or, on $\mathbb Z^2$, the weights within graph distance $r$ of the terminals bound $Z(a,a';b,b')$ independently of $M$."
   - **RO-14, control:** "`(SC5)`, `Prop 2`: $\|\eta\|_2^2\ge\lfloor h/2\rfloor\Delta^2/m$, so $m\ge\frac{400}{3C_2}h(h+1)^2$ for $h\ge2$. `Thm 3(3c)`: for $n\ge3$ and $0\le r\le n-2$, $\omega_v=0$ within radius $r$, $|\omega_v|\le M$, and $Z=4(n-r)M$."
   - **RO-14, what remains open:** "Random or event-dependent transformations, buffer losses $o(h)$, and transversal curvature. Whether every curvature-free scheme needs $\Delta\gtrsim h$ is heuristic. In the strip with adjacent terminals and radius $2h-3$, terminal weights dominate up to $2M$: $Z_Q\le8(h-1)+2M$ (`Thm 3(3a)`), $Z_Q\le8(h-1)$ for odd $h$, and $Z_Q=2M$ is attained for even $h\ge4$ and even $L\ge4h-4$ (`Thm 3(3b)`)."
   - **`RESULTS.md`, line 66:** delete "(matching the off-path Cameron–Martin lower bound `RO-14`)". Replace "$\varepsilon\in[0,1]$" by "every $\varepsilon\ge0$ and every subgaussian $V$, with $W_h^\varepsilon=21\lceil60025S_\varepsilon^2\rceil(h+1)^3$". State the half-Gaussian tail under the two-distinguished-edge hypotheses of Theorem 3, part 1.

## What remains open or unchecked

- Esary–Proschan–Walkup (1967) and Harris (1960) were not obtained. No step depends on them, since Step 3 proves the inequality it uses.
- I did not referee the untracked FPP notes of 2026-12-06. I read the window note in full and parts of the two others, and use them only for attribution. They are hand proofs outside the FPP registry.
- For `FPP` Result 80, Lemma 3, I checked the edge-addition step and relied on the FPP check for the algebra (SW7) to (SW10) of `switching.md`, which I did not open.
- Proposition 2 and Step 5 are unchanged since `780aace` and were not rechecked here.
- The largest value of $Z_Q$ in the strip for even $h$, between $2M$ and $8(h-1)+2M$, is open. Local search found $2M+10$ for $h=4$ (numerical).
- The literature search was one web search, so I cannot exclude that a polynomial strip coalescence window for directed last-passage percolation with general weights is known.

Referee report complete.
