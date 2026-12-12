# Delta check of the report on power-law lower bounds for the Busemann variance, after the repairs to referees D1 and D2

## What was checked

I read every file at commit `91b8305` with `git show 91b8305:<path>`. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`. I read `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`; the reports of referee D1, `checks/2026-12-06-power-variance-part-1-referee.md`, and referee D2, `checks/2026-12-06-power-variance-part-2-referee.md`, in full; both sections of `N/power-variance/corrections-2026-12-06.txt`; and the report `N/power-variance/REPORT.md`, here called the report, which has 349 lines at both `6013e99` and `91b8305`. Line numbers below refer to the report at `91b8305`. From the background report `N/brownian-limit/REPORT.md` I read lines 11 to 15, which define $G'$ and state (BL2); line 33, which states (BL5); and lines 120 to 133, Step 1 of the proof of its Theorem 1, which derives (BL13).

I compared the two commits with `git diff 6013e99 91b8305 -- N/power-variance/REPORT.md N/sources.md` and with a word-level comparison of each changed line. The report changes on lines 3, 5, 17, 19, 23, 25, 26, 36, 40, 47, 49, 57, 63, 71, 73, 75, 89, 93, 113, 115, 135, 141, 142, 152, 157, 163, 179, 180, 184, 186, 187, 189, 191, 195, 197, 204, 208, 210, 212, 214, 218, 222, 224, 239, 241, 243, 244, 248, 251, 257, 258, 262, 267, 271, 275, 277, 281, 283, 287, 302, 335, 341 and 349. Every one of these changes is the repair of an issue of D1 or D2, as listed below; I found no change that answers no issue. In `N/sources.md` the rows for `geodesics.pdf`, `bates_chatterjee.pdf`, `adh_50years.pdf`, `landscape.pdf` and `peligrad_utev.pdf` gain locators, and rows for `durieu_0804.1848.pdf` and `alexander_1101.1549.pdf` are added; these rows list locators and make no claim, and of them the report relies on the Alexander row and on the new locator of `adh_50years.pdf`, Section 3.4.2, which I checked. Of the unchanged text I reread lines 13 to 15, (PV1); line 28, (PV3); lines 139 to 156, the statement of Theorem 2; line 199; line 235; and all of Section 5, lines 237 to 302.

Sources opened, all from `N/sources/`, with page numbers of the PDF as printed: Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, pp. 59 to 62 and 80 to 81; Bates and Chatterjee, `arXiv:1810.03656v5`, pp. 3, 4, 6 and 7; Martin, `arXiv:math/0301055v4`, pp. 4 and 5; Janjigian, Rassoul-Agha and Seppäläinen, `arXiv:2611.33433v1`, pp. 5 and 6; Alexander, `arXiv:1101.1549v3`, p. 2; Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1510.00859v2`, p. 15; Peligrad and Utev, `arXiv:math/0406606v2`, pp. 1 to 3 and 6. Boucheron, Lugosi and Massart is not in `N/sources/`; I read the published version, Electron. J. Probab. 14 (2009), paper 64, pp. 1884 to 1899, from `~/.cache/lpp-referee-sources/blm2009/`, a copy already there that I did not download myself. I ran no computations; I checked every constant below by hand.

## Repairs

### Referee D1

1. Made as asked. Line 157 is D1's text verbatim; line 3 adds that the exponent $1/4$ is the Newman and Piza exponent for passage times at directions of curvature; and line 5 now says that the report runs the Newman and Piza curvature-and-perturbation mechanism along the leftmost cocycle geodesic. On p. 81 of `arXiv:1511.03262v2`, Theorem 4.11 gives $\xi_x\le3/4$ and $\chi_x\ge1/8$ at a direction of curvature $x$, and Remark 4.12 says that at least one direction of curvature exists; Definition 3.5 of `arXiv:1810.03656v5` is on p. 6. The attribution is now correct.

2. Made as asked. The name "directions of curvature" replaces the coined name on lines 3, 5, 17, 19, 26 and 89; the sentence D1 asked for is on line 23 verbatim; and line 47 says that the existence of one direction of curvature is Remark 4.12, while uncountability and accumulation at the axes are proved here. The phrase "global lower quadratic contact" remains on lines 239 and 251, where it names the property of the function of Theorem 4(2) at $1/2$ and not the set; that use is correct.

3. Made differently but correctly. Line 26 carries the text of D2's issue 14, which supersedes D1's suggested wording and says more precisely what is shown: $\mathcal E_{\mathrm{curv}}(f)$ is Lebesgue-null for the function of Theorem 4(3), which is not shown to be a shape function, and whether $\mathcal E_{\mathrm{curv}}(F)$ can be Lebesgue-null for a law is open. The entry for issue 3 in the corrections file still quotes D1's wording, so it does not describe the text at `91b8305`; the report is right and the corrections file is out of date.

