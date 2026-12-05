# Check of `astra_plan_kpz_threshold.md` (2026-12-05)

This file records a line-by-line check of every statement the plan labels proved, and of every reference it cites. Claude did the check, and Claude had requested the plan. This is not an independent referee report in the sense of `AGENTS.md`, rule 5. Nothing in the plan becomes refereed because of it.

Conventions are those of the plan: $T_n$ runs from $0$ to $(n,n)$ with both endpoint weights included, and $g=\lim T_n/n$.

## Arguments

| Plan statement | Verdict | Remarks |
|---|---|---|
| A. Supercritical atom at the top: $T_n\le 2n+1$, so shape-centered Tracy-Widom fails, and the Busemann variance is bounded | Correct | The Tracy-Widom part is elementary and holds only for the centering $ng$. The Busemann part is [GRS16, Theorems 3.4 and 3.5, (3.13)], which assume $\omega_x\le1$, $p_c<\mathbb P(\omega_0=1)<1$ and assumption (2.1) there, including a lower bound $\omega_x\ge c$. Bernoulli weights are a special case. |
| A. $\mathbb E[(\omega^+)^{5+\eta}]<\infty\Rightarrow\mathbb E[(\omega^+)^5]<\infty\Rightarrow s^5\bar F(s)\to0$, with the log-tail examples separating them | Correct | $s^5\bar F(s)\le\mathbb E[\omega^5;\omega>s]$. For $\bar F(s)\sim cs^{-5}(\log s)^{-\gamma}$, $\int5s^4\bar F(s)\,ds<\infty$ exactly when $\gamma>1$. |
| B. Exceedance count in a deterministic tube of $N\sim vn^{5/3}$ sites | Correct | Binomial count. A fixed quantile of the tube maximum is of order $n^{5/(3\alpha)}$, which is $n^{(5-\alpha)/(3\alpha)}$ in units of $n^{1/3}$, and $n^{-1/18}$ at $\alpha=6$. |
| B. Whole-square rare event: $\mathbb E[(T_n-m_n)_+^r]\ge c\,n^{r+2-\alpha}$ for Pareto($\alpha$), $\alpha>2$, centering $m_n=\mathbb ET_n$ or $ng$ | Correct | It needs $\mathbb ET_n\le Cn$ and $g\le C$. These follow from [Mar04, Lemma 3.5(i), (3.7) and (iii), (3.9)], since $\int_0^\infty\bar F(s)^{1/2}ds<\infty$ for $\alpha>2$. One interior weight above $2Cn$ forces $T_n-m_n\ge Cn$, and that event has probability at least $c\,n^{2-\alpha}$. |
| B. $\operatorname{Var}T_n\ge c\,n^{4-\alpha}$ for $2<\alpha<10/3$ | Correct | Take $r=2$ and $m_n=\mathbb ET_n$, and use $\operatorname{Var}T_n\ge\mathbb E[(T_n-\mathbb ET_n)_+^2]$. |
| B. Pareto($21/4$): $\mathbb E[((T_n-ng)/n^{1/3})_+^5]\ge c\,n^{1/12}$ | Correct | Take $r=5$: $5+2-21/4-5/3=1/12$. Weak convergence to Tracy-Widom is not excluded. |
| B. Through-site bound: $\mathbb P(T_n>m_n-b_n+u)\ge p_0^2\lambda/(1+\lambda)$, $\lambda=N\bar F(u)$ | Correct | $G_v$ omits $\omega_v$, so it is independent of $\omega_v$. The count $X$ of good exceedances has $\mathbb EX\ge p_0\lambda$, and $\mathbb EX^2$ is at most the second moment of a binomial, which is at most $\lambda+\lambda^2$. Then $\mathbb P(X\ge1)\ge(\mathbb EX)^2/\mathbb EX^2$. |
| B. For Pareto($\alpha$), $(T_n-ng)/n^r$ is not tight for $0<r<1/(\alpha-1)$; in particular shape-centered one-point KPZ scaling fails for $2<\alpha<4$ | Correct | Tightness of the whole sequence gives the lower bound for both squares, of side lengths between about $n/3$ and $2n/3$, with probability at least $3/4$ each. The squares are disjoint, so $p_0=9/16$. Then $\lambda\asymp n^{1+r-\alpha r}\to\infty$ exactly when $r<1/(\alpha-1)$. $g<\infty$ uses [Mar04] as above. |
| B. Airy$_2$ profile convergence, tangent-centered and locally uniform, implies $s^5\bar F(s)\to0$ | Correct as an implication | Two remarks. The hypothesis is used for legs of every length between about $n/3$ and $2n/3$ and every offset up to $n^{2/3}$, which is what locally uniform convergence for the whole sequence gives. The two legs, to $v-e_1$ and from $v+e_1$, lie in disjoint column ranges, so they are independent. The right-tail input is the Tracy-Widom GUE tail [DV11, Theorem 1]. The argument says nothing about the diagonal marginal alone, as the plan states. |
| B. Clipping under localization: $\mathbb P(T_n\ne T_n^{\le t})\le\mathbb P(\Gamma_n\not\subset D_{n,A})+|D_{n,A}|\bar F(t)$ | Correct, conditional on tightness of $W_n/n^{2/3}$ | Under $s^5\bar F\to0$ the choice $t=\varepsilon_nn^{1/3}$ with $\varepsilon_n\downarrow0$ slowly works. The whole-square version needs $\alpha>6$. |
| B. Research target for Pareto(4.5), $\operatorname{Var}T_n\ge cn^{20/27}$ | Arithmetic correct; labeled heuristic | It is conditional on the through-site lower bound, which is open. |

