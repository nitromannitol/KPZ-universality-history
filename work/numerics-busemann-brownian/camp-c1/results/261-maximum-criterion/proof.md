# A first-moment criterion for all the Brownian conclusions

Use [117](../117-limits/proof.md) and [149](../149-strict/proof.md) with i.i.d. real weights of absolute moment $r>5$ and top mass below $p_c$. At station $i$ and time $t$ in the arriving coordinates, $H^d$ has increments stationary with mean plane $di+b(d)t$ and counts the arriving weight $W_i(t)$. Let $G^e$ be the continuation profile, excluding the current site, formed as follows. In the same weights reverse both station and time, take the arriving profile at label $e$, and set
$$
   G_i^e(t)=H_{-i}^{e,\mathrm{rev}}(-t)-W_i(t),\qquad
   G_i^e(t)=\max_{j=i,i+1}(W_j(t+1)+G_j^e(t+1)).
$$
The second equality is recovery. By the point-to-point limit or this recursion with the directional representation, the differences at a cut depend only on weights strictly later than the cut. They have the opposite mean plane to $H^e$ and are independent of the differences of $H^d$ on that cut. Use one fixed pin for each full profile. Put
$$
 \begin{split}
      U_i^{d,e}(t)&=H_i^d(t)+G_i^e(t),\\
      R_i^{d,e}(t)&=\sup_{j\ge i} U_j^{d,e}(t),\\
      Q_i^{d,e}(t)&=R_i^{d,e}(t)-U_i^{d,e}(t) \quad(d<e).
 \end{split}                                                    \tag{MX15}
$$
These suprema are attained and finite almost surely by ergodicity and the negative spatial mean $d-e$.

**Theorem.** On any open set of slopes, the following statements are equivalent. All estimates are locally uniform on compact subintervals, with small increments of labels taken inside the open set, and $Z_j^d=H_j^d(0)-H_0^d(0)-dj$.

1. For some $p>2$, $\|Z_j^d\|_p\le C\sqrt j$ for all integers $j\ge1$, that is (UM1) of [139](../139-one-moment/proof.md).
2. For small $s>0$,
$$
             \mathbb E\sup_{j\in\mathbb Z}(Z_j^d-s|j|)\le C/s .
                                                               \tag{MX1}
$$
3. For small $h>0$,
$$
                         h\,\mathbb E Q_0^{d,d+h}(0)\le C.      \tag{MX16}
$$

In particular **any one** of these hypotheses suffices for joint convergence on the axes to independent Brownian motions at each corresponding fixed interior direction, with finite strictly positive diffusivity, by [253](../253-one-condition/proof.md). The statement conditional on (MX16) uses only a mean of a nonnegative random variable. The hypothesis itself is open here.

## 1. The elementary implications

Under 1 a spatial maximum of absolute deviations in radius $n$ has $p$-norm at most $C\sqrt n$ by the dyadic sum in 139. Take first $n=\lceil s^{-2}\rceil$. For a shell $2^l n<|j|\le 2^{l+1}n$, the expectation of the positive excess above $s 2^l n$ is bounded by
$$
      C (2^l n)^{p/2}(s 2^l n)^{1-p}\le (C/s)2^{l(1-p/2)} .
$$
This proves 2.

For $0<s\le1$,
$$
       \mathbb E\sup_{j\ge0}(|W_j(t)|-s j)\le
               \mathbb E|W|+\frac{\mathbb E|W|^2}{2s}.
$$
Indeed sum the positive parts and bound the sum starting at one by an integral. This holds also with the other indexing direction. Under 2 split the drift $-hj$ in $U_j^{d,d+h}(0)-U_0^{d,d+h}(0)$ for $j\ge0$ into three equal penalties. Use one each for the two centered arriving profiles and the remaining one for the weight correction. This gives 3, including the cost of the weight at zero.

Conversely, given 3, condition at time zero first on the past profile and then separately on the future profile differences. Independence and the mean planes give, respectively,
$$
 \begin{split}
    \mathbb E\sup_{j\ge0}(Z_j^d-hj)&\le C/h,\\
    \mathbb E\sup_{j\ge0}(G_j^{d+h}(0)-G_0^{d+h}(0)+(d+h)j-hj)&\le C/h .
 \end{split}