4. Made as asked, line 49. I checked the new derivation: by concavity $f'(u)\ge(f(2u)-f(u))/u$, and Martin's (2.8) on p. 5 gives $f(u)=m_0+2\sigma_0\sqrt u+o(\sqrt u)$, so the bound $2(\sqrt2-1)\sigma_0u^{-1/2}+o(u^{-1/2})$ follows; p. 15 of `arXiv:1510.00859v2` has Lemma 4.1 with $\gamma'(0+)=\infty$, deduced from Martin's Theorem 2.4.

5. Made as asked on lines 3, 25, 93, 141 and 341, and on line 71, where property (S2) is replaced by monotonicity of $G'$ in the endpoint and Martin, Proposition 2.1(i), p. 4, which I checked. Two places outside D1's sections still say otherwise: line 199 cites property (S2) of the preprint in part 1 of Lemma 4.1, and the header of Theorem 3 on line 216 says that the existence of $B^{\xi_*}$ relies on the preprint; see remaining issues 3 and 4.

6. Made as asked. Line 36 puts $B_0:=M_0/(1-t_*)$, and line 63 notes $g(\rho_*,1)\le M_0(\rho_*+1)=B_0$, which holds because $g(x)\le M_0|x|_1$ and $\rho_*+1=1/(1-t_*)$. Then $\Phi(m)\ge-B_0m$ still holds, and $A_0$, $c_A$, $C_1$, $C_2$, $m_1$, $C_W$, $N_*$, $C_3$ and $C_4$ depend only on $(M_0,t_*,R)$, as stated.

7. Made as asked. The threshold is $m_1(M_0,t_*,R)$ on lines 40, 71, 113, 115 and 341, and no use of $m_0$ as a threshold remains.

8. Made as asked, line 73.

9. Made as asked, by D1's second option. Lines 47 and 57 attribute both tails of (PV4) to Boucheron, Lugosi and Massart, Theorem 1, pp. 1886 to 1887, and keep the proof as a remark; "is new here" is gone. In the published version, Theorem 1 is stated on pp. 1886 to 1887; for a weakly $(0,L)$-self-bounding $Z$ with $0\le Z-Z_i\le1$, which holds for $Z=G_{0,x}/M_0$ with $Z_i$ the value at $\omega_i=0$, it gives $\log\mathbb Ee^{\lambda(Z-\mathbb EZ)}\le L\lambda^2/2$ for every $\lambda\ge0$ and $\mathbb P(Z\le\mathbb EZ-t)\le\exp(-t^2/(2(L+t/6)))$ for $0<t\le\mathbb EZ$, so the attribution is right. Line 47 marks the paper as "not checked directly"; that is the author's statement about the author's own reading and is not an error.

10. Made as asked, line 47, with locators added. Section 3.5.3, "Alexander's method", begins on p. 59 of `arXiv:1511.03262v2`, and Definition 3.28 and Theorem 3.30 are on p. 61; equation (1.1) of `arXiv:1101.1549v3` is on p. 2. Line 3 now says "adapting `../brownian-limit/REPORT.md`, Lemma 2.2(3), and Alexander's method".

11. Made as asked, line 163, verbatim. I checked it: along $n=M_N\ge3$ one has $n^{1/4}\le\delta_1^{1/4}N^{1/8}(\log(4N))^{1/8}$ and $(\log n)^{-1/4}\le1$, which gives the ratio $c_1\delta_1^{-1/4}N^{1/8}(\log(4N))^{13/8}$; in the other case the ratio at $n=N$ is at least $c_3(\log N/\log(4N))^{1/4}$, which tends to $c_3$.

12. Made as asked. "Sharp" is gone from line 142 and from the statement of Theorem 4(4) on line 267, and the title on line 152 is now "Variance forcing on a window of scales from one small-variance scale", which claims nothing beyond (PV15).

13. Made as asked, line 349, verbatim.

14. Made as asked, line 26, verbatim.

15. Made as asked, line 135, verbatim. I checked the case $w_0\nmid N$: $N\ge qw_0+1$ and $W<w_0+1$ give $2N/W>2(qw_0+1)/(w_0+1)$, and $2(qw_0+1)\ge(q+1)(w_0+1)$ is equivalent to $(q-1)(w_0-1)\ge0$.

16. Made as asked. Line 47 reads "pp. 3 to 4 and 17 to 19", and the clause on line 75 is deleted. Lemma 2.4 of `arXiv:1810.03656v5` is on p. 3 and Lemma 2.5 on p. 4.

### Referee D2