No error was found in the arguments.

## References

Each reference was opened on arXiv. Where the locator is marked checked, the statement was read in the PDF text.

| Plan citation | Exists | Locator | Remarks |
|---|---|---|---|
| [Mar04] Martin, arXiv:math/0301055v4, Ann. Probab. 32 (2004) | Yes | Lemma 3.5, (3.7) to (3.9): checked | $\mathbb ET(z)\le c\|z\|\int_0^\infty(1-F(s))^{1/d}ds$ |
| [GRS16] Georgiou, Rassoul-Agha, Seppäläinen, arXiv:1510.00859v2, PTRF | Yes | Theorems 3.3 to 3.5, (3.12), (3.13): checked | Hypotheses as in the first table. $\psi$ has an exponential moment, stated in the paragraph before Theorem 3.5. |
| [GRS14] Georgiou, Rassoul-Agha, Seppäläinen, arXiv:1404.7786v4 (27 Nov 2026) | Yes | Theorem 2.10 (a) to (c) and Remark 2.11: checked | At $p_1=p_c$, $g_{pp}(\xi)=1$ only at $\xi=(1/2,1/2)$, and $g_{pp}$ is differentiable there. The critical case is new in v4, an arXiv revision of 27 Nov 2026; its refereeing status is unknown. This is used by `codex-universality/REPORT.md`, not by the plan. |
| [LY14] Lee and Yin, arXiv:1206.2251v2 | Yes | Theorem 1.2, (1.4), and Remark 1.3: checked | Remark 1.4: the proof is written for the real symmetric case with $k=1$. |
| [DV11] Dumaz and Virág, arXiv:1102.4818v1 | Yes | Theorem 1, (6): checked | $\mathbb P(\mathrm{TW}_\beta>a)=a^{-3\beta/4}\exp(-\tfrac23\beta a^{3/2}+O(\sqrt{\ln a}))$ |
| Gueudré, Le Doussal, Bouchaud, Rosso, arXiv:1411.1242v1 | Yes | Section II, (6) and (7): checked earlier | Flory exponents |
| Ganguly, Ginsburg, Nam, arXiv:2411.08018 (v3 latest) | Yes | (1.3) in v1: checked | The paper is "Last passage percolation in hierarchical environments". (1.3) is the Flory heuristic, not a theorem. |
| Hambly and Martin, arXiv:math/0604189 | Yes | Abstract only | The abstract says tail index $\alpha<2$, including $\alpha=0$, so the plan's "$0<\alpha<2$" is narrower than the paper. |
| Berger and Torri, arXiv:1802.03355 | Yes | Abstract only | Weak-coupling scaling limits for $\alpha\in(0,2)$. The arXiv year is 2018; "2019" in the plan was not checked against a journal. |
| Janjigian, Rassoul-Agha, Seppäläinen, arXiv:2611.33433v1 | Yes | Abstract only, Theorem 2.1 not read | Moment of order above $4$ on the positive part and above $1$ on the negative part, matching the plan. |
| Busani, Seppäläinen, Sorensen, arXiv:2310.09284 (v4 latest; v3 cited) | Yes | Theorem 2.3 in v3: summary only, not read verbatim | Marginal Brownian convergence is one of the hypotheses. |

## What this changes elsewhere

- **Nothing in our use of the plan changes.** `kpz_threshold_numerics.md` uses only the Airy-profile implication, the through-site bound, the one-point non-tightness for $r<1/(\alpha-1)$, the Pareto(5.25) fifth-moment bound and the clipping statement. All of these check out above.
- **The one-point statement at $\alpha=5$ stays conditional** on the two-leg lower bound, as written in Section 5 of the note.
- **The $p=p_c$ construction** in `codex-universality/REPORT.md`, Section B, is not part of the plan and is not covered by this check. Its identification of the diagonal Busemann function at $p=p_c$ uses [GRS16, Theorem 3.1] together with [GRS14, v4]. An independent referee has since accepted it after minor repairs ([checks/2026-12-05-numerics-pc-construction-referee.md](../../checks/2026-12-05-numerics-pc-construction-referee.md)).
