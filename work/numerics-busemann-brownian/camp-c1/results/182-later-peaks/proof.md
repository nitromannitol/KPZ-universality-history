# Positive peaks strictly after a successful source

Use the real weight hypotheses of [117](../117-limits/proof.md) and assume **(UM1)** on an open set as in [178](../178-future-density/proof.md). Write $\nu_k$ for the measure of successful sources for terminals $0,k$, $k\ge1$, with the whole background retained. Use $W_i(-s)$ for the ordinary weight at station $i$ and age $s$, and $W_T=A_T^2$ for the width from (G1) of [96](../96-geometry/proof.md) when no time argument follows the subscript. Pick a fixed $u_0$ with $\mathbb P(\omega\le u_0)>0$.

**Theorem.** Let $N\ge1$ be integer. At each $0\le s<N$ designate any deterministic station $i_s$. For each Borel $E\subset[u_0,\infty)$,
$$
      \sum_{s=0}^{N-1}
           \nu_k\{\tau>s,\ W_{i_s}(-s)\in E\}
                   \le C N\log(2+k+N)\,\mathbb P(\omega\in E).
 \tag{LP1}
$$
The estimate is uniform without an upper bound on $E$. Thus any deterministic sets of at most $B W_N$ stations at each of the indicated ages, $B\ge1$, satisfy
$$
 \nu_k\{\text{some indicated weight at }s<\tau
                                \text{ exceeds }z A_N\}
             \le C B\log(2+k+N) z^{-4-\alpha}
                 \quad(z\ge1,\ z A_N\ge u_0),              \tag{LP2}
$$
using $\alpha>0$ in [145, (PP1)](../145-power-passage/proof.md). The strict inequality of ages excludes the altered layer.

## 1. A high weight in the first arriving layer

Suppose $\mathbb P(\omega\in E)>0$. With $s$ uniform on $\{0,\ldots,N-1\}$ take a stationary input $H$ at time $-s-1$ and the $s+1$ arriving layers leading to the two terminals. In those layers choose all weights with the original product distribution except at $i_s$ on the first arriving layer. At that site take $U$ from the law conditional on $\omega\le u_0$ and independently $U'$ from the law conditional on $\omega\in E$. Use $U$ in the two terminal maps $F,G$ and $U'$ in $F',G'$, with all the other weights the same. The input differences have the ordinary independent law in each case.

Fix any $s$ and all these layers. For a terminal whose continuation from $i_s$ exists the resulting new map, for example $F'$, has the form
$$
       F'(h)=\max\{F(h),\ \max(h_{i_s-1},h_{i_s})+c\},
 \tag{LP3}
$$
where $c$ includes $U'$ and the later continuation from $i_s$ to that terminal. Indeed $U'\ge U$, the candidates not using the tested station are unchanged, and the two parents are the only choices just before it. If the continuation does not exist the map is unchanged.

For any finite lists let $\gamma$, $D_{r,l}$ and the variations $V$ be as in [178 §§1–3](../178-future-density/proof.md). The translation in these subscripts is $r$ and the shift size is $l\ge1$. Write $P(h)=\max(h_{i_s-1},h_{i_s})$. Since oscillation of a maximum is bounded by the largest change of the competing entries, (LP3) implies
$$
     |D^{F'}_{r,l}|\le |D^F_{r,l}|+|D^P_{r,l}|,\qquad
                  V_{F'}\le V_F+V_P .
$$
The centered displacement uses the same $ld$ in all entries. For the variation, apply the inequality on each interval of a partition of $\gamma$ and sum. The additive constant $c$ never enters the bounds.

For $F,G$ the variations and shifts in (FDen5) are bounded at a common order $q>2$ as stated there, taking depth range $1,\ldots,N$ instead of $0,\ldots,N$. Indeed the change of law for each $s$ has density at most $1/\mathbb P(\omega\le u_0)$ against the ordinary law. The estimate for $P$ uses two ordinary input increments of length $l$ for the shifts and two of length one for the variation, with the centered moment from (UM1). Thus under the average over $s$, including the new layers and the ordinary input,
$$
     \|V_{F'}+V_{G'}\|_q\le C,\qquad
       \|D^{F'}_{r,l}\|_q+\|D^{G'}_{r,l}\|_q\le C\sqrt l .
 \tag{LP4}
$$
We take $q$ small enough also to use (UM3) of [139](../139-one-moment/proof.md).

## 2. Centering the leading term

For $X'=G'-F'$ take $c_*=X'((di)_i)$, the difference of the new maxima on the affine input. Since the two dependence cones on the input cut lie in $[-N,k]$, the maximum inequality and (UM3) yield
$$
          \|X'(H)-c_*\|_q\le C\sqrt{N+k}.
$$
This subtracts any large relative offset that has been introduced by the prescribed weight. Given the new layers, use (FDen4) with the first dyadic $M\ge N+k$ and with $c_*$ in place of $kd$, which is valid by the zero conditional mean of the centered displacement. By (LP4) and Hölder, exactly as in §3 of 178, the norm at order $q/2$ of the density evaluated on the new layers, under the uniform choice of $s$ and the new law, is at most $C\log(2+N+k)$. In detail, the leading term costs $C\sqrt{N+k}\sqrt M/M$, the integral costs the product of variations, and each dyadic term costs $C l/l$. These estimates require no upper moment on $U'$ for their constants. The density is evaluated as a function of the specified layers by (FDen3).

For each $s$,
$$
    \nu_k\{\tau>s,\ W_{i_s}(-s)\in E\}
        =\mathbb E\big[b_{s+1}\mathbf1_{\{W_{i_s}(-s)\in E\}}\big]
$$
with ordinary product law on the right. Conditioning on the event gives precisely the law with $U'$. The uniform average just proved gives (LP1) after multiplying by the event probability and by $N$. At zero probability the identity gives the result directly. For (LP2), list the prescribed stations at each age and use (LP1) for each position in this list, filling unused positions arbitrarily in the upper bound. Apply (PP1) to the resulting $C B NW_N\log(2+k+N)\mathbb P(\omega>z A_N)$. $\square$