1. Made as asked. Part 1 of Lemma 4.1, line 187, is restricted to the cone $\min(a,b)\ge\max(\tau n,4n^{2/3}(\log_2(2n))^{1/3})$ with $\tau\in(0,1/2]$, and (PV16) on line 189 has the constant $(11+6/\tau)M_0$. I rederived Step 1 on lines 204 to 212. Since $m\le n^{2/3}(\log_2(2n))^{1/3}\le\min(a,b)/4$, one has $u_1=a-m\ge\frac34a\ge\frac34\tau n$ and $u_2>b-2m\ge\frac12b\ge\frac12\tau n$. For a supergradient $p$ of $g$ at $u$, homogeneity gives $p\cdot u=g(u)\le M_0|u|_1$ and concavity gives $p\cdot y\ge g(y)$ for $y\ge0$, so $p_i\ge g(e_i)=m_0\ge0$, $p_1\le\frac43M_0/\tau$ and $p_2\le2M_0/\tau$; with $|(a,b)-u|_1<3m$ this gives $0\le g(a,b)-g(u)<6M_0m/\tau$. With $\frac12n^{2/3}\ell^{1/3}<m\le n^{2/3}\ell^{1/3}$ and $\ell=\log_2(2n)$, the second term $8M_0\sqrt{\log2}\,n\,m^{-1/2}\sqrt{\log_2(2m)}$ is at most $8\sqrt{2\log2}\,M_0n^{2/3}\ell^{1/3}$, and $1+8\sqrt{2\log2}<10.42<11$. So (PV16) holds as stated. One intermediate claim on line 204, "$m\le\tau n/4$", which comes from D2's own repair text, is false in general, although nothing needs it; see remaining issue 2. I checked every use of part 1. Step 2 on line 214 applies (PV16) at $(k_i,m-1)$ with $\tau:=\min(s,1-s)/2$; since $|k_i-\rho m|\le L+1$ with $L=o(m)$, the ratio $\min(k_i,m-1)/(k_i+m-1)$ tends to $\min(s,1-s)>\tau$, and $4n^{2/3}(\log_2(2n))^{1/3}=o(n)$, so the cone condition holds for all large $L$. Theorem 3(3), line 235, uses part 1 only through Lemma 4.1(2) at $\xi_*$. Lines 3, 184 and 341 now say "away from the axes". No other line uses (PV16).

2. Made as asked, line 214. The supergradient at $(k_i,m-1)$ gives $g(k_i,m)-g(k_i,m-1)\le p_2\le M_0(k_i+m-1)/(m-1)$, which is at most $M_0(\rho+2)$ for large $m$ because $k_i\le\rho m+L+1$ and $L=o(m)$.

3. Made as asked, lines 191, 197 and 214. In the background report, lines 120 to 133, (BL13) is obtained from (BL5) of Lemma 2.1, evaluated at $K^*\in\{k_*,k_*+L\}$, and from $\mathbb E[\widetilde V_m]=\mathbb E[\widetilde S_m(k_*)]=0$; nothing else is used, so it holds for every $m\ge2$ and every integer $L\ge1$ under the hypotheses of Lemma 2.1, which Lemma 4.1(2) now states. The constant is $C_\alpha(F,\xi,\Lambda,r_0)$.

4. Made as asked. D2's derivation of (BL9) with $\alpha=1$ is on line 214 verbatim, with $\Lambda=|f''(s)|/2+1$ and $r_0=\min(\rho/2,h_0)$; "unconditionally" is replaced by the stated reliance on lines 3, 184 and 195; and the proof and the statement both say "Lebesgue's theorem on monotone functions".

5. Made as asked, lines 180 and 218. The conclusion, that the case $\beta\in(1,2]$ is nonvacuous only for $\beta\le7/4$, is right, but the sentence on line 180 attributes to Theorem 2(1) an inequality with the constant $c_3$ that Theorem 2(1) gives only with a smaller constant; see remaining issue 5.

6. Made as asked. "Strictly weaker" is gone from lines 3 and 179, and line 224 carries D2's sentences verbatim. Theorem 1.1 of `arXiv:math/0406606v2`, stated on pp. 1 to 2, gives $\lim_n\mathbb ES_n^2/n=\sigma^2$ under (H1), so (H1) implies (U1) with $\beta=1$. No other comparison between (U1), (U2), (U3) and (H1), (H2) remains in the report.

7. Made as asked, line 222, verbatim, with the addition "yielding every $\delta\in(0,1/12)$", which is what Theorem 3(3) gives at $\alpha=1$. At a density point $t_*$ of $A$ on whose neighbourhood $-f''=\mathbf 1_A$, one has $f(t_*)+f'(t_*)h-f(t_*+h)=h^2/2+o(h^2)$, which gives (U3) with $\alpha=1$ and, with concavity, global lower quadratic contact.

