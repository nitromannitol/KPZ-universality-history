# Conditional smoothing of separated horizontal block sums

Use the uniform Busemann model, $t$, $\rho=t/(1-t)$ and $S$ of [the stationary profile estimate](stationary.md). In particular $S(a,n)=B(ae_1,(a+n)e_1)-n\mu_1$. Fix an integer $k\geq1$, integer starts $x_0<\cdots<x_k$ at successive distances at least $N$, and put
$$
 Z_j=S(x_{j-1},x_j-x_{j-1})\qquad(1\leq j\leq k).
$$
Let $\mathcal F_T$ denote the weights on rows at least $T$. Write $d_{\rm TV}$ for total variation distance of probability measures, with maximum one, $\tau_u P$ for the law translated by $u$, and $\operatorname{Var}_{\mathbb R}p$ for total variation of a density as a function on the real line. For $N$ large set $r=\lfloor N/64\rfloor$.

**Theorem 8. Author proof, pending review.** For every $A>0$ there are constants $c,C>0$ depending on $k,A$ and the fixed model such that for all sufficiently large $N$ and integers
$$
 N\leq T\leq c N^{4/3}\log(2N)^{-1/3}
$$
the following holds. Set $a=\sqrt{T/N}$,
$$
 \epsilon=C N^{-A}+2(k+1)\mathbb P\big(|S(0,r)|\geq c N^2/T\big).
 \tag{LSM1}
$$
Given $\mathcal F_T$, there is a law $Q$ of a vector $(Y_{j-1}-Y_j)_{1\leq j\leq k}$ obtained from conditionally independent real variables $Y_0,\ldots,Y_k$ with conditional densities satisfying
$$
 \|p_i\|_\infty+\operatorname{Var}_{\mathbb R}p_i\leq C/a\qquad(0\leq i\leq k)
 \tag{LSM2}
$$
such that, for $P=\mathcal L(Z\mid\mathcal F_T)$,
$$
 \mathbb E d_{\rm TV}(P,Q)\leq\epsilon\,.
 \tag{LSM3}
$$
One may replace $\mathcal F_T$ in (LSM2)–(LSM3) by the sigma field of all weights outside the union of the $k+1$ strips
$$
 \mathcal R_i=\{(x,y)\in\mathbb Z^2:0\leq y<T,\ |x-x_i-\rho y|\leq r\}.
$$
In either version, for $s\geq0$,
$$
 \begin{aligned}
 \mathbb E\sup_{|u|_\infty\leq s} d_{\rm TV}(P,\tau_uP)
 &\leq 2\epsilon+C s/a,\\
 \mathbb E\sup_{v\in\mathbb R^k}P(v+[-s,s]^k)
 &\leq \epsilon+C(s/a)^k .
 \end{aligned}
 \tag{LSM4}
$$
For any integer sequence $T_N/N\longrightarrow\infty$, both left sides in (LSM4) for $P=\mathcal L(Z\mid\mathcal F_{T_N})$ tend to zero at each fixed $s<\infty$, uniformly in the starts at successive distances at least $N$. No rate of horizontal ergodic convergence is required for this limit.

The proof uses the prefix comparison in [the proof of (LB3)](stationary.md), which we adapt to a threshold on four translated blocks in the two-endpoint case. The inputs are [01, Corollary 2 and (M3)](../../main/results/01-moments/proof.md), including the version 1 differentiability input there, and [05, (B7) and (B9)](../../main/results/05-slab/proof.md). We do not apply a variance or moment inequality to the approximate law in total variation.

## Proof

**Step 1. Restriction to the strips.** Define the heights
$$
 H_i=B((x_i,0),(0,T))+x_i\mu_1
   =x_i\mu_1+\max_{l\geq x_i}\{G_{x_i,T}(l)+B((l,T),(0,T))\}.
$$
The maximum is (B9) of 05, with $G_{x_i,T}(l)$ the greatest sum through the last vertex $(l,T-1)$ before entering row $T$. Its maximizing path is a recovering prefix. By additivity $Z_j=H_{j-1}-H_j$. Let $\bar H_i$ be the same maximum restricted to paths with every counted vertex in $\mathcal R_i$. This is a maximum of finitely many scores. It is nonempty, since one can follow the columns $x_i+\lfloor\rho y\rfloor$ with horizontal segments at each successive row, within distance $1+\rho$ of the ray. Each restricted prefix has between $T$ and $C_1 T$ counted vertices. The strips are disjoint because $2r<N$. Hence the restricted heights are conditionally independent under either of the stated conditionings. The terminal rewards use only weights in rows at least $T$.

