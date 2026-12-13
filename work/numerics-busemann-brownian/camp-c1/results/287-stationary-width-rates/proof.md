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
