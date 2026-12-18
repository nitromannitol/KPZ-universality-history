# A criterion using only evolutions of deterministic planes

For $i\in\mathbb Z$ and integral $t\geq0$ consider the real height
$$
 h_i(t+1)=F_{i,t}\big((h_{i+j}(t))_{j\in J}\big)
$$
with $J$ a fixed nonempty finite subset of $\mathbb Z$. The measurable random rules are stationary under spatial translations, use independent identically distributed time layers, and satisfy the spatial independence and resampling assumption of Section 1 of [the local growth draft](../../manuscript/unified/unified.tex). Assume the rules are finite, monotone in all height coordinates and commute with constant shifts. Suppose $F_{0,0}(0)$ has every finite moment. For some deterministic $\tau>0$ assume that almost surely the function
$$
 z\longmapsto\exp\{F_{i,t}((\tau\log z_j)_{j\in J})/\tau\}
 \tag{LA1}
$$
is subadditive on positive vectors.

Write $h^q$ for the solution from $h_i(0)=qi$, $X_t^q(i)=h_i^q(t)-h_0^q(t)-qi$, interpolating linearly. Fix $d\in\mathbb R$. In an open bounded interval about $d$ assume
$$
 \sup_{t\geq0} \|X_t^q(m)\|_k\leq C_k\sqrt m
 \qquad(m\geq1,\ k\geq1)
 \tag{LA2}
$$
uniformly in $q$. For $J=\{-1,0\}$ one can replace the left side by
$$
 \limsup_{l\to\infty}
 \left(\frac1{N_l}\sum_{t=0}^{N_l-1} E|X_t^q(m)|^k\right)^{1/k}
$$
using a common sequence $N_l\to\infty$ for every integral $m,k$ at that $q$. The constants are uniform although the sequence may depend on $q$.

Under these assumptions put
$$
 b(q)=\lim_{T\to\infty} T^{-1} E h_0^q(T),
 \qquad
 G(r)=\tfrac12[b(d+r)+b(d-r)]-b(d).
$$
For each positive integer $m$ consider just the path $X=X_{m^2}^d$ on $[0,2m]$. Let $C_m X$ interchange its two equal increments as paths, preserving the starting value and the total increment. Explicitly, its first half is $X(m+x)-X(m)$ and its second half, at $m+x$, is $X(2m)-X(m)+X(x)$ for $0\leq x\leq m$. Let
$$
 e_m=m^{-1/2}\inf E\|X'-C_mX\|_{\infty,[0,2m]},
$$
the infimum over couplings of two copies $X',X$.

**Theorem, conditional on the [finite-time comparison](finite.md) and the stated parts of the local growth draft.** The limit defining $b$ exists, with
$$
 |E h_0^q(T)-T b(q)|\leq C\sqrt T\qquad(T\geq1).
$$
Assume $G>0$ near zero on the right and, for some $1<\beta_1\leq\beta_2<3$, $0<c\leq C$ and $r_0>0$,
$$
 c(r/u)^{\beta_1}\leq G(r)/G(u)\leq C(r/u)^{\beta_2}
 \qquad(0<u\leq r\leq r_0).
$$
Suppose $e_m\to0$ and $\liminf_m E|X_{m^2}^d(m)|/\sqrt m>0$. Then the conclusions of Theorem 20.1 of the draft hold with
$$
 D(S)=\frac{E[X_{m^2}^d(m)^2]}{m},\qquad m=\lfloor S^2\rfloor,
$$
under (LA2), using the resulting time units asymptotically. In particular the stationary spatial scaling limit is Brownian with this slowly varying rate, and the rescaled evolutions from continuous initial data as specified in Theorem 1.1 converge jointly to the evolution by a common directed landscape. Under the weaker average version of (LA2), use the same conclusions with $D(S)$ obtained instead from
$$
 D(S)=\frac\pi2\left(\frac{E|X_{m^2}^d(m)|}{\sqrt m}\right)^2 .
$$
If $e_m\leq C(\log m)^{-2-\epsilon}$ for $m\geq2$ and some $\epsilon>0$, then a positive upper limit in the first absolute moment assumption suffices. In this case $D(S)\to D>0$ and $G(r)\sim l r^2$ with $0<l<\infty$, so the time, space and height units can be taken to be $T,\ 2S^2/D,\ S$ with $S=(D^2 l T)^{1/3}$.

All assumptions are formulated in terms of the local rule and finite evolutions from planes. In particular no stationary profile is prescribed. Neither the upper moment condition nor the estimate on $e_m$ is proved here for general random rules.