Except on an event of probability at most $C N^{-A}$, every recovering prefix from these $k+1$ starts remains in its strip if the two inequalities
$$
 |S(x_i,r)|< c_2 N^2/T,\qquad |S(x_i-r,r)|<c_2 N^2/T
 \tag{LSM5}
$$
hold at each start. For this claim use (B7) of 05 to restrict the first entrance column at height $T$ to at most $x_i+T\log^{12}(2N)$, simultaneously over $i$. Consider all comparable vertices $(x,y)$ on rows $0$ through $T$ with $x_i\leq x\leq x_i+T\log^{12}(2N)$, from the three starts $(x_i,0),(x_i\pm r,0)$. The passage values differ from their shapes by at most $C_{A,k}\sqrt{(1+m)\log(2N)}$ at length $m$ except on another event of probability $C N^{-A}$ by (M3). The union is over polynomially many displacements, irrespective of the distance of the starts from the origin.

If a recovering prefix visits such a vertex with $d=|x-x_i-\rho y|\geq r$, let $\delta$ be the sign of $x-x_i-\rho y$. As in (LB4), moving the start to $x_i+\delta r$ towards the vertex's ray decreases the shape deficit by at least $c_3 r d/(T+d)$. This is at least $c_4 N^2/T$ for $d\leq T$ and at least $c_5 N$ for $d>T$. In the first range the passage errors are at most $C\sqrt{T\log(2N)}$, absorbed by choosing the constant in the upper bound on $T$ small. In the second range they are $O(\sqrt T\log(2N)^{13/2})=o(N)$. By recovery and domination, the centered cocycle from $x_i$ to $x_i+\delta r$ on row zero is bounded above by the centered passage difference to the common vertex. This gives an upper bound $-c_6 N^2/T$, using $T\geq N$. For $\delta=1$ the cocycle is $S(x_i,r)$ and for $\delta=-1$ it is $-S(x_i-r,r)$. This contradicts (LSM5) for small $c_2$. Decrease the constant $c$ in the statement to cover both choices. Stationarity and a union bound give a coupling of $Z$ and $(\bar H_{j-1}-\bar H_j)_j$ with error probability at most the expression in (LSM1), leaving the constant $C$ free to increase. The expected conditional total variation distance is bounded by this same probability under either conditioning.

**Step 2. Densities of the restricted scores.** In one strip of size $m$ write the uniforms as $\Phi(G_v)$ with independent standard normals and standard normal distribution function $\Phi$. Write
$$
 g=m^{-1/2}\sum_{v\in\mathcal R_i}G_v,\qquad z_v=G_v-g/\sqrt m\,.
$$
Then $g$ is standard normal independent of the vector $z$. We have $c_7NT\leq m\leq C_7NT$. Set $D=C_8\sqrt{\log(2N)}$ with $C_8$ large enough that $\mathbb P(|g|>D)\leq N^{-A-2}$. Call $z$ good if every restricted prefix has at least $T/2$ counted sites with $|z_v|\leq C_9$. Then $\mathbb P(z\text{ is not good})\leq C N^{-A-2}$. Indeed on $|g|\leq D$ a violation requires some prefix with at least $T/2$ sites having $|G_v|>C_9-1$, since $D/\sqrt m\leq1$. For any fixed prefix of length at most $C_1T$ this has probability at most $2^{C_1T}\mathbb P(|G_v|>C_9-1)^{T/2}$. There are at most $(1+C_1 T)2^{C_1T}$ prefixes, so a large enough fixed $C_9$ gives an exponentially small bound.

For fixed good $z$ and fixed terminal rewards, on $[-D,D]$ the restricted height is a maximum $F(g)$ of smooth functions $f$ indexed by paths. Each is a constant plus a sum of $\Phi(z_v+g/\sqrt m)$. Writing $a=\sqrt{T/N}$, differentiation gives uniformly there
$$
 c_{10} a\leq f'(g)\leq C_{10} a,\qquad |f''(g)|\leq C_{10}/N.
