# Terminal increments under the successful-source measure

Assume the real moment and atom hypotheses of [117](../117-limits/proof.md) and **(UM1)** locally as in [160](../160-four-plus/proof.md). Fix $p>4$ permitted in (FM1). Use successful sources and the displaced output profile $Q$ at stations $0,k$ with $k\ge1$, as in [178](../178-future-density/proof.md). Write $H$ for the ordinary stationary profile at this output cut. In raw profile coordinates define
$$
       X(h)=h_k-h_0-dk,\qquad
       Y_i(h)=h_i-h_0-di,\qquad n=\max(k,|i|) .
$$

**Theorem.** For every integer $i$ and $u\ge1$,
$$
        \nu_k\{|Y_i(Q)|>u\sqrt n\}
                     \le C\log(2+n) u^{-(p-2)}.             \tag{TT1}
$$
The same holds with base station $k$ and $n=\max(k,|i-k|)$, subtracting the corresponding mean. The normalization in this statement may be larger than the square root of the length being tested. This is a finite-measure estimate, without dividing by the probability or mass of success.

## 1. Ordinary translation tests

We record a bound for the left side of (U2) of 117 at station $j$. Fix $n\ge1$. Let $f$ be a common-height invariant $C^1$ function of at most three stations including $j$, with span at most $2n$ and bounded first derivatives of magnitude at most $C_0$. Suppose
$$
    \|f(H)\|_p\le C_0\sqrt n,\qquad
    \mathbb P\{ f\ne0\text{ somewhere on }\gamma\}
                                         \le C_0 u^{-p},
 \tag{TT2}
$$
where $\gamma$ is the ordered spatial translation $H_i\to H_{i+1}$ and inactive coordinates can be filled in. Then
$$
        |M_j(f)-d\,\mathbb E f(H)|
                  \le C\log(2+n)u^{-(p-2)}.                 \tag{TT3}
$$
In fact write $f_r=f((H_{i+r})_i)$ and $D_{r,l}=H_{j+r+l}-H_{j+r}-dl$. For a power of two $n\le M<2n$, the left expression before absolute values equals
$$
  \mathbb E\int_\gamma (f-f_0)\,dh_j
    +\frac1M\mathbb E[f_0 D_{0,M}]
    +\sum_{l=1,2,4,\ldots,\ l<M}\frac1{2l}
                            \mathbb E[(f_l-f_0)D_{l,l}] .
 \tag{TT4}
$$
Indeed subtract the integral and use the recurrence in (FDen4) of 178, now with one integrated coordinate. The remaining term at unit scale is $\mathbb E[f_0 D_{0,1}]$.

By (FM2), the $p$th norm of $D_{r,l}$ is at most $C\sqrt l$. The same bound holds for $f_l-f_0$ by common-height invariance and the derivative bounds on the three coordinates. For the first term the sup norm of $f-f_0$ on $\gamma$ costs a bounded $p$th norm, using just the three one-site changes, and the variation of the integrated coordinate is $|H_{j+1}-H_j|$. Thus each weighted integrand before expectation has norm at most $C$ at order $p/2$, also for the leading term by (TT2). Its support has probability at most $2 C_0 u^{-p}$ by (TT2) and stationarity for the separate translate $f_l$. Apply Hölder term by term. This proves (TT3).

## 2. A product with derivatives of fixed signs

First take $j=0$, $n=k$. For the positive tail of $X$ use a nondecreasing $C^1$ function $\psi$ vanishing for $x\le u\sqrt k/2$, with $0\le\psi'\le1$ and $\psi'=1$ above $u\sqrt k$. For the negative tail take $-\psi(-x)$. Either test $f=\psi(X)$ with the corresponding choice satisfies (TT2). Indeed its magnitude is bounded by $|X|$, and throughout $\gamma$, $|X|$ is bounded by its initial magnitude plus two one-site increments in absolute value. These have the required norms by (FM2). Equation (U2) has only $\mathcal D_{0k}(\psi'(X))$ on its right, so (TT3) bounds both tails as in (TT1) with $i=k$.

Now suppose $i\ne0,k$. We may first discard $|X(Q)|>u\sqrt k$ at this cost. Fix either sign $\sigma=\pm1$ and take a nondecreasing function $\phi$ between zero and one in $C^1$, zero up to $u\sqrt n/2$, one from $u\sqrt n$ on and with $|\phi'|\le C/(u\sqrt n)$. Take $\psi$ with nonnegative derivative at most one, equal to one for the derivative on $[-u\sqrt k,u\sqrt k]$ and zero for the derivative outside $[-2u\sqrt k,2u\sqrt k]$. Take a $C^1$ primitive so $|\psi|\le4u\sqrt k$ and
$$
                      \operatorname{sign}(i)\,\sigma\psi\ge0 .
$$
Such a primitive is obtained by starting at zero on the left or ending at zero on the right. Use
$$
                   f(h)=\psi(X(h))\phi(\sigma Y_i(h)).
$$
Its derivative bounds are uniform since $k\le n$. The $p$th norm in (TT2) follows from $4u\sqrt k$ times the $p$th root of the support probability. For that probability throughout the motion, the sum of $|Y_i(H)|$ and the magnitudes of the two corresponding one-site changes has norm at most $C\sqrt n$ by (FM2). Apply Markov.

At $j=0$ the right side of (U2) is
$$
      \mathcal D_{0k}(\psi'(X)\phi(\sigma Y_i))
        +\operatorname{sign}(i)\mathcal D_{\min(0,i),\max(0,i)}
                            (\sigma\psi(X)\phi'(\sigma Y_i)).
$$
Both terms are nonnegative, with the first at least the mass of the desired one-sided event and $|X|\le u\sqrt k$. Apply (TT3), add the discarded mass and sum the two signs. The trivial case $i=0$ needs no test.

For the base station $k$, apply (TT3) at $j=k$ with the same function of $X$, now using $h_i-h_k-d(i-k)$ in the second factor and replacing $\operatorname{sign}(i)$ by $\operatorname{sign}(i-k)$. The derivative with respect to station zero is $-\psi'(X)$ times the second factor and carries a negative sign in (U2), so the same desired term is obtained. The two endpoint cases reduce to the previous estimate for $X$. This proves (TT1) in both forms. $\square$
