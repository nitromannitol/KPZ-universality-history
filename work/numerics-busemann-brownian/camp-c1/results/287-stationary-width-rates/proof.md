# Quantified spatial and shape estimates near the improved exponents

Take the full i.i.d. class of [284](../284-stationary-power-gain/proof.md) with a finite absolute moment $r>5$ and top mass below $p_c$. Use the notation there. For $x$ sufficiently large and a constant $B>0$ put
$$
 L_B(x)=
 \begin{cases}
   (\log x)^B & 5<r<6,\\
   \exp\!\big(B\sqrt{\log x\log\log x}\big) & r=6,\\
   \exp\!\big(B(\log\log x)^2\big) & r>6 ,
 \end{cases}\qquad
      \beta_*=\max\big(\tfrac12,\tfrac2{r-2}\big),\qquad
      \sigma_*=(1-\beta_*)/(2\beta_*).
$$

**Theorem.** Locally uniformly in $d$, for $p>2$ and $C,B<\infty$ we have for large $k$
$$
    \left\|\max_{|j|\le k}|Z_j^d|\right\|_p+\sqrt{k q_k^d}
                               \le C k^{\beta_*} L_B(k).          \tag{WR1}
$$
In the open direction segment $f'$ has local modulus bounded for small $s$ by
$$
                         C s^{\sigma_*} L_{B'}(1/s)              \tag{WR2}
$$
for some finite $B'$. The constants inside $L$ can be chosen depending only on $r$. No upper bound on the support is assumed.

## 1. A sufficient condition on the rate

Use $\bar\beta=5/6$ and take a function $F$ on $[1,\infty)$ satisfying (VQ1) of [273](../273-variable-quantile/proof.md) at $\bar\beta$. Suppose for all sufficiently large integers $k$, with $\ell=\log k$, there is an integer $n\in[k^{99/100},k]$ such that
$$
     k^2\ell^{110}(k/n)^{r\bar\beta}\le F(k)^{r-2},\qquad
             \ell^{31}\sqrt{k/n}\,F(n)\le F(k).                  \tag{WR3}
$$
Then (WR1) follows with rate $C F(k)$ on the right.

Fix a compact label interval $I$ and work on its enlargement by fifteen on both sides with additional room for constants in [286](../286-logarithmic-width/proof.md). Use [275](../275-one-tail/proof.md) with exponent $\bar\beta$ and constants $\eta_0,C_0,P_0,p$ as in [284 §2](../284-stationary-power-gain/proof.md). As there, one has $\|Z_k^d\|_p\le C k^{\bar\beta}$ on this compact by [158](../158-stationary-power/proof.md). For $N\ge1$ set
$$
      G_N(w)=\max\{F(w),w^{\bar\beta}/N\},\qquad
        B_N(J)=\sup_{a\in J,\ k\ge1}\|Z_k^a\|_p/G_N(k).
$$
Then $G_N$ satisfies (VQ1) and both requirements in (WR3) at the same pair $n,k$, since its ratio $G_N(n)/G_N(k)$ is at most $F(n)/F(k)$. The suprema are bounded by $C N$ at fixed $N$.

Consider $J$ with enlargements $J'$ by $10s$ and $J''$ by $13s$, both within the working compact, $0<s\le1$. Write $B_*=B_N(J'')$ and take
$$
                        A=C_1(1+B_*)G_N
$$
on all lengths. This passes (VQ1)–(VQ2) on $J''$ for a fixed large $C_1\ge1$, by the dyadic maximum inequality (the cost ratio at each level is at most a constant times $2^{j(1/p-1/2)}$ at level $j$). The first inequality of (WR3) also holds with $A$ on the right. Since $A(n)\ge(n/k)^{\bar\beta}A(k)$, this gives the volume test of (LW1) in 286. Its last inequality follows from the second one of (WR3).

Fix $P\ge\max(7,P_0)$, $0<\lambda<1$ so small that $2^P C_0\lambda<1/2$, and use for $d\in J'$ the threshold
$$
               u=(C_2 s^{-P}+\lambda B_*)G_N(k),\qquad C_2\ge1.
$$
We have $u\ge b_0 A(k)$ with $b_0=\lambda/C_1$. Set $\eta=\eta_0/2$. Whenever the hypotheses in 286 apply, (LW2) gives the positive-sign test $\mathbb P(Z_k^d>u)\le\eta_0$ on choosing $D$ large enough. In fact the dyadic maximum bound at length $m$ is $C B_*G_N(m)$ in $p$-norm, so the longer test in (LW2) costs at most
$$
            C\lambda^{-p}\sum_{j\ge0}(2^j D)^{-p(1-\bar\beta)}
$$
as in 284. This choice precedes $C_2$ and is uniform in $B_*$, including the immediate case $B_*=0$.

For sufficiently large $k$ independent of $N,J,s$, if $A(k)>k^{11/12}$ or $u>k^{1-1/20}$, then $u\ge c k^{11/12}$ and the test follows from the moment at power $\bar\beta$. Otherwise when $k\ge s^{-20}$ and above a fixed cutoff, the slope margin from $J'$ to $J''$ suffices and all tests of 286 apply. To cover the remaining $k$ enlarge $C_2$ for the same Markov bound. Indeed if $k<s^{-20}$ then $k^{\bar\beta-1/2}\le s^{-20/3}\le s^{-P}$, and bounded lengths are covered by a constant. This proves (OT3) of 275 for every label in $J'$ and every length at the common threshold function.

By (OT2), $B_N(J)\le C_3 s^{-P}+C_0\lambda B_N(J'')$. Starting at $I$ enlarge with $s=2^{-j-1}$ at step $j\ge0$. The iterates fit the working compact and have a finite upper bound at each fixed $N$. The geometric sum gives $B_N(I)\le C_4$ uniformly in $N$, proving the asserted single-increment bound on letting $N\to\infty$. Apply the same dyadic maximum inequality and $(k+1)q_k^d\le\mathbb E|Z_k^d|^2$ from 284 to finish the claim.

## 2. Choosing the lengths

Use $F(x)=x^{\beta_*}L_B(x)$ for large $x$. The logarithmic derivative with respect to $\log x$ is between $1/2$ and $\bar\beta$ for $x\ge x_0$ sufficiently large as $\beta_*<\bar\beta$ and the added term is positive tending to zero. Extend to $1\le x\le x_0$ by the matching multiple of $x^{1/2}$. This gives (VQ1).

For $5<r<6$, choose $p_1>31/(\beta_*-1/2)$ and $B$ with
$$
                        B(r-2)>110+p_1r\bar\beta.
$$
Use $n=\lfloor k/\ell^{p_1}\rfloor$. Then $F(k)^{r-2}=k^2\ell^{B(r-2)}$, sufficient for the first test. The ratio of $F(k)$ to $\sqrt{k/n}F(n)$ is at least $(k/n)^{\beta_*-1/2}$, sufficient for the second.

For $r=6$ put $y=\sqrt{\ell\log\ell}$, $n=\lfloor k\exp(-y)\rfloor$. The first inequality of (WR3) follows for large $k$ from $4B>6\bar\beta$, since $\log(k/n)=y+o(1)$. For the second,
$$
    \sqrt{\ell\log\ell}
           -\sqrt{(\log n)\log\log n}
                          =(\tfrac12+o(1))\log\ell .
$$
This follows by the mean value theorem since $y=o(\ell)$. Thus $B>64$ suffices for both.

For $r>6$ choose $0<\tau<1/100$ with $2+r\bar\beta\tau<(r-2)/2$ and take $n=\lfloor k^{1-\tau}\rfloor$. This gives the first inequality of (WR3) for all sufficiently large $k$. The difference
$$
       (\log\ell)^2-(\log\log n)^2
             =\big(2\log(1/(1-\tau))+o(1)\big)\log\ell
$$
gives the second one on taking $2B\log(1/(1-\tau))>31$. In all three cases $n\ge k^{99/100}$ eventually. This proves (WR1).

## 3. Inversion

On a compact containing the slopes of the desired direction interval with fixed margin use $A=C_5 F$, with $C_5\ge1$ sufficiently large by (WR1). By (VQ7) of 273, $m(d,A(w)/w)\ge c/A(w)^2$ for large real $w$. For small $s$ choose $A(w)^2=c/(2s)$. Then $w\le C/s$ and
$$
                w\ge c' s^{-1/(2\beta_*)} L_B(C/s)^{-1/\beta_*}
$$
by the formula for $F$. A pair of directions at distance at most $s$ has slope difference at most $2A(w)/w$ by taking the midpoint in slope, using strict order from [149](../149-strict/proof.md). This implies (WR2), increasing $B'$ to absorb the exponent $1/\beta_*$ and the fixed constant in the argument of $L_B$. $\square$

In particular the rate above six moments is still larger asymptotically than every fixed logarithmic power times $\sqrt k$. This does not give (UM1).
