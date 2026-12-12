# A maximal displacement bound from a linear variance upper bound

Use i.i.d. uniform $[0,1]$ vertex weights, shape $g$, the smallest maximizer $t$ of $g(t,1-t)+(t-1/2)^2$, and the point-to-point Busemann limit $B$ in direction $(t,1-t)$. Write $\mu_i=\mathbb E B(0,e_i)$, $\rho=t/(1-t)$ and
$$
 \bar B(z,w)=B(z,w)-\mu\cdot(w-z),\qquad
 v(n)=\mathbb E\bar B(0,ne_1)^2.
$$
Use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) including its preprint input, [the estimates (AD4) and (AD5)](../../main/notes/diffusivity/REPORT.md) and their recorded author inputs. The selected tangent has the quadratic deficit required there. Let $\Gamma_0$ be the path from zero following recovering steps, unique almost surely by the independent continuous weights at the two successors conditional on later levels. Set
$$
 D_T^{\rm path}=\max\{|x-\rho y|:(x,y)\in\Gamma_0,\ 0\leq y<T\}.
$$
The maximum is over finitely many vertices since the initial run bound at every starting site excludes an infinite horizontal run.

**Theorem 1.** Author proof under the additional assumption $v(n)\leq C_0 n$ for every $n\geq1$. For all positive integers $s,T$,
$$
 \mathbb P(D_T^{\rm path}\geq s)
 \leq C\frac{T^{2/3}\log^4(2T)}{s}. \tag{FM1}
$$
In particular $\mathbb E D_T^{\rm path}\leq C T^{2/3}\log^5(2T)$.

**Corollary 2.** With the same assumptions, let $\mathcal R_T$ be all weights on rows at least $T$. The entire rays $(I_i:i<-s)$ and $(I_i:i\geq0)$, where $I_i=B(ie_1,(i+1)e_1)$, have a coupling to conditionally independent rays with the same conditional marginal laws given $\mathcal R_T$, keeping $\mathcal R_T$ fixed. Its unconditional probability of any mismatch is at most the right side of (FM1) after increasing $C$. In particular $T=\lfloor s^{3/2-\delta}\rfloor$ gives an error $O_\delta(s^{-2\delta/3}\log^4(2s))$ for each fixed $0<\delta<3/2$.

The proof uses two martingales. A tilted maximum in the prefix of the path is bounded by a forward conditional expectation. At first crossing, the vertex at each possible height takes one of two deterministic positions. A reverse conditional expectation bounds the centered remaining cocycle from these vertices, simultaneously over heights. Anchoring the remaining cocycle at a shifted terminal point leaves an ordinary horizontal sum at the terminal row.

## Proof of Theorem 1

**Step 1. Fixed-height inputs, proved at the scope of (AD4)–(AD5).** For $m\geq1$ and $k\geq0$ let
$$
 R_m(k)=L(0,(k,m-1))+\omega_{(k,m-1)}-\mu_1 k-\mu_2m,
 \quad U_m=\max_{k\geq0}R_m(k),\quad J_m\in\operatorname{argmax}_{k\geq0}R_m(k),
$$
where $L$ omits the terminal weight. These scores include all weights before the vertical step first reaching row $m$. Set $k_m=\lfloor\rho m\rfloor$, $F_m(k)=\bar B((k_m,m),(k,m))$ and $H_m=\bar B(0,(k_m,m))$. The entrance column $K_m$ of $\Gamma_0$ attains $H_m=\max_k(R_m(k)-F_m(k))$ by domination and recovery. Write
$$
 D_m=1+\mathbb E|F_m(K_m)|+\mathbb E|U_m|,\qquad
 Y_m=1+\mathbb E|K_m-\rho m|+\mathbb E|J_m-\rho m|.
$$
For small $\lambda>0$ and $\sigma\in\{-1,1\}$ define
$$
 A_m^\sigma=\max_{k\geq0}\{R_m(k)+\sigma\lambda(k-\rho m)\}.
$$
The two bounds (AD4) and (AD5), with the absolute-moment estimate directly preceding (AD4), give
$$
 Y_m\leq 1+C(D_m+\lambda^2m)/\lambda,\quad
 \mathbb E|A_m^\sigma|\leq C(D_m+\lambda^2m),\quad
 D_m\leq C\sqrt{Y_m}\log^{5/2}(2m).
$$
The constants are uniform over all sufficiently small $\lambda$ by quadratic support. Indeed (AD4) uses the deterministic comparison
$\mu_1k+\mu_2m-g(k,m)\geq\lambda|k-\rho m|-C\lambda^2m$.
No assumption on the shape at other directions is needed. The inequality $-F_m(J_m)\leq H_m-U_m\leq-F_m(K_m)$ and $\mathbb E F_m(J_m)=0$ give $\mathbb E|H_m|\leq 3D_m$.

