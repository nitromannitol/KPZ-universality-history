# A one-sided tail comparison on the characteristic

Use the direction and model in [the characteristic cost estimate, (CH1)–(CH2)](characteristic.md), with $\rho=t/(1-t)$. Let $B$ be the point-to-point cocycle, let $\mu$ be its mean vector and put
$$
 X_{m,\theta}=B(0,(\lfloor\rho m+\theta\rfloor,m))-
              \mu_1\lfloor\rho m+\theta\rfloor-\mu_2m
        \qquad(m\geq1,\ 0\leq\theta<1).
$$
Use the cost and width $C_m,w_m$ of [(AB2)](boxes.md), and $v(n)=\operatorname{Var}B(0,ne_1)$. All statements have author status pending checks. For $p>0$ write $\|Z\|_{p,\infty}=\sup_{u>0} u\,\mathbb P(|Z|>u)^{1/p}$.

**Theorem 1.** Suppose for some $m\geq1$, $0<\alpha<1$ and $D>0$ that
$$
 C_{2^j m}\leq D 2^{j\alpha}\qquad(j=0,1,\ldots).
\tag{LT1}
$$
Then uniformly in $\theta$,
$$
 \mathbb P\{X_{m,\theta}<-z C_m\}\leq C e^{-cz}\quad(z\geq0),
 \qquad \|X_{m,\theta}\|_{1/\alpha,\infty}\leq C_\alpha D.
\tag{LT2}
$$
In particular, under a global variance bound $v(n)\leq C_0 n$ for $n\geq1$ we have
$$
 \|X_{m,\theta}\|_{3,\infty}\leq C' m^{1/3},
 \qquad \|X_{m,\theta}\|_{2,\infty}\leq C'\sqrt{w_m}.
\tag{LT3}
$$
The constants in (LT3) may depend on $C_0$.

## Proof

**Step 1. A deterministic inequality, proved.** For $u\geq s\geq0$ and real $x,y$,
$$
 (x-u)^++(y-u)^+
 \leq (x+y-u+s)^++(-x-s)^++(-y-s)^+ .
\tag{LT4}
$$
If both $x,y$ exceed $u$, the first term on the right suffices. If just $x$ does so, use $x-u=(x+y-u+s)+(-y-s)$, and symmetrically for $y$. The remaining case is immediate.

**Step 2. Adding consecutive increments, proved.** The moment, centering and domination inputs are [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md) at the scope in [the box proof](boxes.md). In particular $X_{h,\theta}$ is bounded below by the ordinary reward to the given displacement with first entrance at height $h$. Thus (CH2) proves the first inequality in (LT2) for all heights $h$ independently of (LT1). Because $X_{h,\theta}$ is centered,
$$
 \mathbb E(X_{h,\theta})^+\leq C C_h,\qquad
 \mathbb E(-X_{h,\theta}-s)^+\leq C C_h e^{-c s/C_h}\quad(s\geq0).
\tag{LT5}
$$

Fix an integer $k\geq1$. Along the vertices
$$
 z_i=(\lfloor\rho i m+\theta\rfloor, i m),\qquad 0\leq i\leq 2^k
$$
the centered increment from $z_i$ to $z_{i+2^j}$ has the law of $X_{2^j m,\theta_i}$ where $\theta_i$ is the fractional part of $\rho i m+\theta$. We use the inequality (LT4) on the actual two consecutive equal-length increments along this list. First average over $\theta$ uniform on $[0,1)$. Every $\theta_i$ then has this same law. Thus
$$
 G_j(u)=\int_0^1\mathbb E(X_{2^j m,\theta}-u)^+\,d\theta
$$
satisfies, by (LT4), (LT5) and additivity,
$$
 G_j(u)\leq\tfrac12 G_{j+1}(u-s)+C C_{2^j m} e^{-cs/C_{2^j m}}
 \qquad (0\leq s\leq u).
\tag{LT6}
$$

**Step 3. The positive tail, proved under (LT1).** Put $u=D2^{k\alpha}$ and choose $\beta\in(0,\alpha)$. Take $s_j=c_\beta u 2^{-\beta(k-j)}$ for $0\leq j<k$, with fixed $c_\beta>0$ small enough that their sum is at most $u$. Iterate (LT6) subtracting $s_j$ at step $j$. By (LT1) and (LT5),
$$
 G_0(u)\leq C D 2^{-(1-\alpha)k}
 \left(1+\sum_{l=1}^k 2^{(1-\alpha)l}
               \exp\{-c'_\beta 2^{(\alpha-\beta)l}\}\right)
 \leq C_\alpha D 2^{-(1-\alpha)k}.
$$
Hence the average over $\theta$ of $\mathbb P(X_{m,\theta}>2u)$ is at most $C_\alpha 2^{-k}$.

By additivity, changing $\theta$ can affect $X_{m,\theta}$ by at most the absolute value of a centered horizontal unit increment at the terminal row. Every finite moment of that variable is bounded uniformly in $m$ by 01. Taking a moment at least $1/\alpha$ gives probability $O_\alpha(2^{-k})$ that it exceeds $u$, since $D\geq C_m\geq1/4$. It follows that the probability of exceeding $3u$ has the same bound at every fixed phase. Monotonicity between consecutive thresholds, and the trivial probability bound for thresholds below the first one, give the claimed weak moment for the positive part. The negative part already has the stronger estimate in (LT5).

**Step 4. Consequences, proved under the global linear upper bound.** By [(AV2) and (AV3)](equivalence.md), $C_l\leq C\sqrt{w_l}$ and $C_l\leq C l^{1/3}$ at every height $l$. The latter gives (LT1) with $\alpha=1/3$ and $D=C m^{1/3}$. The former and [(SW2)](shape-width.md) give (LT1) with $\alpha=1/2$ and $D=C\sqrt{w_m}$. Apply (LT2) to obtain (LT3).

## What remains

The bound on the positive part requires growth of the costs at future heights. The two bounds in (LT3) use different scales. The weak second moment at scale $\sqrt{w_m}$ does not by itself give a second moment at that scale when $w_m$ is much smaller than $m^{2/3}$.
