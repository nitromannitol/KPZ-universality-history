# Linear lower bounds for the Busemann variance from one-sided decorrelation

Status, 2026-12-07: author's report, not refereed. Every statement carries its label. The task brief is `PROMPT.md`; the dated log, with every numerical prediction written before its test, is `log.md`.

## Verdict

We do not prove $\operatorname{Var}B^\xi(0,ne_1)\ge cn$ unconditionally for any non-integrable law, and $\sigma_B=0$ is not ruled out for any law with top mass below $p_c$. We prove instead that nondegeneracy, step 3 of the scheme of the addendum, follows from a decorrelation input of the type of step 2, and we state the exact input. Theorem 1, proved, is an elementary fact about stationary sequences: if adjacent blocks satisfy the one-sided bound $\operatorname{Cov}(S_m,S_{m+n}-S_m)\ge-A(m+n)^\gamma$ for all $m,n\ge1$ with some $\gamma<1$, then $\sigma^2:=\lim_n\operatorname{Var}S_n/n$ exists and $\sigma^2\ge(\operatorname{Var}S_L-\kappa_\gamma AL^\gamma)/L$ for every $L$, with $\kappa_\gamma:=2^\gamma/(1-2^{\gamma-1})$; so one scale $L_0$ with $\operatorname{Var}S_{L_0}>\kappa_\gamma AL_0^\gamma$ gives $\inf_{n\ge1}\operatorname{Var}S_n/n>0$. Theorem 2, conditional on that one-sided bound with $\gamma<1/4$ and on $I_0\in L^2$, gives $\inf_{n\ge1}\operatorname{Var}B^{\xi_*}(0,ne_1)/n>0$ at every direction of curvature $\xi_*$ of every nondegenerate bounded law with $\mathbb P(\omega_0=b)<p_c$, for instance $\mathrm{Unif}[0,1]$, because `R19` supplies the single scale; such directions exist by the version 1 preprint `arXiv:2611.33433v1` and are not explicit. Theorem 3, conditional on Gordin's condition that $\mathbb E[S_n\mid\sigma(I_j:j\le0)]$ converges in $L^2$, gives the Brownian limit $n^{-1/2}S_{\lfloor nt\rfloor}\Rightarrow\sigma_BW$ with $0<\sigma_B<\infty$ for every such law, $\mathrm{Unif}[0,1]$ included, at the explicit diagonal and at every direction of curvature; positivity comes from `R16` and needs no analogue of (H2). At a direction of curvature this is the answer "yes" of the primary goal conditional on Gordin's condition there; at the diagonal it is that answer up to the further open fact that the diagonal lies outside every flat edge of the shape of $\mathrm{Unif}[0,1]$ (Remark 3.0). Proposition 4, proved, shows that the exponent condition $\gamma<1/4$ of Theorem 2 cannot be relaxed using one-dimensional information alone, and that the logarithmic bound of `R16` combined with covariances of order $k^{-2}$, which the numerics of `R21` show, cannot decide $\sigma_B$. Numerically (Section 7), the adjacent-block covariance for $\mathrm{Unif}[0,1]$ at the diagonal is consistent with logarithmic growth, which is inside the hypothesis of Theorem 2 for every $\gamma>0$. The missing estimates are (NC$_\gamma$) for some $\gamma<1/4$ at a direction of curvature, or Gordin's condition at the diagonal; neither is proved for any non-integrable law, and Section 6 records why the known mechanisms do not give them.

## 1. Setting

