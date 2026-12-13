# An averaged affine criterion for stationary moments

Assume the hypotheses of [117](../117-limits/proof.md), with absolute moment $r>5$ and top mass below $p_c$. Let $Z_k^d$ be the centered stationary spatial difference there. Use $X_k^f(s)$ of [276](../276-affine-separation/proof.md) for centered differences from the deterministic line of slope $f$. Let
$$
 \frac{r}{2(r-2)}<\beta<1,\qquad A(1)\ge1,\qquad
  l^{1/2}\le\frac{A(lw)}{A(w)}\le l^\beta
                                           \qquad(l,w\ge1).
$$
Use $t_w=\lfloor w A(w)^2\rfloor$ and $h_w=A(w)/w$. Fix a compact range of slopes.

**Theorem.** There is a fixed $\xi>0$ depending only on the law, $\beta$ and the range with the following property. Assume that on an open interval in this range, locally uniformly in $e$, there is $B<\infty$ such that for every sufficiently large integer $w$,
$$
 \frac1{2h_w w t_w}
 \int_{e-h_w}^{e+h_w}\ \sum_{l=w}^{2w-1}\sum_{s=1}^{t_w}
      \mathbb P\big\{|X_l^f(s)|>B A(w)\big\}\,df
                                                    \le\xi .    \tag{AA1}
$$
Then, locally uniformly there, for some $p>2$,
$$
                         \|Z_k^d\|_p\le C A(k)\quad(k\ge1).
                                                                    \tag{AA2}
$$
In particular with $\beta=5/6$ and $A(w)=\sqrt w$, the averaged affine test implies the joint Brownian theorem at every corresponding fixed interior direction, by [253](../253-one-condition/proof.md). The only durations in that test are at most $w^2$.

If (AA1) holds at **every** $w$ on a compact interval $I_*$ with the same $B\ge1$, the following more precise bound holds on each $I$ whose enlargement by $12\sigma$ lies in $I_*$, $0<\sigma\le1$,
$$
                  \|Z_k^d\|_p\le C_B A(k)+C\sigma^{-P}\sqrt k .
                                                                    \tag{AA3}
$$
Constants here are uniform in $A,I_*,I,\sigma$ for the fixed law, $\beta$ and range. We also prove a uniform version with the test only for $w\ge w_0$, replacing $C$ on the right by $C_{w_0}$, with $C_B$ independent of $w_0$.

## 1. Comparison in a fresh slab

Fix a small $\eta>0$ and an integer $L\ge4$. Suppose $k\ge1$, $u\ge C_B' A(k)$, $u\le\sigma k$, with $d$ and its enlargement by $\sigma$ in $I_*$. We show
$$
 \mathbb P(Z_k^d>u)
     \le 2\eta+
         \mathbb P\{\exists j\ge Lk:\ Z_j^d>u j/(16k)\}.           \tag{AA4}
$$
Here $C_B'$ can depend also on $\eta,L,\beta$, and we take $k\ge w_0$. The smallness needed of $\xi$ is independent of $B$ and $A$.

Take $K=Lk$, $h=u/(32k)$ and $c_0=d+3u/(16k)$. We will apply (AS2) of 276 at length $K$ with center $c$ very near $c_0$. Fix $C_*$ large enough depending on $L$ and the constant for $\eta$ in (AS2) that
$$
              C_* k u^2/2\ge C_{\rm AS2} K(1+hK)^2
                                               \qquad(u\ge1).
$$
Choose the smallest integer $w$ with $t_w\ge C_* k u^2$. For every fixed $R\ge 2L$, taking $C_B'$ large enough gives $w\ge Rk$ by the upper growth power of $A$. Minimality and the growth power imply
$$
          t_w\le C' k u^2,\qquad A(w)\le (2C'/R)^{1/2} u
$$
with $C'$ independent of $R$. Indeed $w\ge2$ and $wA(w)^2$ grows by at most $2^{1+2\beta}$ from $w-1$. We fix $R$ sufficiently large that
$$
         h_w\le u/(32k),\qquad
            2B A(w)\le\min\{\epsilon hK/2,u/4\},                  \tag{AA5}
$$
where $\epsilon\le1/2$ is the small constant of (AS1) at $\eta$. This fixes $C_B'$.

Choose $c$ uniformly from $[c_0-h_w,c_0+h_w]$ and $T$ uniformly among the integers in $[t_w/2,t_w]$, independently. For $f=c+jh$, $-2\le j\le2$, the center $e=c_0+jh$ belongs to $I_*$. For either $n=k$ or $n=K$,
$$
 \mathbb E_c\frac1{t_w}\sum_{s=1}^{t_w}
             \mathbb P\{|X_n^f(s)|>2B A(w)\}\le4\xi .            \tag{AA6}
$$
Indeed for every $w\le l\le 2w-1-n$ subtract the centered difference of length $l$ starting at $n$ from that of length $l+n$ starting at zero. Use translation and (AA1), averaging over at least $w/2$ choices. No independence is needed between the two differences.

The average over $c,T$ of the sum over these five labels and two lengths of the terminal error probabilities at threshold $2B A(w)$, plus their time averages for $0\le s<T$, is at most $160\xi$ by (AA6) and $X_n^f(0)=0$. Take $\xi$ sufficiently small that a deterministic pair $c,T$ exists with this sum at most $\min(\epsilon,\eta)$. The earlier-time difference in (AS1) passes by the union bound and (AA5). Thus (AS2) applies. With
$$
        a=c-2h,\qquad b=c+2h,\qquad
        d+u/(16k)\le a<b\le d+3u/(8k)