$$
Indeed use the maximum over a finite interval and then increase it. For the second inequality replace $(d,d+h)$ by $(d-h,d)$, restore the weight at each station using another penalty $hj$, and use the reversed law. This bounds the analogous supremum of $Z_{-j}^d-2hj$. Taking $h=s/2$ proves 2.

## 2. Upgrading the weak second-moment estimate

Assume 2. By [259, (MX6)](../259-one-sided-maximum/proof.md) and [260, (MX11)](../260-doubling-maximum/proof.md) on each compact enlargement,
$$
     \mathbb P(|Z_j^d|>u)\le C j/u^2,\qquad
             m(d,2h)\le C m(d,h).                            \tag{MX17}
$$
We show explicitly that the argument in [215](../215-variance-doubling/proof.md) still works with its input variance bound replaced by this weak bound. This avoids assuming a limiting second moment when proving one.

Take $\epsilon_1,\zeta,p,p_2$ as in 215 §1, using $2<p\le21/10$. Its (VD2) is unconditional and so is the estimate
$$
       \mathbb E[|Z_j^d|^p\mathbf1_{\{|Z_j^d|>j^{1-\epsilon_1}\}}]
                         \le C j^{p/2}.
$$
On the complement integrate the first estimate of (MX17) against $p u^{p-1}du$ up to $j^{1-\epsilon_1}$. This costs at most $C j^{1+(p-2)(1-\epsilon_1)}$. Thus (VD3) holds with the very same
$$
                 e_0=(p-2)(1-2\epsilon_1)/(2p).
$$

Next, if $\|Z_j^d\|_p\le K j^{1/2+e}$ with $K\ge1$ and $0\le e\le e_0$, then for $2<p'<p$ and $1/p'=(1-\theta)/2+\theta/p$,
$$
                 \|Z_j^d\|_{p'}\le C K^\theta j^{1/2+\theta e}.
$$
In fact split the integral for the $p'$ moment at $y=\sqrt j (K j^e)^{p/(p-2)}$. Use $Cj/u^2$ below $y$ and $K^p j^{p(1/2+e)}/u^p$ above it. Both costs are bounded by a constant times $j y^{p'-2}$. The exponent on $K$ after taking the root is $p(p'-2)/(p'(p-2))=\theta$.

This supplies the only two variance uses of 215 for the implication to (UM1). More explicitly on the intervals $I,I^+$ of 215 §2, the hypotheses for [213](../213-enlarged-scales/proof.md) and [214](../214-affine-scales/proof.md) now hold with $B=C K^\theta$, exponent $\beta=1/2+\theta e$, the input moment $p'$ and doubling by (MX17). The strict inequality is $\theta e_0<(p'-2)/(2p')$. The four slopes and common time in (VD5) thus give exactly (VD6), as follows by their affine score bounds and planar path crossing. The residual spatial event in that formula uses lengths at least $Lj/2$ for a test at length $j$, so the maximal bound in (VD7) costs a factor $C L^{-1/2+e_0}$ in the weighted $p$-norm. That step only uses the current finite $p$-norm hypothesis. Integrating the error of exponent $5/2>p$, and using the unconditional exceptional estimate above for large thresholds as in 215 §3, gives for $s$ the enlargement parameter there
$$
              \|Z_j^d\|_p\le C s^{-P} K^\theta j^{1/2+\theta e}
                                        \qquad(d\in I).
$$
The reflection for the lower tail uses the same (MX17) by reversal of station increments and exchange of the axes on the reflected compact.

Finally start with (VD3) on each of the successive compact enlargements as in 215 §4 and use this last step inward with $s_l=s_*2^{-l}$. The final constants have bounded logarithms by $\sum_{l\ge0}(1+l)\theta^l<\infty$ while the exponents decrease to $1/2$. Passing at each fixed $j$ proves 1. $\square$