We use the notation of `../power-variance/REPORT.md`, Section 1, and `../h2-only/REPORT.md`, Section 1. The weights $(\omega_z)_{z\in\mathbb Z^2}$ are i.i.d. with a nondegenerate law $F$ supported on $[a,b]$, $b=\operatorname{ess\,sup}\omega_0$, and $\mathbb P(\omega_0=b)<p_c$, where $p_c$ is the critical probability of oriented site percolation on $\mathbb Z^2$. For a direction $\xi$ in the relative interior of $U:=\{(t,1-t):t\in[0,1]\}$ at which the Busemann cocycle $B^\xi$ of Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1510.00859v2`, Theorem 3.1, is the almost sure Busemann limit, we put
$$
I_j:=B^\xi(je_1,(j+1)e_1),\qquad X_j:=I_j-\mu_1,\qquad S_n:=\sum_{j=0}^{n-1}X_j=B^\xi(0,ne_1)-n\mu_1,\qquad v(n):=\operatorname{Var}S_n\,,
$$
with $\mu_1:=\mathbb EI_0$. The sequence $(I_j)_{j\in\mathbb Z}$ is strictly stationary and ergodic under the shift $T_{e_1}$, as recalled in `../h2-only/REPORT.md`, Section 1, from `arXiv:1510.00859v2`, Theorem 3.1. At the diagonal $\xi=(1/2,1/2)$ the existence of $B^\xi$ as a Busemann limit uses `arXiv:2611.33433v1`, Theorem 2.1, a version 1 preprint, as in `../h2-only/REPORT.md`, Section 1. Whether $I_0\in L^2(\mathbb P)$ is not known for any non-integrable law (`../busemann-upper/REPORT.md`, Theorem 2(3), proves it conditionally); every statement below that involves variances assumes it.

For $\gamma\in[0,1)$ and $A\in[0,\infty)$ we consider the one-sided decorrelation condition of adjacent blocks
$$
\operatorname{Cov}\big(S_m,\,S_{m+n}-S_m\big)\ge-A\,(m+n)^\gamma\qquad\text{for all integers }m,n\ge1\,. \tag{NC$_\gamma$}
$$
By stationarity $S_{m+n}-S_m$ has the law of $S_n$, so $v(m+n)=v(m)+v(n)+2\operatorname{Cov}(S_m,S_{m+n}-S_m)$, and (NC$_\gamma$) is equivalent to the near-superadditivity
$$
v(m+n)\ge v(m)+v(n)-2A(m+n)^\gamma\qquad\text{for all integers }m,n\ge1\,. \tag{HL1}
$$
The case $m=n=L$ is the one-step identity of the addendum: $\sigma^2(2L)-\sigma^2(L)=\operatorname{Cov}(S_L,S_{2L}-S_L)/L$ with $\sigma^2(L):=v(L)/L$.

## 2. Theorem 1: one-sided decorrelation reduces nondegeneracy to one scale

**Theorem 1.** Proved. Let $v:\{0,1,2,\dots\}\to[0,\infty)$ with $v(0)=0$ satisfy (HL1) for some $A\ge0$ and $\gamma\in[0,1)$, and put $\kappa_\gamma:=2^\gamma/(1-2^{\gamma-1})$, so that $\kappa_0=2$ and $\kappa_{1/4}<2.94$. Then the following is true.

1. For every integer $L\ge1$ and every integer $k\ge0$, $v(2^kL)/(2^kL)\ge(v(L)-\kappa_\gamma AL^\gamma)/L$.
2. For all integers $n\ge L\ge1$ with $s_L:=v(L)-\kappa_\gamma AL^\gamma>0$,
$$
\frac{v(n)}{n}\ge\frac{s_L}{L}\Big(1-\frac{L}{n}\Big)-2A\,n^{\gamma-1}\big(\log_2(n/L)+1\big)\,. \tag{HL2}
$$
3. The limit $\sigma^2:=\lim_{n\to\infty}v(n)/n$ exists in $[0,\infty]$, and $\sigma^2\ge\sup_{L\ge1}(v(L)-\kappa_\gamma AL^\gamma)/L$. In particular $\sigma^2>0$ if and only if $v(L_0)>\kappa_\gamma AL_0^\gamma$ for some integer $L_0\ge1$, if and only if $\limsup_{L\to\infty}v(L)/L^\gamma>\kappa_\gamma A$.
4. If $v(n)=\operatorname{Var}S_n$ for the partial sums of a weakly stationary sequence in $L^2$ and $\sigma^2>0$, then $v(n)>0$ for every $n\ge1$, and hence $\inf_{n\ge1}v(n)/n>0$.

Where it comes from. Existence of the limit for nearly superadditive sequences with errors $\varphi(m+n)$, $\sum_n\varphi(n)/n^2<\infty$, is the theorem of de Bruijn and Erdős (Indag. Math. 1951 and 1952), which we did not check; we give the short dyadic proof because the explicit constant $\kappa_\gamma$ and the single-scale form in part 3 are what the application needs. The reformulation of (HL1) as a covariance condition and its use for Busemann increments are new.

Proof. Step 1, proved, gives part 1. Taking $m=n=r$ in (HL1) and dividing by $2r$ gives $v(2r)/(2r)\ge v(r)/r-2^\gamma Ar^{\gamma-1}$. Applying this with $r=2^jL$ for $j=0,\dots,k-1$ and summing,
$$
\frac{v(2^kL)}{2^kL}\ge\frac{v(L)}{L}-2^\gamma AL^{\gamma-1}\sum_{j\ge0}2^{j(\gamma-1)}=\frac{v(L)}{L}-\kappa_\gamma AL^{\gamma-1}\,.
$$
Step 2, proved, gives part 2. Let $q:=\lfloor n/L\rfloor\ge1$, $r:=n-qL\in[0,L)$, and write $q=\sum_{i=1}^t2^{k_i}$ in binary, so $t\le\log_2q+1$. Splitting $[0,n)$ into consecutive intervals of lengths $2^{k_1}L,\dots,2^{k_t}L$ and, if $r\ge1$, $r$, and merging them one at a time with (HL1), each merge of two pieces of total length at most $n$ costs at most $2An^\gamma$ and there are at most $t$ merges. With $v(r)\ge0$ and part 1, $v(n)\ge\sum_{i=1}^t2^{k_i}s_L-2Atn^\gamma=qs_L-2Atn^\gamma$. Since $q\ge n/L-1$ and $t\le\log_2(n/L)+1$, dividing by $n$ gives (HL2).
Step 3, proved, gives part 3. Let $\sigma_+:=\limsup_nv(n)/n$. If $\sigma_+=0$ the limit is $0$. Otherwise, for every finite $s<\sigma_+$ there are arbitrarily large $L$ with $v(L)/L>s$; for such $L$, (HL2) gives $\liminf_nv(n)/n\ge s_L/L>s-\kappa_\gamma AL^{\gamma-1}$, and letting $L\to\infty$ along them gives $\liminf_nv(n)/n\ge s$. Hence the limit exists, and (HL2) gives the lower bound. If $\sigma^2>0$, then $v(L)/L\to\sigma^2$ while $\kappa_\gamma AL^{\gamma-1}\to0$, so $v(L)>\kappa_\gamma AL^\gamma$ for large $L$; conversely such an $L_0$ gives $\sigma^2\ge s_{L_0}/L_0>0$. The last equivalence follows in the same way.
Step 4, proved, gives part 4. If $v(n_0)=0$ for some $n_0\ge1$, then $S_{n_0}$ is almost surely constant, and so is each block sum $S_{(i+1)n_0}-S_{in_0}$, which has the same variance; hence $v(kn_0)=0$ for every $k\ge1$, contradicting $v(kn_0)/(kn_0)\to\sigma^2>0$. So $v(n)>0$ for every $n$, and $\inf_nv(n)/n\ge\min(\min_{n<n_1}v(n)/n,\sigma^2/2)>0$ for $n_1$ with $v(n)/n\ge\sigma^2/2$ for $n\ge n_1$, or with $v(n)/n\ge1$ when $\sigma^2=\infty$. $\square$

Remark 1.1. Proved. In the scheme of the addendum, Theorem 1 is the statement that step 3 needs only a one-sided form of step 2 together with one scale. If step 2 is proved in the two-sided form $\lvert\operatorname{Cov}(S_m,S_{m+n}-S_m)\rvert\le A(m+n)^{1-\delta}$ with $\delta>0$, then by part 3 the missing single-scale estimate is exactly
$$
\sigma^2(L_0)=\frac{\operatorname{Var}S_{L_0}}{L_0}>\kappa_{1-\delta}\,A\,L_0^{-\delta}\qquad\text{for one integer }L_0\ge1\,, \tag{HL3}
$$
and then $\inf_n\operatorname{Var}S_n/n>0$ and, by part 3, $\sigma^2\ge\sigma^2(L_0)-\kappa_{1-\delta}AL_0^{-\delta}$. Here $\kappa_{1-\delta}=2^{1-\delta}/(1-2^{-\delta})\le2/(\delta\ln2)$.

## 3. Theorem 2: the linear bound at directions of curvature, conditional on (NC$_\gamma$) with $\gamma<1/4$

Following `../power-variance/REPORT.md`, Section 1, a direction of curvature is $\xi_*=(t_*,1-t_*)$ with $t_*\in(0,1)$ such that $f(t_*)+f'(t_*)h-f(t_*+h)\ge h^2/(2R)$ for some $R>0$ and every admissible $h$, where $f(t):=g(t,1-t)$; the set of such $t_*$ is $\mathcal E_{\mathrm{curv}}(F)$.

**Theorem 2.** Conditional on $I_0\in L^2(\mathbb P)$ and on (NC$_\gamma$) for some $\gamma\in[0,1/4)$ and $A<\infty$, at the direction $\xi_*$; otherwise proved. Nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ rests on the version 1 preprint `arXiv:2611.33433v1`, Theorem 2.1, without which the statement may be vacuous. Let $F$ be a nondegenerate law on $[a,b]$ with $\mathbb P(\omega_0=b)<p_c$, let $t_*\in\mathcal E_{\mathrm{curv}}(F)$ and $\xi_*:=(t_*,1-t_*)$, and let $I_j$, $S_n$ be defined at $\xi_*$. If $I_0\in L^2(\mathbb P)$ and (NC$_\gamma$) holds with $\gamma\in[0,1/4)$, then $\sigma^2:=\lim_n\operatorname{Var}B^{\xi_*}(0,ne_1)/n$ exists in $(0,\infty]$, and
$$
\inf_{n\ge1}\frac{\operatorname{Var}B^{\xi_*}(0,ne_1)}{n}>0\,. \tag{HL4}
$$

Where it comes from. The single scale is supplied by `../power-variance/REPORT.md`, Theorem 2(1), equation (PV13), which is `R19` and is REFEREED; the rest is Theorem 1.

Proof. Proved, given the hypotheses. By `../power-variance/REPORT.md`, Theorem 2(1), (PV13), there are $c_3>0$, $\delta_1>0$ and $N_1$ such that for every $N\ge N_1$, with $M_N:=\lfloor\delta_1\sqrt{N\log(4N)}\rfloor$, one has $\max(v(M_N),v(N))\ge c_3N^{1/4}(\log(4N))^{-1/4}$. For $N$ large, $1\le M_N\le N$, so there is $L_N\in\{M_N,N\}$ with $L_N\le N$, $L_N\ge M_N\to\infty$ and
$$
\frac{v(L_N)}{L_N^\gamma}\ge\frac{c_3N^{1/4}(\log(4N))^{-1/4}}{N^\gamma}=c_3N^{1/4-\gamma}(\log(4N))^{-1/4}\longrightarrow\infty\,.
$$
Hence $\limsup_Lv(L)/L^\gamma=\infty>\kappa_\gamma A$, and Theorem 1, parts 3 and 4, applied to $v(n)=\operatorname{Var}S_n$, which satisfies (HL1) by (NC$_\gamma$), gives $\sigma^2>0$ and (HL4). $\square$

Remark 2.1. Proved. If `R19` is replaced by any lower bound $\limsup_nv(n)/n^\beta>0$ with $\beta\in(0,1]$ at a direction $\xi$, the same proof gives (HL4) at $\xi$ under (NC$_\gamma$) with $\gamma<\beta$. By `../all-n-variance/REPORT.md`, Theorem 2, and `../shape-ac/REPORT.md`, Theorem 2(1), power laws with other exponents are available only under further hypotheses, and none exceeds $1/4$.

## 4. Theorem 3: the Brownian limit at the diagonal, conditional on Gordin's condition

Let $\mathcal H_k:=\sigma(I_j:j\le k)$ be the natural filtration of the increments. We say that **Gordin's condition** holds if $I_0\in L^2(\mathbb P)$ and
$$
\mathbb E\Big[\sum_{j=1}^nX_j\,\Big|\,\mathcal H_0\Big]\ \text{converges in }L^2(\mathbb P)\text{ as }n\to\infty\,. \tag{HL5}
$$
This is condition (16) of Merlevède, Peligrad and Utev, `arXiv:math/0601315v2`, Section 4.1, p. 9, attributed there to Gordin. It implies the Maxwell–Woodroofe condition (H1) of `../brownian-limit/REPORT.md`, because a convergent sequence $\|\mathbb E[\sum_{j=1}^nX_j\mid\mathcal H_0]\|_2$ is bounded and $\sum_nn^{-3/2}<\infty$; the index shift between $\sum_{j=1}^n$ and $\sum_{j=0}^{n-1}$ changes the norm by at most $2\|X_0\|_2$, as noted in `../power-variance/REPORT.md`, Section 4.

**Theorem 3.** Conditional on Gordin's condition (HL5); otherwise proved, with the existence of $B^\xi$ at the diagonal resting on `arXiv:2611.33433v1`, Theorem 2.1, a version 1 preprint. Let $F$ be a nondegenerate law on $[a,b]$ with $\mathbb P(\omega_0=b)<p_c$, for instance $\mathrm{Unif}[0,1]$, let $\xi=(1/2,1/2)$, and assume (HL5). Then the following is true.

1. $\sigma_B^2:=\lim_n\operatorname{Var}S_n/n$ exists, $0<\sigma_B^2<\infty$, and $\inf_{n\ge1}\operatorname{Var}B^\xi(0,ne_1)/n>0$.
2. $n^{-1/2}S_{\lfloor nt\rfloor}\Rightarrow\sigma_BW$ in $D[0,1]$, where $W$ is a standard Brownian motion.

Where it comes from. The martingale-coboundary decomposition under (HL5) is Gordin's, in the form of `arXiv:math/0601315v2`, equations (13) and (14) with $a_i=1$, p. 9; the invariance principle is Peligrad and Utev's, `arXiv:math/0601315v2`, Theorem 11, p. 10, as used in `../brownian-limit/REPORT.md`, Theorem 2; the divergence of the variance is `R16`, `../REPORT.md`, Theorem 1.1(2), applied at the diagonal as in `../h2-only/REPORT.md`, proof of Theorem 1, Step 1. The observation that (HL5) together with `R16` gives positivity without the curvature hypothesis (H2) of `R17` is new; its content is that, under (HL5), $\sigma_B=0$ forces a coboundary, which `R16` excludes.

Proof. Step 1, proved under (HL5), constructs the decomposition. Put $\theta_k:=\lim_n\mathbb E[\sum_{j=k}^{k+n-1}X_j\mid\mathcal H_{k-1}]$ in $L^2$; by stationarity of $(X_j)$ and of the natural filtration, $\theta_k=\theta_1\circ T_{e_1}^{k-1}$ and $\theta_k$ exists for every $k$ by (HL5). Since conditional expectation is continuous in $L^2$, $\mathbb E[X_k+\theta_{k+1}\mid\mathcal H_{k-1}]=\lim_n\mathbb E[\sum_{j=k}^{k+n}X_j\mid\mathcal H_{k-1}]=\theta_k$. Hence $D_k:=X_k+\theta_{k+1}-\theta_k$ is $\mathcal H_k$-measurable with $\mathbb E[D_k\mid\mathcal H_{k-1}]=0$, $(D_k)$ is a stationary ergodic square-integrable martingale difference sequence, and summing,
$$
\sum_{k=1}^nX_k=\sum_{k=1}^nD_k+\theta_1-\theta_{n+1}\,, \tag{HL6}
$$
which is `arXiv:math/0601315v2`, equation (14), with $a_i=1$. Because $\|\theta_1-\theta_{n+1}\|_2\le2\|\theta_1\|_2$ and the martingale terms are orthogonal, $\operatorname{Var}(\sum_{k=1}^nX_k)=n\,\mathbb E[D_1^2]+O(\sqrt n)$, so $\sigma_B^2=\mathbb E[D_1^2]<\infty$; the same holds for $S_n=\sum_{k=0}^{n-1}X_k$, which has the same law.
Step 2, proved, shows $\sigma_B^2>0$. If $\mathbb E[D_1^2]=0$, then $D_k=0$ almost surely for every $k$, and (HL6) gives $\operatorname{Var}S_n\le4\|\theta_1\|_2^2$ for every $n$. But `../REPORT.md`, Theorem 1.1(2), gives $\operatorname{Var}B^\xi(0,ne_1)\ge\frac1{64}c_1^2\log n\to\infty$, applicable at the diagonal for this law as in `../h2-only/REPORT.md`, proof of Theorem 1, Step 1. Hence $\sigma_B^2>0$. Since $v(n)/n\to\sigma_B^2>0$, the argument of Theorem 1, Step 4, which uses only weak stationarity, gives $v(n)>0$ for every $n\ge1$ and hence $\inf_{n\ge1}v(n)/n>0$, which is part 1.
Step 3, proved, gives part 2. Since (HL5) implies (H1), `arXiv:math/0601315v2`, Theorem 11, gives $n^{-1/2}S_{\lfloor n\cdot\rfloor}\Rightarrow\sqrt\eta\,W$ with $\eta$ independent of $W$ and determined by $\mathbb E[S_n^2\mid\mathcal I]/n$, where $\mathcal I$ is the invariant $\sigma$-field; ergodicity of $T_{e_1}$ makes $\mathcal I$ trivial and $\eta=\sigma_B^2$, exactly as in `../brownian-limit/REPORT.md`, proof of Theorem 2. $\square$

Remark 3.0. Proved. The proof uses the direction only through the existence of $B^\xi$ as a Busemann limit and through `R16`, Theorem 1.1(2), for $B^\xi$. It therefore applies verbatim at every $\xi$ in the relative interior of $U$ at which these two inputs hold, in particular at every direction of curvature $\xi_*$ of Section 3. The primary goal asks for a direction outside every flat edge. At a direction of curvature this holds by definition, since $f(t_*)+f'(t_*)h-f(t_*+h)\ge h^2/(2R)$ excludes an affine piece of $f$ through $t_*$. At the diagonal it is not known for $\mathrm{Unif}[0,1]$: `arXiv:1404.7786v4`, Theorem 2.10(a), p. 15, gives $g<b$ on $U$ when $\mathbb P(\omega_0=b)<p_c$, which excludes the percolation flat edge but not an affine piece of $g$ below $b$; (H2) of `R17` would exclude it, by `../brownian-limit/REPORT.md`, Theorem 2(1), (BL17).

Remark 3.1. Proved for the comparison, heuristic for the plausibility. (HL5) is stronger than (H1) and weaker than $\sum_n\|\mathbb E[X_n\mid\mathcal H_0]\|_2<\infty$. It is a condition on the natural filtration of the increments, which is coarser than every filtration generated by weights: in the column filtration of the weights, the analogous summability fails already for $\mathrm{Exp}(1)$ (`../brownian-limit/REPORT.md`, Theorem 4(1), and `../h1-testbed/REPORT.md`, Theorem 2), while (HL5) holds for $\mathrm{Exp}(1)$ trivially because its increments are independent. A proof of (HL5) for a non-integrable law must therefore exploit cancellations that are invisible in weight filtrations. For a causal linear process $X_j=\sum_{i\ge0}a_i\varepsilon_{j-i}$, the linear analogue of (HL5) is $\sum_{m\ge0}(\sum_{i>m}a_i)^2<\infty$, which holds when $a_i=O(i^{-2})$, a decay compatible with covariances of order $k^{-2}$; this is heuristic evidence only.

## 5. Proposition 4: sufficient conditions for (NC$_\gamma$), and the scope of the exponent

**Proposition 4.** Proved. Let $(X_j)_{j\in\mathbb Z}$ be a weakly stationary centered sequence in $L^2$ with $C(k):=\operatorname{Cov}(X_0,X_k)$, $C^-(k):=\max(-C(k),0)$ and $v(n):=\operatorname{Var}\sum_{j=0}^{n-1}X_j$. Then the following is true.

1. If $C^-(k)\le A_0k^{\gamma-2}$ for every $k\ge1$ with $\gamma\in(0,1)$, then (NC$_\gamma$) holds with $A=A_0/\gamma$. If $C^-(k)\le A_0k^{-2}$ for every $k\ge1$, then $\operatorname{Cov}(S_m,S_{m+n}-S_m)\ge-A_0(1+\ln(m+n))$, so (NC$_\gamma$) holds for every $\gamma\in(0,1)$ with $A=A_0/\gamma$. If $C(k)\ge0$ for every $k\ge1$, then (NC$_0$) holds with $A=0$ and $v(n)\ge nC(0)$.
2. If $v(n)\le C_vn^\gamma$ for every $n\ge1$, then (NC$_\gamma$) holds with $A=C_v$.
3. For every $\beta\in(0,1)$, the centered stationary Gaussian sequence with spectral density $\lvert t\rvert^{1-\beta}$ on $[-\pi,\pi]$, that is $C(k)=\int_{-\pi}^\pi e^{ikt}\lvert t\rvert^{1-\beta}dt$, satisfies $\frac{8}{\pi^2(2-\beta)}n^\beta\le v(n)\le C_\beta n^\beta$ for every $n\ge1$ with $C_\beta:=\frac{2}{2-\beta}+\frac{2\pi^2}{\beta}$, satisfies (NC$_\beta$) with $A=C_\beta$, and has $v(n)/n\to0$.
4. The centered stationary Gaussian sequence with spectral density $\lvert t\rvert$ on $[-\pi,\pi]$ has $C(k)=-4k^{-2}$ for odd $k$ and $C(k)=0$ for even $k\ne0$, satisfies (NC$_\gamma$) for every $\gamma\in(0,1)$ with $A=4/\gamma$, has $v(n)\to\infty$ and $v(n)/n\to0$.

Consequences, proved. By part 3 with $\beta=1/4$: a stationary sequence can satisfy the conclusion of `R19` for every large $n$, and (NC$_{1/4}$), and still have $\sigma^2=0$; so in Theorem 2 the restriction $\gamma<1/4$ cannot be removed by any argument that uses about $(I_j)$ only stationarity, the conclusion of `R19` and (NC$_\gamma$). By part 4: the conclusion of `R16`, $v(n)\ge c\log n$, together with covariances bounded below by $-A_0k^{-2}$, the decay seen in the numerics of `R21`, does not imply $\sigma^2>0$; this sharpens the remark in `../REPORT.md`, Section 1.2, which gives the same spectral example for the variance alone.

Where it comes from. The spectral examples and the logarithmic growth in part 4 are in `../REPORT.md`, Section 1.2, which quotes Deligiannidis and Utev, `arXiv:1205.4172v2`, Remark 2.5, p. 5; the two-sided Fejér bounds below follow Lemma 2.1 there. Parts 1 and 2, and the covariance statements in parts 3 and 4, are new and elementary.

Proof. Part 1. For $m,n\ge1$, $\operatorname{Cov}(S_m,S_{m+n}-S_m)=\sum_{d=1}^{m+n-1}N_dC(d)$, where $N_d\le\min(d,m,n)\le d$ counts the pairs $0\le i<m\le j<m+n$ with $j-i=d$. Hence the covariance is at least $-\sum_{d=1}^{m+n-1}dC^-(d)$. Under $C^-(d)\le A_0d^{\gamma-2}$ this is at least $-A_0(1+\int_1^{m+n}x^{\gamma-1}dx)\ge-A_0(m+n)^\gamma/\gamma$, because $1+(N^\gamma-1)/\gamma\le N^\gamma/\gamma$ for $\gamma\le1$. Under $C^-(d)\le A_0d^{-2}$ it is at least $-A_0(1+\ln(m+n))$, and $1+\ln N\le N^\gamma/\gamma$ for every $N\ge1$ and $\gamma\in(0,1)$ because the difference $N^\gamma/\gamma-1-\ln N$ equals $1/\gamma-1\ge0$ at $N=1$ and has derivative $(N^\gamma-1)/N\ge0$. If $C\ge0$ off the diagonal the covariance is nonnegative and $v(n)=nC(0)+2\sum_{k<n}(n-k)C(k)\ge nC(0)$.
Part 2. $\operatorname{Cov}(S_m,S_{m+n}-S_m)=\frac12(v(m+n)-v(m)-v(n))\ge-\frac12(v(m)+v(n))\ge-C_v(m+n)^\gamma$.
Part 3. With $F_n(t):=\sin^2(nt/2)/\sin^2(t/2)$ we have $v(n)=\int_{-\pi}^\pi F_n(t)\lvert t\rvert^{1-\beta}dt$. Since $F_n(t)\ge4n^2/\pi^2$ for $\lvert t\rvert\le1/n$, as in the proof of `arXiv:1205.4172v2`, Lemma 2.1, $v(n)\ge\frac{8n^2}{\pi^2}\int_0^{1/n}t^{1-\beta}dt=\frac{8}{\pi^2(2-\beta)}n^\beta$. Since $F_n(t)\le\min(n^2,\pi^2/t^2)$ on $[-\pi,\pi]$, because $\lvert\sin(t/2)\rvert\ge\lvert t\rvert/\pi$, $v(n)\le2n^2\int_0^{1/n}t^{1-\beta}dt+2\pi^2\int_{1/n}^\pi t^{-1-\beta}dt\le C_\beta n^\beta$. Part 2 then gives (NC$_\beta$), and $v(n)/n\le C_\beta n^{\beta-1}\to0$.
Part 4. For $k\ge1$, $C(k)=2\int_0^\pi t\cos(kt)\,dt=2((-1)^k-1)/k^2$, which is $-4/k^2$ for odd $k$ and $0$ for even $k$. Part 1 gives (NC$_\gamma$) with $A=4/\gamma$. As in part 3 with $\beta=0$, $v(n)\ge\frac{4}{\pi^2}$ and $v(n)\le2+2\pi^2\ln(\pi n)$, so $v(n)/n\to0$, and $v(n)\to\infty$ by `arXiv:1205.4172v2`, Remark 2.5, as quoted in `../REPORT.md`, Section 1.2. $\square$

## 6. The routes of the brief

### 6.1. The one-step identity and the sign of the adjacent-block covariance

Proved. By (HL1), the identity $\sigma^2(2L)-\sigma^2(L)=\operatorname{Cov}(S_L,S_{2L}-S_L)/L$ controls nondegeneracy only through the negative part of the adjacent-block covariance, and Theorem 1 shows that a negative part of order $L^\gamma$ with $\gamma<1$ is harmless as soon as one scale has $v(L_0)>\kappa_\gamma AL_0^\gamma$. The proved inputs give the following about that covariance, and nothing more.

- Sign. No proved input gives a sign of $\operatorname{Cov}(S_m,S_{m+n}-S_m)$ for any non-integrable law at any $m,n$. The only proved covariance identity among Busemann increments is the corner identity $\operatorname{Cov}(B(0,e_1),B(0,e_2))=\operatorname{Var}\omega_0-(\mu_1-m_0)(\mu_2-m_0)$ of Alevy and Krishnan, `arXiv:2102.06337v2`, recalled in `../coalescence-exit/REPORT.md`, (CE8), which concerns a horizontal and a vertical increment; `../shape-ac/REPORT.md`, Theorem 3, shows that its differential form carries no information by itself. For $\mathrm{Exp}(1)$ the covariance is $0$.
- Size. Conditional on (AC), `../h1-testbed/REPORT.md`, (H1T6), gives $\lvert C(k)\rvert\le Ck^{-1/4}(\log2k)^{5/4}$, hence only $\lvert\operatorname{Cov}(S_L,S_{2L}-S_L)\rvert\le CL^{7/4}(\log2L)^{5/4}$, which exceeds $v(L)$ at scales where $v(L)\le CL$ and so gives no information through Theorem 1. Conditional on two-sided contact, `../shape-ac/REPORT.md`, (SA15), gives exponents $\gamma_2^*<1/8$ for $\lvert C(k)\rvert$, again beyond the range $\gamma<1$ of (NC$_\gamma$) after summation.
- What a decorrelation bound of the type of step 2 must give. Theorem 1 needs the negative part only. Proposition 4(1) shows that the numerically observed decay $C(k)\approx-ck^{-2}$ of `R21` would give (NC$_\gamma$) for every $\gamma>0$, hence Theorem 2 at directions of curvature, and (HL3) at every direction where one scale is checked.

### 6.2. Where the mechanisms of `R16` to `R19` lose the factor

The losses are recorded in the reports and their checks, and we only collect them. `R16` spreads a perturbation of total variation cost $O(1)$ over all levels below $n$, which gives a harmonic sum and $\sqrt{\log n}$ (`../REPORT.md`, Theorem 1.1); with confinement in a set of size $n^{1+\gamma}$ it gives $n^{1-\gamma}$, at most $n^{1/3}$ with $\gamma=2/3$ (`../REPORT.md`, Proposition 1.3). `R19` is the Newman–Piza mechanism, $\operatorname{Var}\ge cN^2/\lvert V_N\rvert$ with a tube of width $N^{3/4}$, so $N^{1/4}$, and at most $N^{1/3}$ even with the conjectured width $N^{2/3}$ (`../power-variance/REPORT.md`, Section 3). `R18` loses only $(\log m)^2$ from chaining, but needs (H2). The first-order Hoeffding projection, which bounds every lower bound obtained by a single-coordinate martingale decomposition, has heuristically order $n^{1/2}$ for $\mathrm{Exp}(1)$ (`../REPORT.md`, Section 1.2, heuristic).

Proved: a scale-by-scale use of these mechanisms keeps the factor only through a decorrelation input. Theorem 1 combines one scale of `R19` with (NC$_\gamma$); without a two-dimensional input of this kind, `../all-n-variance/REPORT.md`, Theorem 3(1a), and `../power-variance/REPORT.md`, Theorem 4(4), give bounded mixing stationary processes satisfying the one-dimensional conclusions of `R16` and `R19` with $\operatorname{Var}S_{N_r}\le\frac1{32}\log_2N_r$ along a subsequence, so not even a power law for every $n$ follows. Proposition 4(3) shows that within (NC$_\gamma$) the threshold $\gamma<1/4$ is forced by the exponent of `R19`.

### 6.3. Lower-bound counterparts in quantitative homogenization

Checked in the sources, with the following findings. In Armstrong, Kuusi and Mourrat, `arXiv:1705.05300v2`, the scale-by-scale statements on fluctuations are upper bounds: Theorem 4.6(iii), p. 123, gives $\lvert J_1-\mathbb EJ_1\rvert\le\mathcal O_s(Cr^{-d/2})$, and Proposition 5.17, p. 201, identifies the limit of the rescaled fluctuations as a Gaussian quadratic form $\mathsf Q$ with $\mathsf Q(p,\mathbf ap)=0$, without asserting that $\mathsf Q$ is nonzero. In Armstrong, Cardaliaguet and Souganidis, `arXiv:1206.2601v4`, Theorem 1, PDF p. 7, gives exponential upper error estimates for the metric problem, and Remark 4.3, PDF p. 22, gives $\operatorname{var}(m_\mu(y,0,\cdot))\le C\lvert y\rvert$ and states that the optimal exponent is open. Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1311.3016v4`, Remark 3.5, PDF p. 12, and Theorem 5.1 with the paragraph after it, PDF p. 19, identify the Busemann cocycle with a corrector of the variational formula; this supports the heuristic of the addendum but gives no fluctuation bound. The multiscale variance induction of Armstrong and Bou-Rabee, transferred in `R5`, bounds variances from above. In Ahmed's first-passage project, the variance lower bounds are for passage times, not for Busemann functions, and are of logarithmic order on $\mathbb Z^2$ (`~/Dropbox/Curr_Projects/FPP/README.md`, results 42 and 70) or of order $n^{2/5}$ in the rotationally invariant Riemannian model, from an input of that model (result 57, `results/57-shear-covariance/STATUS.md`, part 1). In `H22-Quantitative-Homogenization/README.md` and `REPORT.md` we found no fluctuation lower bound. We found no lower-bound counterpart of the multiscale induction in these sources; Theorem 1 is the elementary one-sided form that the identity of the addendum admits.