8. Made as asked, line 275, verbatim. Line 244 now assumes $\alpha>0$ in place of $\alpha>1/5$. This strengthens the statement of part 1, and the proof supports it: $\mathbb E[\mathcal M^{(\xi)}_{m,\kappa,r_0}]\ge\mathbb E[G_{(0,0),(k_*,m-1)}]-g(k_*,m)-\Delta_m(k_*)$ and $0\le\Delta_m(k_*)\le\mu_2/\rho$, so (PV19) follows for every $\alpha>0$. The scope on line 248 keeps $\alpha>1/5$ for Route 1, as D2 asked.

9. Made as asked. Line 239 says "we expect, but do not prove, that the arguments of Newman and Piza transfer"; the header on line 243 excepts the heuristic comparison; line 248 labels the comparison "Heuristically" and no longer treats $\chi\ge1/8$ as an upper bound on a gain; the penalty bound carries the condition $r\ge\sqrt{Cm}$ with $C:=4R\max_{m\ge1}\Delta(z_m)$; and line 241 defines Route 1 with the threshold $1/5$ from `../h2-only/REPORT.md`, Theorem 2(3). I checked the penalty bound: with $\Delta(z):=\mu\cdot z-g(z)$, the deficit equals $\Delta(z_m+rv)+\Delta(z_m-rv)-2\Delta(z_m)$ for $v=e_1-e_2$, and (PV3) with $(1-t_*)(1+\rho_*)=1$ gives $\Delta(z_m+rv)+\Delta(z_m-rv)\ge r^2/(Rm)$. The symbol $\Delta(z_m)$, which the repair takes from D2's report, is never defined in the report, and the bound needs an upper limit on $r$; see remaining issue 1.

10. Made as asked, line 277, verbatim, and (PV20) on line 251 has the constant $6$. I checked it: on the $k$-th smoothing interval $\phi$ is convex with slope at most $s_{k-1}\le2x_{k-1}$ and $\phi_0\le2x_{k-1}\theta$ there, so $\phi(\theta)\le2x_{k-1}(\theta+\eta_k)\le4x_{k-1}\theta$, since $\eta_k\le x_k/2\le\theta$; and $x_{k-1}=x_k^{1/M}\le(2\theta)^{1/M}\le\sqrt2\,\theta^{1/M}$ because $M>2$. Off the smoothing intervals $\phi=\phi_0\le2\theta^{1+1/M}$.

11. Made as asked. Line 241 defines Route 2; the scope of part 2 on line 257 is D2's statement, including that the function of part 2 has finite $f'(0)$; "or cone-exit" is gone; and lines 5 and 239 now describe the same, narrower obstruction. Line 239 says the chain exists "even when combined with $C^{1,\alpha}$ upper contact for $\alpha\in(0,1/2)$", which (PV20) gives by taking $M:=1/\alpha>2$. The phrase "$J$ of order $(\log_2n)^{1+\log_{M/2}2}$" on line 257, also from D2's text, claims a lower bound on $J$ that is not proved; see remaining issue 10.

12. Made as asked, line 281, verbatim, and the display on line 283 is updated to match. Since $\log_2(1/h_k)=r+1+2^{k+1}\ge2^{k+1}$, one has $2^{-k}\ge2/\log_2(1/h_k)$, and the display gives (PV22) after division by $(2h_k)^{1+\alpha}$.

13. Made as asked. The scope on line 262 reads "two-sided bounds $c_-\sqrt t\le f(t)-f(0)\le c_+\sqrt t$ of Martin's order" and "at any point of $\mathcal E_{\mathrm{curv}}(f)$", the title on line 258 uses $\mathcal E_{\mathrm{curv}}(f)$, and line 3 says "two-sided $\sqrt t$ bounds".

14. Made as asked, line 26, verbatim.