$$
we have, except with probability at most $2\eta$, the following facts in the same slab. Winning inputs $y_a,y_b$ at output zero chosen by a fixed rule at $a,b$ have $y_b-y_a>K$, and $X_k^a(T),X_k^b(T)\le u/4$.

Evolve stationary input of slope $d$, independent of the slab, through it. On this success event suppose the centered stationary output at $k$ relative to zero exceeds $u$. Its winning input $z$ must exceed $y_b$ by the order argument of [158 §3](../158-stationary-power/proof.md). Otherwise the two paths intersect and exchanging suffixes bounds the stationary difference by the affine one at $b$, whose excess over $dk$ is at most $5u/8$. Testing the path from $z$ with affine input at $a$ and that from $y_a$ with stationary input now bounds the centered stationary output difference by
$$
            X_k^a(T)+(a-d)k+
                       Z_z^d-Z_{y_a}^d-(a-d)(z-y_a).
$$
Here the $Z$ variables refer to the input, allowing either sign of the index. Hence $Z_z^d-Z_{y_a}^d>u(z-y_a)/(16k)$. We have $z-y_a>K$ and $y_a$ is independent of the input. Dropping the other restrictions and using spatial and temporal stationarity proves (AA4).

## 2. Absorbing the longer test

Use (OT2) of [275](../275-one-tail/proof.md) with constants $\eta_0,p,C_0,P_0$ for this range and $\beta$. We use its proof's choice of $p$ for which 158 gives $\|Z_k^d\|_p\le C k^\beta$. Set $\eta=\eta_0/4$ (decrease $\eta_0$ to be less than one). Fix
$$
           P\ge\max\{P_0,1/(2(1-\beta))\},\qquad
           0<\lambda<1,\quad C_0\lambda<2^{-P-1}.
$$
For $N\ge1$ set
$$
  G_N(k)=\max\{A(k),\,\sigma^{-P}\sqrt k,\, k^\beta/N\},\qquad
  D_N(J)=\sup_{a\in J,\ k\ge1}\|Z_k^a\|_p/G_N(k).
$$
We first give the argument for $w_0=1$. Each $D_N$ is bounded by $C N$ throughout the fixed range. The functions $G_N$ have the two growth powers required in 275.

Let $J$ have enlargement $J'$ by $10s$ within the range, with $J'$ enlarged by a further $s$ still in $I_*$, $0<s\le\sigma$. At $d\in J'$ use
$$
          u=\big(C_B'+C_2(\sigma/s)^P+\lambda D_N(J')\big)G_N(k).
                                                                  \tag{AA7}
$$
If $u>s k$, then $u\ge C_3 k^\beta$ with $C_3$ as large as needed on choosing $C_2$ sufficiently large. Indeed for $k\ge(C_3/s)^{1/(1-\beta)}$ this follows from $s k$, and at smaller $k$ it follows from $C_2 s^{-P}\sqrt k$. Markov's inequality gives $\mathbb P(Z_k^d>u)\le\eta_0$ in this case.

Otherwise apply (AA4) with $s$ in place of $\sigma$. The dyadic maximum inequality gives
$$
       \Big\|\max_{1\le j\le m}|Z_j^d|\Big\|_p
                                         \le C D_N(J')G_N(m).
$$
Indeed after rounding up to a power of two, the sum of the norms of the level maxima costs a factor at most $2^\beta\sum_{j\ge0}2^{j(1/p-1/2)}$. Using dyadic shells starting at $Lk$, the last probability in (AA4) is at most
$$
  C\lambda^{-p}\sum_{j\ge0}(2^j L)^{-p(1-\beta)} .
$$
Fix $L$ large enough that this is at most $\eta_0/2$, and only then fix $\xi$ and $C_B'$ as in §1. This proves the positive-sign test of (OT3) for every $d\in J'$ and $k\ge1$ with scale (AA7). This scale is the same function of $k$ for all $d\in J'$. Increase $C_B'$ to at least one if necessary.

By (OT2),
$$
        D_N(J)\le C_0C_B'+C_4(\sigma/s)^P+C_0\lambda D_N(J').
$$
Indeed $s^{-P_0}\sqrt k/G_N(k)\le(\sigma/s)^P$. Starting at $I$, enlarge successively by $10s_j$, with $s_j=2^{-j-1}\sigma$ for $j\ge0$. The extra $s_j$ margin exists at every step. The geometric sum converges since $2^P C_0\lambda<1$. For fixed $N$ the iterated terminal term tends to zero, giving $D_N(I)\le C_5(C_B'+1)$.

To obtain precisely (AA3), including the case $w_0>1$, use instead
$$
     G_N(k)=\max\{C_B' A(k),\,C_{w_0}\sigma^{-P}\sqrt k,\, k^\beta/N\}
$$
and replace $C_B'$ in the parentheses of (AA7) by one. At $k<w_0$ the threshold now exceeds $C_3 k^\beta$ for $C_{w_0}\ge\max(1,C_3 w_0^{\beta-1/2})$. At the remaining lengths both lower bounds for §1 and the large-threshold test hold as before. The same argument gives $D_N(I)\le2C_5$ independent of $B,w_0$. Letting $N\to\infty$ proves (AA3) with the stated dependence. This also proves (AA2), by taking compact enlargements inside the open interval and using $A(k)\ge\sqrt k$. $\square$

The square root version of (AA1) for arbitrary unbounded weights remains open here.