## Proof

**Proved step 1. The maximum estimate.** Monotonicity and constant shifts imply the one-Lipschitz property in the supremum norm. Thus each deterministic update is continuous on its finite set of input heights. Local comparison on cylinders follows by induction in time, using a collar wider than $\max_{j\in J}|j|+|v|+2$ for each fixed cylinder speed $v$. All real profiles are admissible. In exponential variables the maps are positive, monotone and positively homogeneous. By (LA1) a sum of positive inputs evolves to at most the sum of their separate evolutions, by induction in time. Applying this to the inputs of a maximum of two or three profiles proves (1.6) with deterministic error at most $\tau\log 3$. This permits $p=4$ and $\alpha=0$.

For example (LA1) holds for a maximum of translates of the inputs and for
$$
 F(x)=\sigma\log\sum_{j\in J} a_j\exp(x_j/\sigma),\qquad
 0<\sigma\leq\tau,\qquad 0\leq a_j<\infty,\quad \sum_j a_j>0 .
$$
In the second case (LA1) is a weighted $\ell^{\tau/\sigma}$ norm, possibly ignoring zero weights, so the triangle inequality applies. The choice between these rules and the parameters may itself be random at each update, subject to the noise and moment assumptions.

**Proved step 2. Stationary rows from plane data.** Work on the countable product of consecutive spatial increments, with its product topology. The update of increments is well defined by constant shifts. Each bounded continuous function of finitely many output increments has conditional expectation a bounded continuous function of finitely many input increments, by locality, continuity and dominated convergence over the independent next layer. At each deterministic time the increments from the plane are stationary in space, since translating the initial plane changes it by a constant. Their mean is $q$, since the expected height difference is the difference of two means related by this same translation. These means are finite by summing over a finite dependence cone and using the Lipschitz property and the moments of $F_{i,t}(0)$.

Average the increment laws over $0\leq t<N_l$. In (LA2) one can simply take $N_l=l$. The bound at $m=1$ gives uniform tightness of each coordinate of the averages and hence tightness on the product, by choosing coordinate bounds with summable error probabilities. Along a weakly convergent subsequence the limit is spatially stationary. The telescoping difference between the average and its one-step image against a bounded cylinder test tends to zero, and the continuity just proved passes the image to the limit. Hence the limit is invariant. First moments pass by uniform integrability from the second moments, and all upper moment bounds pass by truncation. Integral orders suffice, by Hölder for intermediate orders.

Starting with this row pinned at zero and independent future layers, the space-time field has stationary differences. Indeed a shift of the base to a new site and time followed by repinning leaves the increment law unchanged and the future layers independent. Vertical increments have mean $b_*(q)$ independent of the site and time. Unit oscillation moments are uniformly bounded by (LA2) in its passed form, the finite input range, the Lipschitz property and the moments at the origin of the rule.

**Proved step 3. Identifying the speed and the scales.** Couple the stationary and plane solutions in common noise. At $(0,T)$ their difference is bounded by the supremum initial discrepancy within distance $T\max_{j\in J}|j|$ of zero, by local dependence and order. Its first norm is at most $C\sqrt T$ by the spatial supremum estimate obtained by summing dyadic increments at any fixed order above two. The stationary mean is $T b_*(q)$, proving existence of the limit and the asserted deterministic error, with $b=b_*$. This value is independent of the chosen subsequence of time averages.

Under (LA2) the plane unit oscillations are bounded in every fixed norm by the same finite-range argument as for the stationary row. Under its averaged alternative the two-parent hypothesis applies. Use the finite-time comparison with $\beta_3=3$, $p=4$, so $H_m=m^2$. Spatial translation of the plane changes it by a constant, so the interval can be tested at the origin. This proves the Brownian and evolution claims in the units of the stationary row. The regular-variation conclusion of Theorem 20.1 and (FH5) identify the asymptotically equivalent units stated above. Indeed (FH5) transfers the first absolute moment with normalized error $o(1)$, and the normalized first absolute moment for a Brownian displacement of variance rate $D$ is $\sqrt{2D/\pi}$. Under (LA2) the same transfer for second moments follows by interpolation with the uniform fourth moments. For clarity, when using the piecewise constant versions of $D(S)$ one can choose the scales by monotone asymptotic inversion. If $A(S)=S/(D(S)^2G(1/S))$, take $S(T)=\inf\{s\geq S_0:A(s)\geq T\}$ with $S_0$ large. The stationary scale function is continuous and regularly varying of index three and $A$ has ratio tending to one to that function. For every fixed $\epsilon>0$ the ratio $A(us)/A(s)\to u^3$ uniformly on compact subintervals of $u>0$ by slow variation. Ratios $u$ very close to zero are bounded above by $C u^2$ for $s,us$ large by successive halvings. Comparing to a solution for the continuous stationary scale function shows that the infimum lies between $1-\epsilon$ and $1+\epsilon$ times that solution for all large $T$. The stronger conclusion follows from the quantitative part of the finite-time comparison.