$$
The lower bound uses the good sites and the positive minimum of $\Phi'$ on $[-C_9-1,C_9+1]$. Thus $F$ is strictly increasing and has the same two bounds on its difference quotients. The function $F(g)+C_{10}g^2/(2N)$ is convex as a maximum of convex functions. Taking its monotone right derivative and subtracting $C_{10}g/N$ shows that $F'$ has a version of variation at most $C(a+D/N)\leq C'a$. In detail the monotone part has variation at most the difference between its upper and lower bounds, at most $2C_{10}(a+D/N)$. The subtracted linear term adds at most $2C_{10}D/N$.

Take $g$ with its normal law conditioned on $|g|\leq D$. The image under $F$ has density, for almost every $g$ in that interval,
$$
 p(F(g))=\frac{\Phi'(g)}{\mathbb P(|g|\leq D)F'(g)}.
$$
The change of variables is valid since $F$ and its inverse are Lipschitz on their intervals. The reciprocal derivative has supremum at most $C/a$ and variation at most $C/a$ by the lower derivative bound and the variation estimate. The normal density has bounded supremum and variation. Taking the product, changing the independent variable monotonically and accounting for the jumps to zero at the endpoints proves (LSM2).

Use the normal law in the strip conditioned on good $z$ and $|g|\leq D$. This changes its law in total variation by at most $C N^{-A-2}$, uniformly in the terminal data. The mixture over such $z$ retains the bounds on the density, by integration of the variation inequality, or equivalently its distributional derivative bound. This constructs $Y_i$ for each $i$, with independent choices over the strips. The sum of the changes in total variation is at most $C(k+1)N^{-A-2}$. Combining with Step 1 proves (LSM3).

**Step 3. Translating and integrating the densities.** For $u\in[-s,s]^k$ translate $Y_0$ by zero and $Y_j$ by $-\sum_{l=1}^j u_l$. This translates the output by $u$. The cost in total variation of a translation of a density $p$ by $w$ is at most $|w|\operatorname{Var}_{\mathbb R}p/2$ by integration of the absolute derivative measure on intervals of length $|w|$. Product laws cost at most the sum, by changing one factor at a time. Total variation decreases under taking the differences. Hence $d_{\rm TV}(Q,\tau_uQ)\leq C s/a$. Also $Q$ has a density bounded by $(C/a)^k$ by conditioning on $Y_0$ and using the triangular linear map from the remaining heights to differences, of absolute determinant one. This bounds the mass of any box by $C(s/a)^k$. The triangle inequality proves (LSM4). For measurability, the conditional law $P$ has a density almost surely. Given all weights except the $k+1$ initial weights at the starts, the original heights are those independent uniforms plus fixed shifts and nondecreasing maxima of alternatives via later starts. More explicitly, in decreasing order of the starts, the height at each is its own initial weight plus a function of only the later starts' weights and the fixed data. This is a triangular sequence of translations of independent densities. The difference vector therefore has a density as well, and this persists under the two coarser conditionings. Translations of a density are continuous in $L^1$, so both suprema in (LSM4) can be taken over countable dense sets.

**Step 4. Arbitrary taller slabs.** For fixed $R>1$ let $T=\lfloor RN\rfloor$. The probability in (LSM1) tends to zero as $N\to\infty$ by horizontal ergodicity from 01, since $N^2/(Tr)$ is bounded below by a positive constant depending on $R$. Eventually $T_N\geq T$. The law conditioned on $\mathcal F_{T_N}$ is then the conditional average of the law conditioned on $\mathcal F_T$. The two quantities inside the expectations in (LSM4) are convex in that law, directly by integration and the triangle inequality. Their expectations for $\mathcal F_{T_N}$ are therefore bounded by the estimates at $T$. Take $N\to\infty$ and then $R\to\infty$, giving both limits.

## Scope

The conclusion is an averaged translation and concentration estimate for the conditional laws at growing block lengths. It does not give quantitative decay for the tail probability in (LSM1) at polynomially increasing $T/N$. Total variation of the approximating laws alone also gives no control of unbounded centered covariance terms, so the estimate in [05, (B4)](../../main/results/05-slab/proof.md) is still missing.