## 7. Numerical test

Pending; the prediction is in `log.md`.

## 8. Where a referee should push

- Theorem 3 uses `R16` at the diagonal through `../h2-only/REPORT.md`, proof of Theorem 1, Step 1; check that the Busemann function of `R16`, a limit along one deterministic sequence, coincides with the shift-covariant cocycle $B^\xi$ at the diagonal, which is where the preprint enters.
- Theorem 3, Step 3: the identification $\eta=\sigma_B^2$ under ergodicity of $T_{e_1}$, as in `R17`.
- Theorem 1: the merging count in Step 2 and the constant $\kappa_\gamma$.
- Whether Theorem 3 is already stated in the literature for some stationary model; we found it nowhere in the reports of this study.

## 9. What remains open

The exact missing estimates are, at a direction of curvature $\xi_*$ for Theorem 2,
$$
\operatorname{Cov}\big(B^{\xi_*}(0,me_1),\,B^{\xi_*}(me_1,(m+n)e_1)\big)\ge-A(m+n)^\gamma\quad\text{for all }m,n\ge1,\ \text{some }\gamma<\tfrac14\,,
$$
and, at the diagonal for Theorem 3, Gordin's condition (HL5). Either one, for one bounded law with $\mathbb P(\omega_0=b)<p_c$, would rule out $\sigma_B=0$ there; the second would give the Brownian limit. Neither is known for any non-integrable law, and `I_0\in L^2` is itself open.