## Weaker shape bounds at a later observation time

**Corollary, proved conditional on the same local growth and cut arguments.** In the theorem one may replace the shape ratios by the one-scale bounds
$$
 c r^p\leq G(r)\leq C r^{1+\lambda}
 \qquad(0<r\leq r_0),\qquad
 p\geq 1+\lambda>1 .
 \tag{LA3}
$$
Choose $\eta>(p-1)/\lambda$ and $\nu>2(p+\eta-1)$, and use the single time $H_m=\lceil m^\nu\rceil$ in place of $m^2$ everywhere in the tests and normalization. The same conclusions hold.

**Proved step 1. A crude fluctuation bound suffices.** The stationary construction is unchanged. For the power condition of Theorem 1.1 in the draft one may use any exponent above $\max(p,2)$ since the maximum error is bounded. Convexity follows by the beginning of Section 2, and the upper bound in (LA3) gives differentiability at $d$. At every nearby slope the coarse time estimate of order $\sqrt H$ in Section 2 holds uniformly. It requires only the spatial moments and bounded growth rates at comparison slopes a fixed distance away. These hold by the construction and the finite means of the update. On a moving box of duration $H$ and width $C_0 H$, for every $C_0<\infty$ and $\epsilon>0$ the supremum of the centered deviations has $k$th norm bounded by $C_{k,C_0,\epsilon}H^{1/2+\epsilon}$ for every $k\geq1$. Indeed each displacement costs $O_k(\sqrt H)$ by the coarse bound and the spatial estimate, and one sums moments of order greater than $\max(k,2/\epsilon)$ on the $O_{C_0}(H^2)$ sites.

**Proved step 2. Choice of two small slopes.** Take $H=H_m$, choose $a=m^{-1}$ after reflection so that $\Delta(a)\geq G(a)$, and set
$$
 P=H\Delta(a),\quad L=P/a,\quad \theta=m^{1-\eta},\quad \sigma=m^{1/4}.
$$
Then $L\leq C H$, while
$$
 \frac{H\Delta(\theta a)}{\theta P}
 \leq C m^{p-1-\eta\lambda}\longrightarrow0,\qquad
 \theta P\geq c H m^{1-\eta-p}.
$$
The last bound exceeds $H^{1/2+\epsilon}$ by a positive power of $m$ for sufficiently small fixed $\epsilon>0$. Also $m/L=1/P=o(\theta)$ and $a^2L=P/m$ grows by a positive power. These are the needed margins.

Apply steps 2–3 of [the finite-time proof](finite.md) with $\theta$ in place of the fixed smaller slope ratio there. For precision, use the centered deviation tolerance $\theta P/1000$ for the profiles $U,V,Y$ and for the plane. The first three failure probabilities are $O_k(m^{-k})$ for every $k$ by step 1. In proving (FH4) use tolerance $\theta P/4000$ for the comparison rows and maximum errors. The same probability bound holds because $\theta P/H^{1/2+\epsilon}$ grows by a power, the maximum error is bounded, and on exterior doubled intervals the initial slants still have the full margins $c a R$ at distances $R\geq20L$. Thus the good event of step 3 there holds with the claimed smaller margins. At the terminal the shift of $V$ from $-P$ is bounded by $\theta P/100$ since $m/L=o(\theta)$ and $\sigma=o(\theta P)$. The shifted lower tilt loses by at least $\theta P/4$ by the first display ratio above. The same two inequalities trace backwards, using either neighboring parents or the uniform unit moments from (LA2). The larger duration is polynomial, so a union bound with arbitrarily high moments still gives every power of decay at threshold $\sigma$.

The exceptional contributions are negligible as in (FH5). Here one also has a direct polynomial moment bound on the plane from the finite cone of dependence, since the height is bounded in absolute value by the largest initial absolute height on that cone plus the sum over layers of the largest absolute update at zero on the cone. Hence the expected discrepancy of the two terminal rows in uniform increments on $[0,2m]$ is bounded by $C(ma+\sigma)=O(m^{1/4})$. This suffices in step 4 of the finite-time proof for both the qualitative assertion and the logarithmic rate.

