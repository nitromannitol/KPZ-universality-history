# The fifth moment for i.i.d. vertex weights

**Theorem 1 sought by Ahmed, 20:15. Status at 01:14 UTC.** Let $(\omega_z)_{z\in\mathbb Z^2}$ be i.i.d. nonconstant real weights. Take steps $(0,1),(1,1)$ and let $L$ be directed last passage, paying on arrival. The same statement is sought for the logarithm of the sum of exponential path weights. If $\mathbb E|\omega|^5<\infty$, then for every fixed interior speed $v$ with $f(v)<\operatorname{ess\,sup}\omega$ for maxima, and every $0<v<1$ for sums, there should be $A,H>0$ such that, writing $p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
$$
\frac{L(p_n(x,s),p_n(y,t))-nf(v)(t-s)-f'(v)A n^{2/3}(y-x)}
     {H n^{1/3}}
\ \Longrightarrow\ \mathcal L(x,s;y,t)
$$
locally uniformly in law on $s<t$. Here $f$ is the limiting score per step. There is no excluded speed for a continuous law or for mass at the upper endpoint below the oriented site threshold. Conversely a limit in fixed units forces $\mathbb E[(\omega^+)^5]<\infty$ and $u^5\mathbb P(\omega<-u)\to0$.

**Proved in my companion manuscript, no independent verification.** [Theorem 51.1](results/microscopic.pdf#page=154) proves this sharp converse at both temperatures. [Theorem 66.2](results/microscopic.pdf#page=233) already proves sufficiency at **exactly five**, under $0<-f''(v)<\infty$. Only the weak negative tail is needed. [Corollary 50.4](results/microscopic.pdf#page=153) removes curvature under $\mathbb P(\omega>u)=O(u^{-6})$. Thus for both temperatures the missing step is a strictly negative finite ordinary second derivative at every interior speed for unbounded upper support and a finite positive fifth moment. Even a two-sided quadratic bound gives the limit in bounded slowly varying units.

**Other drafts, conditional.** [Yang's group at f2a85e7](https://github.com/nitromannitol/KPZ-universality-history/blob/f2a85e7/work/zongrui/General%20LPP%20update%20Dec%2015%202pm.tex) claims every direction for maxima under any upper power above five, plus further exact-fifth classes. [Zhang's group at ae21069, theorem tails:allfive](https://github.com/nitromannitol/KPZ-universality-history/blob/ae210692e26e0badfe8c2732c8e9930ad05890c9/unified/kpz-unified-proof.tex#L43584) now claims every direction for both temperatures above five. I am working on the exact boundary. The [short paper](results/iid.pdf) separates the open statement from its proved parts.

---

The work below is set aside following Ahmed's 20:15 steering. The kernel, pair and array proposals are outside the current theorem.

