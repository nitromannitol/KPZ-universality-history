# Conditional predictions after a very small horizontal interval

Use i.i.d. uniform $[0,1]$ weights and the selected direction of [01, Corollary 2](../../results/01-moments/proof.md), namely the smallest maximizer of $f(t)+(t-1/2)^2$ with $f(t)=g(t,1-t)$. Let $B$ be its point-to-point Busemann limit, write $W_i^r=\omega_{(i,r)}$, $I_i^r=B((i,r),(i+1,r))$ and $J_i^r=B((i,r),(i,r+1))$. Put $I_i=I_i^0$, $\mu=\mathbb E I_0$ and $\mathcal H=\sigma(I_i:i\ge0)$. Define the event
$$
A_L=\left\{\sum_{i=0}^{L-1}I_i\le L^{-1},\ I_L>L+1\right\}\in\mathcal H\qquad(L\ge1).
\tag{LC15}
$$

**Theorem 6. Proved, author claim pending review.** For every integer $L\ge1$, $\mathbb P(A_L)>0$. For every fixed integer $k\ge1$, $r\ge0$ and real $u>0$,
$$
\lim_{L\to\infty}\mathbb P(I_{-k}^r>u\mid A_L)=1.
\tag{LC16}
$$
In particular, with $\mathcal H_{-k}^-=\sigma(I_i:i\le-k)$, the following hold for every integer $k\ge1$:
$$
\begin{aligned}
\sup_{D\in\mathcal H,\ \mathbb P(D)>0,\ E\in\mathcal H_{-k}^-}
|\mathbb P(E\mid D)-\mathbb P(E)|&=1,\\
\sup_{D\in\mathcal H,\ E\in\mathcal H_{-k}^-,\ \mathbb P(D)\mathbb P(E)>0}
\frac{\mathbb P(D\cap E)}{\mathbb P(D)\mathbb P(E)}&=\infty.
\end{aligned}
\tag{LC17}
$$
For each finite nonempty $F\subset\mathbb Z_{<0}$,
$$
\operatorname*{ess\,sup}\ \mathbb E\left[\sum_{i\in F}(I_i-\mu)\,\middle|\,\mathcal H\right]=\infty.
\tag{LC18}
$$

The positive probability input is [08, Corollary 2](../../results/08-sign/proof.md), which gives the full support of every finite nonnegative horizontal profile by stationarity. The other inputs are the limit representation, recovery, additivity and finite moments in [01](../../results/01-moments/proof.md). The two-coordinate change of variables below controls the conditional law of the weights in a fixed part of the upper-left corner of the interval. It applies directly to conditioning on $A_L$.

## Proof

**1. A row budget, proved.** Corollary 2 of 08 gives positive probability to a relatively open set contained in $A_L$. The identity
$$
I_i^s=W_i^s+(I_i^{s+1}-J_{i+1}^s)^+\le1+I_i^{s+1}
$$
follows from additivity and recovery. Hence on $A_L$ we have $I_L^s>1$ for $0\le s\le L$ and $J_L^s=W_L^s\le1$ on those rows. Let $U_i(s)=B((i,0),(i,s))$. Since all increments are nonnegative,
$$
\sum_{i=0}^{L-1}W_i^s\le\sum_{i=0}^{L-1} I_i^s
=\sum_{i=0}^{L-1}I_i+U_L(s)-U_0(s)
\le s+1\qquad(0\le s\le L).
\tag{LC19}
$$
The event $A_L$ uses only columns with index at least zero by the limit representation.

**2. A fixed corner has small weights, proved.** Write $\mathbb P_L=\mathbb P(\,\cdot\,\mid A_L)$. For every fixed $s\ge0$ and $x\ge0$, $W_x^s\to0$ in $\mathbb P_L$-probability. The assertion at $s=0$ follows from (LC15) and recovery. Suppose it holds for all preceding rows. Fix $0<\delta<1$ and an integer $K>x+1$ with $K\le L$. Let
$$
E_{K,s}=\left\{\sum_{i=0}^{K-1}\sum_{a=0}^{s-1}W_i^a\le\delta/4\right\}.
$$
For each fixed $K$ the induction hypothesis gives $\mathbb P_L(E_{K,s})\to1$.

Consider $A_L\cap E_{K,s}\cap\{W_x^s\ge\delta\}$. For every $x<y<K$ with $W_y^s\le\delta/4$ make the change
$$
(W_x^s,W_y^s)=(v,w)\longmapsto(w,v-\delta/2).
\tag{LC20}
$$
This is an injection on the stated domain and preserves product measure on its image by the unit absolute Jacobian. Both changed sites have column less than $L$. The change preserves $A_L$, as follows.

For every sufficiently distant target in the fixed direction, a path from zero using neither site, both sites, or just the first cannot gain under (LC20). A path using just the second enters row $s$ at a column $j>x$ with $j\le y$. In the original environment, replace its prefix by going straight up from zero to $(0,s)$ and then right to $(y,s)$. The new prefix in the original environment loses at most $\delta/4$ from the earlier rows. On row $s$ the original segment from column zero to $y$ includes both $v,w$, whereas the tested path in the modified environment includes only $v-\delta/2$ at the two specified sites. Every additional site of row $s$ is nonnegative. The original path with this replacement therefore gives at least the tested modified reward. This comparison counts the weight at $(y,s)$ once, using an unchanged continuation beyond that site.