Using a fixed small $\lambda$ first gives $Y_m\leq C(m+D_m)$, hence $D_m\leq C(\sqrt m\log^{5/2}(2m)+\log^5(2m))$ by absorption. In particular $D_m\leq m$ at large $m$. Now $\lambda=c\sqrt{D_m/m}$ with $c>0$ sufficiently small gives $Y_m\leq C\sqrt{mD_m}$. Substituting into the bound on $D_m$ proves, also at small $m$ by increasing constants,
$$
 D_m\leq C m^{1/3}\log^{10/3}(2m),\qquad
 Y_m\leq C m^{2/3}\log^{5/3}(2m). \tag{FM2}
$$
We shall also use $\mathbb P(J_m\geq k)\leq C e^{-c k}$ for $k\geq C_1 m$. This is [03, Step 1](../../main/results/03-exits/proof.md). For such $k$ the quadratic support gives a linear deficit in $k$. Compare with the score at zero and sum the exponential upper bounds from (M3) over the farther candidates. In particular if the maximum is restricted to $k\leq C_1 T$ for $m\leq T$, both its absolute first moment and the expected absolute displacement of its maximizing column from $\rho m$ satisfy the bounds of (FM2) for $D_m,Y_m$, respectively. Indeed the restricted and unrestricted choices coincide on $J_m\leq C_1T$ by uniqueness, and on the remaining event the restricted absolute score and displacement are at most $C T$, while the unrestricted ones are at most $C(J_m+m)$.

**Step 2. Forward conditional expectations, proved.** Fix $T\geq1$, write $L_T=\log(2T)$, and take $\lambda=cT^{-1/3}$ with fixed sufficiently small $c>0$. Use $\mathcal F_m=\sigma(\omega_{(x,y)}:0\leq y<m)$ and $A_0^\sigma=0$. Concatenating a maximizing prefix for $A_m^\sigma$ with an ordinary maximizing path over the next $T-m$ rows from its entrance vertex gives
$$
 A_m^\sigma\leq \mathbb E[|A_T^\sigma|\mid\mathcal F_m]+C T^{1/3}L_T^4
       \qquad(0\leq m\leq T). \tag{FM3}
$$
Indeed the second piece, conditionally on $\mathcal F_m$, has expected tilted score at least $-D_{T-m}-\lambda Y_{T-m}$ by independence and translation invariance, with zero cost at $m=T$. Apply (FM2). The terminal absolute moment in (FM3) is also at most $C T^{1/3}L_T^4$ by Step 1.

**Step 3. Reverse conditional expectations, proved.** For $b\in\mathbb Z$ put $a_b=(k_T+b,T)$ and $H^b(z)=\bar B(z,a_b)$. For each $0\leq y<T$ choose any deterministic integer $x_y^b$ with $|x_y^b-b-\rho y|\leq1$, and let $z_y^b=(x_y^b,y)$. Take a fixed $C_2>C_1+\rho+3$ and define
$$
 W_b=\max_{x\in\mathbb Z,\ |x-b|\leq C_2 T}
            \{H^b((x,0))-\lambda|x-b|\}.
$$
We claim
$$
 \mathbb E W_b^+\leq C T^{1/3}L_T^4,\qquad
 H^b(z_y^b)\leq\mathbb E[W_b^+\mid\mathcal R_y]+C T^{1/3}L_T^4
 \quad(0\leq y<T), \tag{FM4}
$$
where $W_b^+=\max(W_b,0)$ and $\mathcal R_y$ is the sigma field of weights on rows at least $y$.

For the first bound $H^b((b,0))$ has the law of $H_T$. Differences in $x$ are centered horizontal sums. Put $M_l=\max_{|x-b|\leq l}|\bar B((x,0),(b,0))|$ for positive integers $l$. We have $\mathbb E M_l^2\leq C l\log^2(2l)$ by the variance bound. Indeed round the length up to a power of two and use at most one aligned dyadic interval per length in each prefix on either side. The maximum at one length has squared second norm at most the sum of the interval variances, which is at most $C l$. Add the norms over lengths. Up to distance $d=\lceil T^{2/3}\rceil$ the expected cost is at most $C\sqrt d\log(2d)$. On each annulus $l<|x-b|\leq2l$ with $l=d,2d,4d,\ldots$ up to $C_2T$, the additional expected positive part is at most
$$
 \mathbb E(M_{2l}-\lambda l)^+\leq
 \frac{\mathbb E M_{2l}^2}{\lambda l}\leq C T^{1/3}L_T^2 .
$$
Summing and including $\mathbb E|H_T|$ proves the first assertion.

