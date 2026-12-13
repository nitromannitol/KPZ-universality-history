# Summable spatial and shape derivative bounds

Assume the full real i.i.d. class of [117](../117-limits/proof.md) with $\mathbb E|\omega|^r<\infty$ for $r>5$ and top mass below $p_c$. Use the stationary spatial differences $Z_k^d=H_k^d(0)-H_0^d(0)-dk$ and area masses $q_k^d$ in (U2) there. Write $f(v)=g(v,1-v)$, $v(d)$ for the inverse of $f'$ and $m(d,h)=v(d-h)-v(d+h)$. Set
$$
              \beta_0=\frac r{2(r-2)},\qquad
                 \sigma_0=\frac{r-4}{2r}.
$$

**Theorem.** For each compact interval $I$ of labels and compact $J$ in the interior of the direction segment, there is $p>2$ with
$$
 \sum_{n\ge0}\left[
    \sup_{\substack{d\in I\\2^n\le k<2^{n+1}}}
       \frac{\|Z_k^d\|_p+\sqrt{k q_k^d}}{k^{\beta_0}}
                                             \right]^{2(r-2)}<\infty ,
                                                                    \tag{ES1}
$$
$$
 \sum_{n\ge0}\left[
      2^{n\sigma_0}\!\!\!
      \sup_{\substack{x,y\in J\\ |x-y|\le2^{-n}}}
                  |f'(x)-f'(y)|\right]^r<\infty .                 \tag{ES2}
$$
In particular the normalized estimates go to zero at these exact exponents. Locally uniformly in $d$ one has $m(d,h)/h^{1/\sigma_0}\to\infty$ as $h\downarrow0$.

## 1. Choosing a smooth enough scale

Take $\beta_0<\beta<1$. Enlarge $I$ to contain the convex hull of $f'(J)$ and the labels within distance two of it. Take the sequence $a_j$ of [278](../278-summable-edge/proof.md) on a further enlargement by three. Choose $0<\delta<r-2$ small enough that
$$
                    \tfrac12+1/(r-2-\delta)<\beta.
$$
For $x\ge0$ put
$$
     b(x)=2^{-\delta x}+\sum_{j\ge0}a_j2^{-\delta|x-j|},
           \qquad w(x)=\big(2^{(r-2)x}/b(x)\big)^{1/2}.
$$
The function $b$ is positive, continuous, has integrable sum over any sequence with spacing bounded below by a positive constant, and $|\log_2 b(x)-\log_2 b(y)|\le\delta|x-y|$. The sum assertion follows by interchanging the sums of the geometric kernels. Thus $w(0)\le1$ and $w$ increases strictly to infinity. For $w\ge1$ let $x=x(w)$ denote its inverse, and put
$$
                         A(w)=\sqrt{w\,2^x}.
$$
For $l\ge1$ the increment $x(lw)-x(w)$ lies between $2\log_2 l/(r-2+\delta)$ and $2\log_2 l/(r-2-\delta)$. Consequently $A$ meets the growth hypotheses of [277](../277-averaged-affine/proof.md).

For $s\le w A(w)^2$, $w\le k\le2w$ and the labels used in (AA1) there, take $j=\lfloor x(w)\rfloor$, $B=2^j$. Use (SA2) and sum the affine variance increments to get
$$
         \operatorname{Var} X_k^d(s)
              \le Cw(B+a_j s B^{2-r})\le C A(w)^2 .
$$
Indeed $a_j\le2^\delta b(x)$ and $s\le w^2 2^x$. The labels needed lie in the allowed range for $w$ large, since $h_w=A(w)/w\to0$ and we use (AA1) on the enlargement by one of the enlarged $I$. The affine centered differences have zero expectation by spatial translation. Chebyshev's inequality yields (AA1) with any fixed desired error after increasing its constant. Hence (AA2) gives $\|Z_k^d\|_p\le C A(k)$ on $I$. Since $q_k^d/k$ is nonincreasing, (U2) gives
$$
             (k+1)q_k^d\le \mathbb E|Z_k^d|^2 .
$$
Now
$$
                  \big(A(w)/w^{\beta_0}\big)^{2(r-2)}
                                                = b(x(w)).
$$
The bounded ratios on a dyadic block and the positive spacing of $x(2^n)$ prove (ES1).

## 2. Spread and shape

Let $d$ be in the convex hull of $f'(J)$. For large integer $w$, take $R=w$ in [257](../257-spread-quantiles/proof.md), all four $L_e=C_1 A(w)$ and $h=C_2 A(w)/w$. Choose $C_1$ by Markov's inequality using the moment estimate, then $C_2$ large enough for (SQ5). All four labels lie in the enlarged $I$ for large $w$. Thus (SQ6) gives a constant $c_1>0$ with
$$
                  m(d,2C_2 A(w)/w)\ge c_1 A(w)^{-2}.              \tag{ES3}
$$
For $l$ large choose real $w_l$ with $A(w_l)^2=c_1 2^{l-1}$, then use $\lfloor w_l\rfloor$ in (ES3). The right side there is at least $2^{1-l}$. Two directions in $J$ at distance at most $2^{-l}$ therefore have slopes differing by at most $C A(w_l)/w_l$. Otherwise apply (ES3) at their midpoint in slope, using strict order of $v$ from [149](../149-strict/proof.md) and the bounded rounding factor.

Since $1+2\sigma_0=2(r-2)/r$, the resulting $l$th summand of (ES2) is at most
$$
          C\left(\frac{A(w_l)^{1+2\sigma_0}}{w_l}\right)^r
                                                      = C b(x(w_l)).
$$
The upper growth power of $A$ implies $w_{l+1}/w_l\ge 2^{1/(2\beta)}$, so the sum converges. Finitely many initial terms are bounded by continuity on $J$. Finally (ES2) gives a little-oh modulus of order $\sigma_0$ at arbitrary distances by dyadic rounding. Apply it to the compact set of directions containing $v(d\pm h)$ for $d$ in any given compact label interval and small $h$. Their distance tends to zero uniformly by continuity of $v$, and the slope difference is $2h$. This proves the asserted lower spread. $\square$

The power in (ES1) exceeds $1/2$ for each finite $r$. The square root estimate required by [253](../253-one-condition/proof.md) is still open for arbitrary laws in this class.