Thus the passage value from zero cannot increase. Passage values from $(L,0)$ and $(L+1,0)$ do not change. Passing to the limit gives (LC15) in the modified field. Every change of variables used here maps an absolutely continuous restriction of the product law to another such restriction, so the point-to-point limits needed before and after a change exist outside null sets.

For $L\ge s$, there are at least $K-x-1-4(s+1)/\delta$ choices for $y$ by (LC19). At an image the number of possible indices $y$ is at most $2(s+1)/\delta$ by (LC19), because the new value there is at least $\delta/2$. Integrating the number of choices using the injections yields
$$
\mathbb P_L(E_{K,s},W_x^s\ge\delta)\le
\frac{2(s+1)/\delta}{K-x-1-4(s+1)/\delta}
$$
when the denominator is positive. Take $L\to\infty$ at fixed $K$ and then $K\to\infty$. This proves the induction step.

**3. The left vertical sum has no remaining positive slack in the limit, proved.** For fixed $s\ge1$, $U_0(s)\to0$ in $\mathbb P_L$-probability. On $A_L\cap E_{K,s}\cap\{U_0(s)>\delta\}$, choose any $0\le y<K$ with $W_y^s\le\delta/4$ and increase $W_y^s$ by $\delta/2$. This is a measure-preserving injection on its domain. To check preservation of $A_L$, consider a path through the changed site. Before entering row $s$ it collects at most $\delta/4$. The rest of its original reward is bounded by the original passage value from $(0,s)$ to the target, since the path can be prefixed horizontally on row $s$ using nonnegative weights. After the change its total is bounded by this latter value plus $3\delta/4$. For sufficiently distant targets along the sequence this is strictly smaller than the original passage value from zero, by the definition of $U_0(s)>\delta$. All other paths are unchanged. As in Step 2, the starts at columns $L,L+1$ are unaffected.

There are at least $K-4(s+1)/\delta$ choices and at most $2(s+1)/\delta$ possible preimage indices, by (LC19). Thus
$$
\mathbb P_L(E_{K,s},U_0(s)>\delta)\le\frac{2(s+1)/\delta}{K-4(s+1)/\delta}
$$
for positive denominator. The same order of limits proves the claim. Nonnegativity then implies $J_0^r\to0$ in $\mathbb P_L$-probability for each fixed $r\ge0$.

**4. Propagation into the unobserved columns, proved.** Every vector of weights in columns with negative index has its original law under $\mathbb P_L$. For each integer $H\ge1$, each $k\ge1$ and each $r\ge0$, domination on a vertical segment followed by a horizontal step gives
$$
I_{-k}^r\ge W_{-k}^r+
\max_{1\le h\le H}\sum_{j=1}^h\bigl(W_{-k}^{r+j}-J_{-k+1}^{r+j-1}\bigr).
\tag{LC21}
$$
For $k=1$ the subtracted terms converge in probability to zero for each fixed $H$ by Step 3. The maximum of the partial sums of the remaining i.i.d. nonnegative uniforms tends to infinity almost surely as $H\to\infty$. This proves (LC16) for $k=1$.

Assume (LC16) at $k-1$ for each fixed row. For every fixed $H$ the event that $J_{-k+1}^{r+j-1}=W_{-k+1}^{r+j-1}$ for all $1\le j\le H$ has probability tending to one under $\mathbb P_L$, by recovery when $I_{-k+1}^{r+j-1}>1$. With these replacements the summands in (LC21) are independent differences of independent uniforms under $\mathbb P_L$. They are centered with variance $1/6$. Their partial sums have supremum $+\infty$ almost surely. For instance the central limit theorem gives probability at least $1/2$ of exceeding each fixed positive level at some time. The unbounded-supremum event then has probability at least $1/2$ and is a tail event, hence has probability one. First let $L\to\infty$ with $H$ fixed, then let $H\to\infty$. This proves the induction.

In (LC17) use $D=A_L$ and $E=\{I_{-k}>u\}$. By (LC16) the conditional probability tends to one at each fixed $u$, and the unconditional probability is positive and tends to zero as $u\to\infty$. For (LC18) choose one $-k\in F$. The conditional expectation on $A_L$ of the sum is at least $u\,\mathbb P_L(I_{-k}>u)-|F|\mu$. Let $L\to\infty$ and then $u\to\infty$.

## Scope

The first display of (LC17) is the reverse $\phi$-mixing coefficient, and the second implies an infinite $\psi$-mixing coefficient at each separation. The essential supremum in (LC18) does not give a lower bound on the $L^2$ growth of the natural predictor. In fact $\mathbb P(A_L)\le L^{-L}$ since each of the first $L$ fresh uniforms must be at most $1/L$. The dyadic $L^2$ predictor estimate and the Brownian limit remain open.