For $y\geq1$ take paths starting at $(x_y^b-j,0)$ and first entering row $y$ at $z_y^b$, with $0\leq j\leq C_1 T$. Optimize the ordinary centered score jointly over paths and $j$. Call the maximum $V$ and the chosen displacement $J$. The pair is independent of $\mathcal R_y$ and has the law of the restricted ordinary maximum and displacement of Step 1 at height $y$. To check this, the last counted vertex is $z_y^b-e_2$. Send $(u,r)$ to $(x_y^b-u,y-1-r)$ and reverse the paths. The common last counted vertex becomes zero and the candidate starts become $(j,y-1)$, with both endpoints counted. This bijection preserves the product law.

The maximizing start $x=x_y^b-J$ satisfies $|x-b|\leq C_2T$ and $|x-b|\leq1+|J-\rho y|$. Domination and additivity give
$$
 W_b^+\geq H^b(z_y^b)+V-\lambda(1+|J-\rho y|).
$$
The centered cocycle from $z_y^b$ to $a_b$ is $\mathcal R_y$-measurable by the point-to-point representation. Conditional expectation and (FM2) give the second bound of (FM4). At $y=0$ it follows from the definition of $W_b$ and measurability.

**Step 4. First crossing, proved.** Suppose $D_T^{\rm path}\geq s$. The path must visit one of
$$
 z_y^s=(\lceil\rho y+s\rceil,y),\qquad
 z_y^{-s}=(\lfloor\rho y-s\rfloor,y),\qquad 0\leq y<T.
$$
Indeed a first positive crossing uses a horizontal step of unit length. A first negative crossing uses a vertical step and $\rho\leq1$ because $t\leq1/2$ by symmetry of the shape and the smallest-maximizer choice. Thus these choices are deterministic for use in (FM4).

Write $z=(x,y)=z_y^b$ with $b=\sigma s$ at the crossing. Let $P$ be the sum of weights along the recovering prefix to $z$, omitting $z$, minus $\mu\cdot z$. Append a vertical step at $z$. This is a competitor for $A_{y+1}^\sigma$, so
$$
 A_{y+1}^\sigma\geq P+\omega_z-\mu_2+\sigma\lambda(x-\rho(y+1))
             \geq P+\lambda s-C.
$$
Recovery and additivity give $H_T=P+H^b(z)+\bar B(a_b,a_0)$. Consequently
$$
 \lambda s\leq C T^{1/3}L_T^4+|H_T|+|\bar B(a_b,a_0)|
 +\max_{0\leq m\leq T}\mathbb E[|A_T^\sigma|\mid\mathcal F_m]
 +\max_{0\leq m\leq T}\mathbb E[W_b^+\mid\mathcal R_m].
$$
For either maximal term the probability of exceeding $u>0$ is at most the expectation of its terminal variable divided by $u$. For the second term in this pair order the decreasing fields by $m=T,T-1,\ldots,0$. In either case partition at the first index where the conditional expectation exceeds $u$ and integrate over the disjoint events. The same first-moment bound applies to $|H_T|$ by Step 1 and Markov's inequality. For the terminal shift use
$$
 \mathbb P(|\bar B(a_b,a_0)|>\lambda s/6)\leq
       36 v(s)/(\lambda s)^2\leq C T^{2/3}/s .
$$
If the deterministic term is larger than $\lambda s/6$, the right side of (FM1) already bounds one after increasing its constant. Otherwise union bound the four remaining terms for both signs, using (FM3) and (FM4), to obtain (FM1).

Finally $D_T^{\rm path}\leq K_T+\rho T$. The tail of $K_T$ beyond $T^2$ is bounded by $C (u+1) T\exp(-c(u/T)^{1/6})$ at $u\geq T^2$ by [03 (E7)](../../main/results/03-exits/proof.md), with adjusted constants for small $T$. Its sum is bounded uniformly in $T$ since $u/T\geq\sqrt u$ there. Sum (FM1) up to $T^2+\lceil\rho T\rceil$ to obtain the stated mean estimate. $\square$

## Proof of Corollary 2

In the slab $0\leq y<T$ partition the sites into $x<\rho y-s/2$ and the remaining sites. For a left environment refresh the second region and for a right environment refresh the first, using independent fresh weights and retaining the upper rows. The two rays in those copies have the claimed conditional laws. Use (FM1) on the paths from $(-s,0)$ and $(0,0)$ in the original environment and in their respective copies at threshold $\lceil s/2\rceil$ when $s$ is even and $\max(1,\lfloor s/2\rfloor)$ otherwise, taking the trivial bound at $s=1$. Outside the resulting exceptional event all paths for the left ray stay in the first region until reaching row $T$, and those for the right ray stay in the second. This follows by planarity and uniqueness, since disjoint paths preserve the order of their starts and a meeting forces common continuation. Heights relative to a common reference in the upper row are maxima of the collected slab weights plus the terminal cocycle. Comparing the original and new maximizing paths shows equality of the heights on each ray, since both use only unchanged weights and terminal profiles. This gives the claimed coupling and error bound. $\square$