15. Made as asked. "Mixing" and "ergodic" are gone from the statement on line 267, the verdict paragraph on line 3, the scope on line 271, the figure text on line 335 and the first sentence of Step 4 on line 287, where the false claim of $L_k$-dependence is deleted. I checked every property that the new statement lists. Strict stationarity of each $Z^{(k)}$ holds through the map $(U_k,\Theta_k)\mapsto((U_k+1)\bmod L_k,\Theta'_k)$, with $\Theta'_k$ shifted by one block on $\{U_k=L_k-1\}$, which preserves the joint law and leaves each cosine unchanged because $N_k$ divides $L_k$; the components are independent, so $I^{\mathrm{res}}$ is strictly stationary. The bounds $\sum_kw_k<1/8$ and $\sum_m\frac2{16}2^{-m/2}=\frac{\sqrt2+1}8<0.31$ give $I^{\mathrm{res}}_j\in(1/2,3/2)$, and each component has mean zero. For $t\ge L_k$, the indices $0$ and $t$ lie in different blocks, so $\mathbb E[Z^{(k)}_0Z^{(k)}_t\mid U_k]=0$; and $D^{(m)}_0$, $D^{(m)}_t$ are independent for $t>2^m$; summing these gives $\operatorname{Cov}(I^{\mathrm{res}}_0,I^{\mathrm{res}}_t)\to0$ and hence $\operatorname{Var}(S_n)/n^2\to0$, through a step the text leaves out, see remaining issue 8. The exact formula $\operatorname{Var}(S_n(W))=\frac q{128}+\frac n{128\cdot2^q}$ holds, and $q+n2^{-q}\in[\log_2n,\log_2n+1]$ because $x\le2^x\le1+x$ on $[0,1]$; with independence of $Y$ and $W$ this gives $\operatorname{Var}(S_n(I^{\mathrm{res}}))\ge\frac1{128}\log_2n$ for every $n\ge2$. (PV24) and the bound on $\operatorname{Var}(S_{N_r}(Y))$ are unchanged and correct. For (PV13), on $[N_{r-1},N_{r-1}^{3/2}]$ one has $M_N\le N_{r-1}/4$ for large $r$, so term $r-1$ gives $\operatorname{Var}(S_{M_N})\ge cM_N^2/N_{r-2}^2$, of order $N\log(4N)/(\log_2\log_2N)^2$; on $(N_r/4,N_r)$ term $r$ gives the same order; on $(N_{r-1}^{3/2},N_r/4]$ term $r$ gives $\operatorname{Var}(S_N)\ge\frac1{8\pi^2}N^{2/3}$. So (PV13) holds for all large $N$ with every $\delta_1>0$ and every $c_3>0$. (PV15) is unchanged and correct, as D2 found. The scope sentence on line 271 lists exactly these properties, with $\operatorname{Var}(S_n)/n^2\to0$ added, and does not claim mixing or ergodicity of $I^{\mathrm{res}}$. Its next sentence, D2's text with "or ergodicity" added, says that the obstruction does not block arguments that use ergodicity; whether $I^{\mathrm{res}}$ is ergodic is not known, so that clause asserts more than is shown; see remaining issue 7. The claim that the Busemann increments are mixing is correct: by line 26, $B^{\xi_*}$ is a limit of passage-time differences on an event of probability one, so $I_j=I_0\circ T_{e_1}^j$ is a factor of the i.i.d. field under $T_{e_1}$, which is mixing, and a factor of a mixing system is mixing and hence ergodic. The sums $S_n(I^{\mathrm{res}})$ are not defined in the report; see remaining issue 6.

16. Made as asked, by both of D2's options: "full" is deleted on line 3, and (PV14) is stated on line 267 and proved on line 302. I checked the proof. For independent $X$ and $Y$ with $\mathbb EY=0$, conditioning on $X$ and Jensen's inequality give $\mathbb E|X+Y|\ge\mathbb E|X|$. On $\{U_k+m\le L_k\}$, which has probability at least $1/2$ for $m\le N_k/4$, one has $S_m(Z^{(k)})=A\cos\psi$ with $\psi$ uniform and $A=\sin(\pi m/N_k)/\sin(\pi/N_k)\ge\frac{2\sqrt2}\pi m$, so $\mathbb E|S_m(Z^{(k)})|\ge\frac12\cdot\frac2\pi\cdot\frac{2\sqrt2}\pi m$, and multiplying by $w_k=1/(4N_{k-1})$ gives $\frac{\sqrt2}{2\pi^2}m/N_{k-1}$. On $[N_{r-1},N_{r-1}^{3/2}]$, $\lfloor N^{111/200}\rfloor\le N_{r-1}^{333/400}\le N_{r-1}/4$ because $N_{r-1}\ge2^{16}$, so term $r-1$ gives order $N^{111/200}/\log_2\log_2N$; on $(N_r/4,N_r)$ term $r$ gives the same order; on $(N_{r-1}^{3/2},N_r/4]$, $\mathbb E|S_N|\ge\frac{\sqrt2}{2\pi^2}N^{1/3}$. All three exceed $c_5N^{11/100}$ for large $N$, for every $c_5>0$. The argument needs $S_m$ to be the centred sum; see remaining issue 6.

17. Made as asked, line 349, verbatim, with the covariance sentence. The sentence is right: if $\operatorname{Cov}(I_0,I_k)\le0$ for all $k\ge k_0$, then $\operatorname{Var}(S_n)\le n\operatorname{Var}(I_0)+2n\sum_{k<k_0}|\operatorname{Cov}(I_0,I_k)|$, which is (U1) with $\beta=1$. The added claims, that Lemma 4.1(2) gives the second estimate of (PV25) with every $\beta<1/5$ at almost every direction and that a nonzero absolutely continuous part of $-df'$ gives some $t_*\in\mathcal E_{\mathrm{curv}}(F)$ satisfying (U3) with $\alpha=1$, are correct: (PV17) at $\alpha=1$ has exponent $4/5$, and at a point where $f'$ is differentiable with $f''<0$ the local quadratic bound and concavity give global lower quadratic contact.

18. Made as asked. Line 3 no longer says "isolating every remaining barrier", and the fifth item of Section 7 now points at the supergradient comparison on line 208. Line 3 still says that the obstructions "establish the exact scopes"; see remaining issue 9.

## Verdicts

### Referee D1's claims

1. Theorem 1, part 1. Accepted. The repairs of D1's issues 2, 4, 5 and 14 and of D2's issue 14 are made.

2. Theorem 1, part 2. Accepted. The inequality is now attributed to Boucheron, Lugosi and Massart, Theorem 1, which gives it.

3. Theorem 1, part 3, with its constants. Accepted. With $B_0=M_0/(1-t_*)$ every constant depends only on $(M_0,t_*,R)$, and the attribution to the background report and Alexander's method is made.

4. Theorem 1, part 4. Accepted.

5. Lemma 3.1. Accepted.

6. Theorem 2, part 1. Accepted. The source of the exponent and the mechanism is now stated, and the $\limsup$ deduction is written out and correct.

7. Theorem 2, part 2. Accepted.

8. Theorem 2, part 3. Accepted.

9. Novelty of claims 1 to 8. Accepted. Each attribution D1 asked for is made.

10. The verdict paragraph, the paragraph after it, Section 7 and Section 8, as far as they concern Sections 1 to 3. Accepted.

### Referee D2's claims

1. Lemma 4.1, part 1. Accepted after the repairs in remaining issues 2 and 3. The restricted statement and its constant are correct; the false intermediate claim of issue 2 is not used, and issue 3 concerns only the citation behind the label "unconditionally".

2. Lemma 4.1, part 2. Accepted.

3. Theorem 3, part 1. Accepted after the repair in remaining issue 5, which changes one constant in a remark and nothing in the proof.

4. Theorem 3, part 2. Accepted.

5. Theorem 3, part 3, and the implication from (U3) to (U2). Accepted. The header of Theorem 3 should be brought in line with those of Theorems 1 and 2, see remaining issue 4.

6. The comparison of (U1), (U2), (U3) with (H1) and (H2). Accepted. The unproved claims are removed, and the one implication stated, from (H1) to (U1) with $\beta=1$, holds by Theorem 1.1 of Peligrad and Utev.

7. Theorem 4, part 1. Accepted after the repair in remaining issue 1.

8. Theorem 4, part 2. Accepted after the repair in remaining issue 10.

9. Theorem 4, part 3. Accepted.

10. Theorem 4, part 4. Accepted after the repairs in remaining issues 6, 7 and 8. Every property the statement lists is proved, the false claims of $L_k$-dependence, mixing and ergodicity are gone, and the scope lists no property the process is not shown to have; the clause on ergodicity in the sentence after the scope claims more than is known.

11. Whether (PV25) and the other hypotheses of Theorem 3 are open. Accepted. Section 8 now says that the second estimate of (PV25) holds at almost every direction and that what is open is (PV25) at a direction of $\mathcal E_{\mathrm{curv}}(F)$.

12. Novelty of claims 1 to 10. Accepted.

13. The verdict paragraph, the paragraph after it, Section 7 and Section 8. Accepted after the repair in remaining issue 9.

## Remaining issues

1. Minor. Lines 248 and 275. The symbol $\Delta(z_m)$ is not defined in the report; the report defines only $\Delta_m(k)$. Also, (PV3) applies at $z_m\pm r(e_1-e_2)$ only when both points lie in the quadrant with second coordinate at least $1$, so the penalty bound needs an upper limit on $r$, and the finiteness of $C$ is asserted without a reason. Repair: on line 248 replace "and $z_m:=\lfloor m\xi_*\rfloor$, putting $C:=4R\max_{m\ge1}\Delta(z_m)<\infty$, for every $r\ge\sqrt{Cm}$" by "and $z_m:=\lfloor m\xi_*\rfloor=:(a_m,b_m)$, writing $\Delta(z):=\mu_1z_1+\mu_2z_2-g(z)$ for $z\in\mathbb R_{\ge0}^2$, so that $\Delta_m(k)=\Delta(k,m)$, and putting $C:=4R\max_{m\ge1}\Delta(z_m)$, for every integer $r$ with $\sqrt{Cm}\le r\le\min(a_m,b_m-1)$"; on line 275 add after the definition of $C$: "which is finite because $g$ is differentiable at $\xi_*$ with $\nabla g(\xi_*)=\mu$ and $|z_m-m\xi_*|_\infty<1$, so $\Delta(z_m)=m\Delta(\xi_*+(z_m-m\xi_*)/m)\to0$".

2. Minor. Line 204, Step 1 of the proof of Lemma 4.1. The claim "$m\le\tau n/4$" is false in general. For example, with $\tau=1/100$ and $a=b=5\cdot10^5$, the hypothesis of part 1 holds, since $n^{2/3}(\log_2(2n))^{1/3}<2.76\cdot10^4$, and the proof's choice is $m=2^{14}=16384$, while $\tau n/4=2500$. The two bounds on line 208 that the claim was meant to give follow from $\min(a,b)\ge4m$, which the proof also states. Repair: on line 204 delete "$m\le\tau n/4$,"; on line 208 replace "$u_1=a-m\ge\frac{3}{4}\tau n$, $u_2>b-2m\ge\frac{1}{2}\tau n$" by "$u_1=a-m\ge\frac34a\ge\frac34\tau n$, $u_2>b-2m\ge\frac12b\ge\frac12\tau n$".

3. Minor. Line 199, unchanged by the repairs. Part 1 of Lemma 4.1 is labelled "Proved unconditionally" on line 186, but the step "$h_j(t)\to f(t)$ pointwise by `arXiv:2611.33433v1`, property (S2), and bounded weights" cites the preprint. D1's issue 5 removed the same citation from line 71, and the same replacement works here. Repair: replace "by `arXiv:2611.33433v1`, property (S2), and bounded weights" by "because $h_j(t)\le f(t)$, since $\phi_m(k)\le g(k,m-k)$ by (BL2) and $x\mapsto g(x,m-x)$ is concave, and $\liminf_jh_j(t)\ge f(t)$ by monotonicity of $G'$ in the endpoint for nonnegative weights and Martin, `arXiv:math/0301055v4`, Proposition 2.1(i), p. 4".

4. Minor. Line 216, header of Theorem 3. It says "with existence of $B^{\xi_*}$ relying on `arXiv:2611.33433v1`", while the headers of Theorem 1, Lemma 3.1 and Theorem 2, repaired after D1's issue 5, say that for fixed $t_*\in\mathcal E_{\mathrm{curv}}(F)$ the existence of $B^{\xi_*}$ comes from `arXiv:1510.00859v2`, Theorem 3.1(i). Repair, together with issue 3: replace "proved, with existence of $B^{\xi_*}$ relying on `arXiv:2611.33433v1`, Theorem 2.1, version 1 preprint of 24 November 2026." by "proved for each fixed $t_*\in\mathcal E_{\mathrm{curv}}(F)$ without `arXiv:2611.33433v1`, since $\xi_*\in\mathcal E$ and `arXiv:1510.00859v2`, Theorem 3.1(i), gives $B^{\xi_*}$; nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ rests on the version 1 preprint `arXiv:2611.33433v1`, Theorem 2.1, posted on 24 November 2026, without which the statement may be vacuous."

5. Minor. Line 180. "Theorem 2(1) gives $\operatorname{Var}(S_n)\ge c_3n^{1/4}(\log n)^{-1/4}$ for infinitely many $n$" does not follow: Theorem 2(1) gives $\limsup_n\operatorname{Var}(S_n)/(n^{1/4}(\log n)^{-1/4})\ge c_3$, and in the second alternative of its proof the bound at $n=N$ carries $(\log(4N))^{-1/4}$, not $(\log N)^{-1/4}$. The conclusion $\beta\le7/4$ is unaffected. Repair: replace "$\ge c_3n^{1/4}(\log n)^{-1/4}$" by "$\ge\frac{c_3}2n^{1/4}(\log n)^{-1/4}$".

6. Minor. Lines 263 to 267 and 302. The sums $S_n(I^{\mathrm{res}})$, $S_n(Y)$, $S_n(W)$ and $S_n(Z^{(k)})$ are not defined. The proof of (PV14) on line 302 treats them as centred sums, and for the uncentred sum (PV14) would hold trivially, since $\sum_{j<m}I^{\mathrm{res}}_j>m/2$. Also, the statement on line 267 quantifies $\delta_1$ in (PV13) but not $c_3$, while for (PV14) it says "for every $c_5>0$"; the proof gives (PV13) for every $c_3>0$. Repair: at the end of the definitions on line 266 add "For a stationary sequence $X$ with $\mathbb E|X_0|<\infty$ put $S_n(X):=\sum_{j=0}^{n-1}(X_j-\mathbb EX_0)$, as in (PV1)."; on line 267 replace "for every fixed $\delta_1>0$ and all large $N$" by "for every fixed $\delta_1>0$ and $c_3>0$ and all large $N$".

7. Minor. Line 271, the sentence after the scope of Theorem 4(4). "The obstruction does not block arguments that use mixing or ergodicity" asserts that $I^{\mathrm{res}}$ is neither mixing nor ergodic. The report proves neither: D2's issue 15 proves that $I^{\mathrm{res}}$ is not mixing, and whether it is ergodic is not known. If it were ergodic, the same process would also block arguments that use ergodicity. Repair: replace "The obstruction does not block arguments that use mixing or ergodicity:" by "The process $I^{\mathrm{res}}$ is not shown to be mixing or ergodic, so Theorem 4(4) makes no claim about arguments that also use mixing or ergodicity, which are available here:".

8. Minor. Line 287, Step 4. The passage from the vanishing of each component's covariance at large lags to "$\operatorname{Cov}(I_0^{\mathrm{res}},I_t^{\mathrm{res}})\to0$ as $t\to\infty$ and hence $\operatorname{Var}(S_n(I^{\mathrm{res}}))/n^2\to0$" omits two steps: for every $t$ infinitely many components still contribute, and the last implication needs Cesàro averaging. Both are short. Repair: replace "so $\operatorname{Cov}(I_0^{\mathrm{res}},I_t^{\mathrm{res}})\to0$ as $t\to\infty$ and hence" by "so $|\operatorname{Cov}(I_0^{\mathrm{res}},I_t^{\mathrm{res}})|\le\sum_{k:L_k>t}w_k^2+\sum_{m:2^m\ge t}\frac{2^{-m}}{128}\to0$ as $t\to\infty$, the tails of two convergent series, and hence, since $\operatorname{Var}(S_n)\le n\sum_{|t|<n}|\operatorname{Cov}(I^{\mathrm{res}}_0,I^{\mathrm{res}}_t)|$,".

9. Minor. Line 3 and line 241, text that predates the repairs. Line 3 says that the four obstructions "establish the exact scopes of" Route 1 and the rest, and line 241 says that they identify "the exact barrier" in each. No theorem proves that any scope or barrier is exact; each part of Theorem 4 proves one obstruction with the scope stated after it, and `writing-style.md` asks for no vague evaluation. Repair: on line 3 replace "four explicit obstructions establish the exact scopes of" by "four explicit obstructions, with the scopes stated after each part of Theorem 4, concern"; on line 241 replace "identifying the exact barrier in" by "concerning".

10. Minor. Line 257. "where $m_J=n2^J$ with $J$ of order $(\log_2n)^{1+\log_{M/2}2}$" claims a lower bound on $J$ as well as an upper bound, but Step 2, line 279, proves only $J\le C'_M(\log_2n)^{1+\log_{M/2}2}$. The phrase comes from D2's repair text. Repair: replace "with $J$ of order $(\log_2n)^{1+\log_{M/2}2}$" by "with $J\le C'_M(\log_2n)^{1+\log_{M/2}2}$".

There are no fatal or major issues.

## What remains open or unchecked

I did not re-referee the lines that the diff from `6013e99` leaves unchanged beyond those listed in the first section; their acceptance rests on referees D1 and D2. I did not check Section 6, the numerical checks, apart from the figure text on line 335; I noticed that line 325 describes a numerical variant with $L_k=N_k^4$, while Theorem 4(4) uses $L_k=N_k^{10}$, and I did not check whether the experiment matches the construction.

I did not reread `N/REPORT.md`, Theorem 1.1. I read "Theorem 1.1's $\log n$ lower bound" in the scope of Theorem 4(4) as a bound $\operatorname{Var}(S_n)\ge c\log n$ for some $c>0$; the constant $\frac1{128}\log_2n$ of the construction is not matched to the constant of Theorem 1.1.

Whether $I^{\mathrm{res}}$ is ergodic is open, as D2 said. Whether (PV16) holds near the axes, where the proof gives nothing, is open. The literature searches behind the novelty of Theorem 4(4) and behind the openness of (PV25) at directions of $\mathcal E_{\mathrm{curv}}(F)$ are D2's, and I did not repeat them. The claim in Section 8 that $B^{\xi_*}(0,e_1)\in L^2(\mathbb P)$ is open for bounded non-integrable laws is unchanged and unchecked.

Referee report complete.
