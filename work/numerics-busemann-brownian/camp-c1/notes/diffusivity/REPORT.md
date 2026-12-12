# Adjacent covariance and the antidiagonal slopes

For independent uniform weights on $[0,1]$, let $t_*$ be the smallest maximizer of $f(t)+(t-1/2)^2$ with $f(t)=g(t,1-t)$. Set $B=B^{(t_*,1-t_*)}$, $\mu_i=\mathbb E B(0,e_i)$, $S_n=B(0,ne_1)-n\mu_1$, $v(n)=\mathbb E S_n^2$. For the direction and integrability hypotheses see [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md) and the [author check](../../checks/whole-proofs-01-04.md). These use the version 1 preprint arXiv:2611.33433, Theorem 2.1, for differentiability. These author results have no independent verdict here.

Open. Prove that some $C<\infty$ and some $\delta\in(0,1]$ give
$$
|\mathbb E[S_m(S_{m+n}-S_m)]|\leq C (m+n)^{1-\delta}
\qquad(m,n\geq 1)\,. \tag{AD1}
$$
The equal-length case alone is a separate open question. By the [registry](../../inputs/RESULTS.md), [R37](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md) has only partial review and [R38](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization/REPORT.md) has none.

## A conserved covariance

Proved at author level. Let $h_i=B((i,-i),0)$ and $D_i=h_i-h_{i+1}$. Write $A_i=(D_i)^+$ and $Q_i=(-D_i)^+$. Let $C_j=\operatorname{Cov}(A_0,Q_j)$ and $\tau^2=1/12$. Then
$$
C_j-C_{1-j}=\tau^2(\mathbf1_{\{j=1\}}-\mathbf1_{\{j=0\}})
\qquad(j\in\mathbb Z)\,. \tag{AD2}
$$

Proof. The heights one layer earlier are $h'_i=\max(h_i,h_{i+1})+w_i$ with $w_i=\omega_{(i,-1-i)}$. The slope differences $D_i$ use weights on levels at least zero by the deterministic point-to-point limit. Hence the $w_i$ are independent of the slopes. It follows that
$$
D'_i=h'_i-h'_{i+1}=A_i-Q_{i+1}+w_i-w_{i+1}\,.
$$
Stationarity gives $\operatorname{Cov}(D'_0,D'_k)=\operatorname{Cov}(D_0,D_k)$. Expanding, with $R_j=C_j-C_{1-j}$, gives
$$
R_{k+1}-R_k=\tau^2(2\mathbf1_{\{k=0\}}-\mathbf1_{\{k=1\}}-\mathbf1_{\{k=-1\}})\,.
$$
The antidiagonal shift is mixing on the i.i.d. field. Indeed cylinder variables are independent after a sufficiently large translation and are dense in $L^2$. Consequently $R_k\to0$ at both ends and summation gives (AD2).

The open step is to control the even part of the slope correlations or the analogous horizontal correlations. The identity alone contains no same-sign terms. No power saving follows here.

## A necessary condition for finite diffusivity

For $0<h<\min(t,1-t)$ let
$$
b_t(h)=\min\big\{f'(t-h)-f'(t),\ f'(t)-f'(t+h)\big\}\,.
$$
We use differentiability at all three points from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf). The minimum permits a different side at each scale.

**Proposition 1.** Proved at author level. Suppose $t\in(0,1)$ satisfies (E1) of [03-exits](../../results/03-exits/proof.md) with some $\kappa>0$. Use $S_n,v(n)$ for this direction. If $v(n)\leq C_0 n$ for every positive integer $n$, then for some $C=C(t,\kappa,C_0)$ and all sufficiently small positive $h$,
$$
b_t(h)\leq C\sqrt h\,\log^{5/2}(2/h)\,. \tag{AD3}
$$
The conclusion applies at $t_*$ under even the equal-length case of (AD1).

The comparison of the ordinary maximum with its translates uses [04-spread, Steps 1 and 2](../../results/04-spread/proof.md) at the endpoint $\beta=1$. The path test uses [02-variance, (V8) to (V11)](../../results/02-variance/proof.md). The estimate for the mean displacement below uses positive association of two tilted maxima. Under quadratic exposure this also removes the factor $\log(2T)$ from (P14) of 04-spread. All these inputs have the status recorded in the [author check](../../checks/whole-proofs-01-04.md).

### Proof

**Step 1. A tilted comparison, proved.** Use the notation $\rho=t/(1-t)$, $R(k)$, $\Delta_T$, $U$, $F(k)$, $K$, $H$ from [03-exits, Steps 1 and 2](../../results/03-exits/proof.md). Thus $R(k)$ is the centered ordinary maximum to exit at column $k\geq0$ after a last vertical step at height $T$. Write $J$ for an ordinary maximizing column and $K$ for the stationary exit. In particular
$$
U=R(J),\qquad H=R(K)-F(K),\qquad \mathbb E H=0\,.
$$
Here $F$ is a centered stationary row sum profile anchored at $\lfloor\rho T\rfloor$ and independent of the slab. Define
$$
Z=\mathbb E|F(K)|,\qquad D=1+Z+\mathbb E|U|,\qquad Y=1+\mathbb E|K-\rho T|+\mathbb E|J-\rho T|\,.
$$
By (E8) of 03-exits, $\mathbb E|U-H|\leq2Z$, $|\mathbb E U|\leq Z$, and $\mathbb E|R(K)|\leq D$.

Fix $\lambda>0$ smaller than half the coefficient of the far linear bound on $\Delta_T(k)$ in 03-exits, Step 1. Assume $r\geq0$ satisfies
$$
\Delta_T(x)\geq\lambda |x-\rho T|-r\qquad(x\geq0)\,.
$$
Then for each sign let
$$
A_\pm=\sup_{k\geq0}\{R(k)\pm\lambda(k-\rho T)\}\,.
$$
The exponential tail for large maximizing columns from the same Step 1 applies after reducing the coefficient of the far bound. In detail, for $k\geq C(t,\kappa)T$ the mean tilted reward is at most $-c(t,\kappa)(k+T)$, while its value at $k=0$ is at least $-C(t,\kappa)T$. The concentration estimate (M3) in [01-moments](../../results/01-moments/proof.md) and summation over columns give the tail. Hence maximizers are integrable, and (E5) of 03-exits applied to these two rules gives $\mathbb E A_\pm\leq r$.

Both maxima are increasing in the slab weights and $A_++A_-\geq2U$. Consequently $\mathbb E|A_++A_-|\leq2r+4D$ and $\mathbb E A_\pm\geq-2D-r$. Test Harris's inequality on $A_-$ and $\operatorname{sgn}(A_+-\mathbb E A_+)$ to obtain
$$
\mathbb E|A_+-\mathbb E A_+|
\leq\mathbb E|A_++A_- -\mathbb E(A_++A_-)|\leq4r+8D\,.
$$
Harris's inequality here follows by conditioning on one coordinate at a time for finite products. The infinite slab case follows by conditioning each increasing variable on finitely many coordinates and taking the $L^2$ limit, since these conditional expectations are increasing and the exponential tails give second moments. The same estimate holds with signs exchanged. For each $X\in\{J,K\}$ use
$$
\lambda |X-\rho T|\leq \max(A_+,A_-)-R(X)
$$
and $\mathbb E|R(X)|\leq D$. This proves
$$
Y\leq 1+42(D+r)/\lambda\,. \tag{AD4}
$$
In particular (E4) of 03-exits allows $r=C(t,\kappa)\lambda^2 T$ for all sufficiently small $\lambda$ by completing the square at $x\leq(4\rho+4)T$ and using the far linear bound elsewhere. If $D\leq T$, then taking $\lambda=c(t,\kappa)\sqrt{D/T}$ with $c$ sufficiently small gives $Y\leq C(t,\kappa)\sqrt{TD}$.

**Step 2. A bound in terms of mean displacement, proved.** We claim that $v(n)\leq C_0 n$ implies
$$
D\leq C\sqrt Y\,\log^{5/2}(2T)\,. \tag{AD5}
$$
For $l$ a power of two, every prefix of $[0,l)$ is a disjoint union of at most one aligned dyadic subinterval of each length. The maximum of the absolute centered sums of the $l/q$ aligned subintervals of length $q$ has squared $L^2$ norm at most $(l/q) C_0 q=C_0l$ by summation. Summing norms over lengths, rounding up to a power of two and using the same argument on the other side of the anchor gives
$$
\left\|\max_{|k-\rho T|\leq l}|F(k)|\right\|_2\leq C\sqrt l\,\log(2l)\qquad(l\geq1)\,.
$$
Split $1<|K-\rho T|\leq C_1 T^2$ into dyadic annuli $(l,2l]$. Write $p_l$ for the probability of the annulus. The cost in $Z$ of these annuli is at most
$$
C\log(2T)\sum_l\sqrt{l p_l}
\leq C \log^{3/2}(2T)\sqrt Y
$$
by Cauchy–Schwarz over the at most $C\log(2T)$ annuli. The contribution from distances at most one is bounded. For $C_1$ sufficiently large, beyond $C_1 T^2$ continue to sum $C\sqrt{l p_l}\log(2l)$ using (E7) of 03-exits. The exponential in $(l/T)^{1/6}\geq c l^{1/12}$ absorbs every polynomial, giving a bounded contribution. Thus $Z\leq C \sqrt Y\log^{3/2}(2T)$.

To control $\mathbb E|U|$, use the quantile argument of [04-spread, Step 2, (P10)](../../results/04-spread/proof.md). That argument up to the summation needs only the maximizing path properties, (P8), and $v(d)\leq C_0 d^\beta$, valid here with $\beta=1$. In detail, for the lower quantile $Q$ of $U$, put $w(p)=Q(1-p)-Q(p)$ for $0<p\leq1/2$. Translating the start by $d=\lceil32Y/p\rceil$ gives two disjoint witnesses unless the final columns agree, an event of probability at most $2Y/d$. The two restricted disagreements in that Step 2 have probabilities between $p/16$ and $p$. Integrating $|U-U_d|$ over either event costs at most $4Z+2\sqrt{p v(d)}$ by the stationary comparison and the row sums at the two ends. Thus
$$
p\{w(3p/4)-w(p)\}\leq C(Z+\sqrt Y)\,.
$$
Summing over $p_j=(3/4)^j/2$ down to the first $p_j\leq T^{-4}/2$ now costs a factor $C\log(2T)$ on both terms. The integral of $w$ below this last $p_j$ is at most $C T\sqrt{p_j}$ since $\mathbb E U^2\leq CT^2$. The integral above it is bounded by the sum of $p_i(w(p_{i+1})-w(p_i))$ over $i<j$ by monotonicity and $w(1/2)=0$. The full integral is $\mathbb E|U-Q(1/2)|$. Using $|\mathbb E U|\leq Z$ proves (AD5).

**Step 3. A large displacement at one height, proved.** There is $c=c(t,C_0)>0$ such that
$$
\max_{\lfloor(1-t)T/2\rfloor\leq m\leq 2T} Y_m\geq c\sqrt T\,,
\tag{AD6}
$$
for all sufficiently large integers $T$, with the subscript denoting the slab height. Otherwise there is a sequence $T\to\infty$ along which the maximum is $o(\sqrt T)$. Fix $a>0$ and take $N=\lfloor a\sqrt T\rfloor$. The probability of $|K_m-\rho m|>N$ tends to zero uniformly over the indicated heights by Markov's inequality. As in [03-exits, Step 6](../../results/03-exits/proof.md), taking $m=\lfloor(1-t)r\rfloor$ for $T\leq r\leq2T$ places the path at level $r$ within transverse distance $5N$ of the characteristic with probability tending to one uniformly in $r$. Equations (V8) to (V11) in [02-variance](../../results/02-variance/proof.md) now give $v(N)\geq c'(t)T/N$, where $c'$ is independent of $a$. This contradicts $v(N)\leq C_0 N$ on taking $a$ sufficiently small.

**Step 4. Two adjacent slopes, proved.** Let $b=b_t(h)$. For $b>0$, convexity of $f(t)+f'(t)(u-t)-f(u)$ in $u$ and its supporting lines at $t\pm h$ give
$$
\Delta_m(x)\geq b\big((1-t)|x-\rho m|-h(x+m)\big)
\geq b(1-t)|x-\rho m|/2-b h(1+\rho)m
$$
for sufficiently small $h$. Use (AD4) at height $m$ with $\lambda=b(1-t)/2$ and $r=b h(1+\rho)m$. The smallness condition on $\lambda$ holds for all small $h$ by continuity of $f'$ at $t$. Combining with (AD5) gives
$$
Y_m\leq 1+C\left( b^{-1}\sqrt{Y_m}\,\log^{5/2}(2m)+hm\right)
\leq C'\big(1+b^{-2}\log^5(2m)+hm\big)\,,
$$
where the last bound absorbs $Y_m/2$ from Young's inequality. Take $T=\lfloor c_1 h^{-2}\rfloor$ with $c_1>0$ sufficiently small in terms of $c$ from (AD6) and $C'$. Then $C' h m\leq c\sqrt T/2$ for $m\leq2T$. Applying (AD6) gives (AD3), which is automatic if $b=0$.

Finally, the equal-length case of (AD1) bounds $v(2^j)/2^j$ uniformly in $j$ by the summability of the dyadic errors $C 2^{1-\delta}2^{-j\delta}$. Splitting every $n$ by its binary expansion and applying the triangle inequality to the $L^2$ norms of the sums on the resulting blocks gives $\sqrt{v(n)}\leq C'\sum_{0\leq j\leq\log_2 n} 2^{j/2}\leq C''\sqrt n$. This proves the final assertion.

Open. A violation of (AD3) would force $\limsup_n v(n)/n=\infty$ and rule out (AD1). No violation has been shown. The minimum in (AD3) cannot be replaced by a maximum in this argument, since (AD4) uses both signs of the tilt.

## Ordered changes in direction

For deterministic $1>t_0>t_1>t_2>0$ put $a_j=f'(t_j)$ and suppose $a_0<a_1<a_2$. Work with the three limits on the same field. Their identification uses [01, Corollary 2 and its proof](../../results/01-moments/proof.md), with differentiability at the endpoints of any flat containing $t_j$ supplied by [Theorem 2.1 of the version 1 preprint](../../sources/2611.33433v1.pdf). Let $D^j_i$ denote the antidiagonal slope at $t_j$. The monotonicity in [Georgiou, Rassoul-Agha and Seppäläinen, Theorem 5.2(iv)](../../sources/1510.00859v2.pdf) gives $D^0\leq D^1\leq D^2$ since each slope is a horizontal increment minus a vertical increment. It suffices to work with a fixed triple, so no simultaneous event over uncountably many directions is used.

Put $U_i=D_i^1-D_i^0$, $V_i=D_i^2-D_i^1$, $d_1=a_1-a_0$ and $d_2=a_2-a_1$. Define
$$
U_i^R=(D_i^1)^+-(D_i^0)^+,\qquad
U_i^L=(-D_i^0)^+-(-D_i^1)^+\,,
$$
and define $V_i^R,V_i^L$ using $1,2$ in place of $0,1$. These parts are nonnegative and satisfy $U_i^R+U_i^L=U_i$ and $V_i^R+V_i^L=V_i$. Their means satisfy $\mathbb E U_i=d_1$, $\mathbb E V_i=d_2$. Put $c_1=\mathbb E U_i^L/d_1$ and $c_2=\mathbb E V_i^L/d_2$. Let $p_T$ be the probability that the two recovering geodesics from $(0,0)$ and $(1,-1)$ at direction $t_1$ have not met by their $T$th steps. Let $w_j(k)$ be the variance of the sum of $k$ consecutive $D_i^j$.

**Proposition 2.** Proved at author level. For every such triple,
$$
\mathbb E[U_0^L V_{-1}^R]=d_1 d_2(c_1-c_2),\quad
t_1\leq c_1\leq t_0,\quad t_2\leq c_2\leq t_1\,. \tag{AD7}
$$
For all positive integers $k,T$ with $2kp_T\leq1/4$, if
$$
\max_{0\leq j\leq2} w_j(k)\leq \tfrac1{256} k^2\min(d_1^2,d_2^2)\,,
$$
then
$$
t_0-t_2\geq c_1-c_2\geq k/(8T)\,. \tag{AD8}
$$

At fixed $t_1$ the recorded estimate of R31, Theorem 3, (CE16), gives $p_T\leq C(t_1) T^{-1/4}\log(2T)$ for the uniform law. See the [registry](../../inputs/RESULTS.md), [I2, claims 1 and 4](../../inputs/checks/2026-12-06-coalescence-exit-part-2-referee.md) and [delta](../../inputs/checks/2026-12-06-coalescence-exit-delta-check.md). The underlying full R31 file is absent in this snapshot. With that estimate, $T=\lceil C'(t_1) k^4\log^4(2k)\rceil$ suffices in (AD8). Independently of a rate, [Georgiou, Rassoul-Agha and Seppäläinen, Theorem 4.5 and the paragraph after (4.11)](../../sources/1510.00860v3.pdf) give $p_T\to0$ for constant tie-breaking, so the condition is available at every fixed $k$.

### Proof

**Step 1. Stationary transport, proved.** The update in the proof of (AD2) at common weights gives
$$
U'_i=U_i^R+U_{i+1}^L,\qquad V'_i=V_i^R+V_{i+1}^L\,.
$$
For integer $l$ let $A_l=\mathbb E[U_0^L V_{l-1}^R-U_0^R V_l^L]$. Expanding $\mathbb E[U'_0 V'_l]-\mathbb E[U_0 V_l]=0$ gives $A_l-A_{l+1}=0$ by translation of the first index. Letting $l\to\infty$ and using mixing as in (AD2) gives $A_l=d_1d_2(c_1-c_2)$. Since $U_0^R V_0^L=0$, this proves the identity in (AD7). The mean negative part of $D_i^j$ is $\mu_2(t_j)-1/2$ by recovery, where $\mu_2(t_j)=f(t_j)-a_j t_j$. The two tangent inequalities give
$$
t_1 d_1\leq\mu_2(t_0)-\mu_2(t_1)\leq t_0 d_1\,.
$$
The same bounds for the other pair give (AD7).

**Step 2. Two intervals, proved.** Index the layers by $s=0,1,\ldots,T$, with sites $(i,-s-i)$ in layer $s$. At each step, send the fraction $U^L_i/U_i$ of every unit of mass $U_i$ to $i-1$ and the remainder to $i$. Send $V$ in the same way using its own fractions. Fractions at zero mass do not matter. This represents the two fields at all times, since they obey exactly the transport equations in Step 1. All statements about pairs of masses can be read as sums of products of the path weights given by these fractions over the finitely many steps.

For the middle field set $b_i=\mathbf1_{\{D_i^1<0\}}$ on the current layer. Consider the reference map $i\mapsto i-b_i$. It is nondecreasing. A portion of $U$ at $i$ moves no further right than $i-b_i$, since $D_i^1<0$ forces $U_i^R=0$. A portion of $V$ moves no further left, since $D_i^1\geq0$ forces $V_i^L=0$. The reference map is the right inverse in the sense
$$
i-b_i=\max\{j:j+b_j\leq i\}
$$
of the map taking geodesics from the next layer back to the present one. Ties are assigned to the step $e_2$. Write $F$ for the composition of the reference maps from layer zero to $T$, and $P$ for the returning geodesic map. It follows that $F(i)=\max\{j:P(j)\leq i\}$.

The probability of $F(i-1)<F(i)$ equals the probability that some $j$ has $P(j)=i$. Each nonempty preimage has a first element, so for $i=0$ this probability equals
$$
\sum_{j\in\mathbb Z}\mathbb P\{P(j)=0,\ P(j-1)<P(j)\}
=\sum_{j\in\mathbb Z}\mathbb P\{P(0)=-j,\ P(-1)<P(0)\}=p_T\,.
$$
Here the preimages are finite since $0\leq P(j)-j\leq T$. Thus $F(0)=F(2k-1)$ outside an event of probability at most $2k p_T$.

On this equality event every pair consisting of mass $U$ starting in $[k,2k)$ and mass $V$ starting in $[0,k)$ must meet by time $T$. Indeed the two final positions are in reversed weak order, and the position difference changes by at most one per step. Each first meeting has an incoming portion $U_i^L$ and $V_{i-1}^R$ at the preceding step. By Chebyshev's inequality and the variance hypothesis, each of the two initial blocks has mass at least half its mean outside an event of probability at most $1/16$. In fact the variance of either mass is bounded by $4\max_j w_j(k)$. The expected product of the masses that must meet on the intersection of the three good events is at least $k^2 d_1d_2/8$.

To count this product, repeat the interval pair with starting positions $2ak$ for $a=0,\ldots,M-1$. Each pair of initial mass portions occurs in at most one interval pair. The sum of the products assigned to first meetings at a site and step is bounded by the full product $U_i^L V_{i-1}^R$ there, since it sums a subset of the incoming pairs. The site index $i$ is between $-T$ and $2Mk-1$. By (AD7) and stationarity,
$$
M k^2 d_1 d_2/8\leq (2Mk+T)T d_1 d_2(c_1-c_2)\,.
$$
For the stated factor in (AD8), use also the intervals with starting positions $2ak+k$. Each pair still occurs at most once, since the sets of starting indices for the $V$ portion are disjoint. The left side doubles and the site count on the right increases by at most $k$. Divide by $2Mk d_1 d_2$ and let $M\to\infty$ to get (AD8).

This argument requires the block variances at three different labels. A conclusion for the middle label alone needs an additional estimate.

## Marked cuts

[Marks, Lemma 1](marks.md) gives an exact conditional-variance telescope with total $n$ in the limit. In particular two conditionally independent slabs with the same upper boundary send one fixed cut to positions which separate in probability. Its proof uses the convergence of finite geodesics for arbitrary sequences of endpoints. The comparison with the actual variance losses in (D3) of that note is unproved. The finite-ring test D1 and its limits are in [the log](log.md).

## Quantitative coalescence and narrow intervals

[Adjacent pairs and triples, Theorems 1 and 2](basin.md) gives author proofs using the selected model of
$$
p_T=o(T^{-1/3}),\qquad
q_T(k)\le C_kT^{-1}\log^{12}(2T)\,p_{\lfloor T/4\rfloor}
$$
for a fixed spacing $k$ of three starts on an antidiagonal. In particular their first pairwise meeting has a finite mean and finite moments of positive orders below $4/3$. This replaces the conditional coalescence conclusion of [triples.md](triples.md). For a fixed middle direction the new bound permits $T=k^3$ in (AD8) for all sufficiently large $k$. The hypothesis there on three different block variances remains open. The signed covariance (AD1) is unresolved.

The [growing-spacing proof](growing.md) gives $q_T(k)\le C k^3(k+\log(2T))\log^{12}(2T) p_{\lfloor T/4\rfloor}/T$ with a constant independent of $k,T$. It uses contiguous scoring windows after predictable visits.

## Binary contour

[Contour](contour.md) constructs a stationary binary process with independent uniform delays upon activation under a change of measure (C1). It proves a strictly negative nearest-neighbor covariance and the cubic joint tail (C4). In particular the active residual clocks cannot be treated as a product after conditioning on a pair of disjoint activations. The strict shape comparison (C5) holds for every interior direction.

[Transfer](transfer.md) gives the following conditional argument. If the centered binary sums $Z_n$ satisfy $\mathbb E_Q Z_n^4\le Cn^2$, then $\|S_n\|_3\le C'\sqrt n$ and
$$
 v(n)=M^2\mathbb E_Q Z_{\lfloor\alpha n\rfloor}^2+O(n^{7/8}\log^2(2n)),
 \qquad M=\mu_1+\mu_2,\quad \alpha=M(1-t_*)/f(t_*).
$$
Thus a linear variance expansion with power error gives (AD1), and a spatial Brownian functional limit with positive diffusivity gives the desired functional limit. Neither the fourth-moment estimate nor the covariance or limit inputs for the binary process are proved here.

The [age correction](age.md) expresses the expectation of the ordinary exclusion generator by mixed swaps at disjoint active bonds. The stationary two-point identity (C23) involves a partial sum of reflection asymmetries. A weighted tie correction for the auxiliary ordinary exclusion process has strictly positive time average by (C24) and (C25). A proposed sign estimate for the integrated quadratic count fails on a six-site ring in Example 5. See [the log](log.md) for controls D3–D6.

[General construction](general.md) shows how a stationary process for a positive delay law, known flux curve and spatial functional central limit theorem with a diffusive moment of order above two would provide the required Brownian Busemann process for that law. The point-to-line comparison in (T8) uses no rates from ordinary passage percolation. No candidate nonintegrable law yet has all the required inputs.

[Countdown delays](discrete.md) extends that transfer to positive integer waiting times. The marked-swap equations (N1)–(N5) and phase equations (N6)–(N7) exhibit obstructions for several simple choices of a matrix representation on rings. The finite-field check D7 is recorded in [the log](log.md). No finite-rank assumption was used for the transfer.

[Simultaneous sampling](tag.md) gives the exact all-order test (Z1) at a marked configuration with all interval counts within one of the originals. The law of the marked configuration has not been determined.

## Shared lower layers

[The horizontal theorem](horizontal.md) gives the time-summed negative part of the conditional covariance error (TH2) and the summable-in-depth bound (TH3) on one adverse term of the exact predictor increments. It uses [the color argument](twofields.md) and [the aligned terminal estimate](contact.md) for two distinct upper fields. The first open terms are the covariance of the two predictors in (TH2) and the outer event of (TC2). This is partial progress only on (AD1).

[The upward interface](upward.md) gives the estimate (UP1) on the time two paths spend at a positive separation at most $k$. The inverse triple of adjacent cuts has survival probability $o(T^{-1/2}\log(2T))$ by (UP2). The first gap for the outer event of (TC2) is the control of two adjacent branches in a random, nonstationary upper boundary.

**Update on the outer event.** [Stopping when the middle alternative disappears](stop.md) gives (ST1)–(ST3) and an exact identity (ST7) for horizontal or antidiagonal adjacent blocks. The lower bound on covariance loses only the inner term, for which (TC3) and (TH3) give a summable tail. The outer contribution need not be bounded separately for this sign. The first unresolved comparison is now between the early inner costs and the two favorable terms in (ST7).

[Absolute contacts](absolute.md) resolves the unsigned summability question for (TC2), including the outer event. (AS1) costs the product of two integrated norms of threshold indicators. (AS2) bounds the tail by a unit-gap conditional error with length factor $mn$. The hypotheses do not yet supply the needed power of length for (AD1).

## Intrinsic width and the remaining interval of rows

[The two-sided row estimate](window.md) uses the one-sided profile maximum of 20. In a common slab of $T$ rows with independent upper profiles, the expected difference of the two unit horizontal increments in absolute value is at most $C p_T\Lambda(\lceil1/p_T\rceil)$ by (AW6), where $p_T$ is the adjacent **horizontal** ray separation probability. In the alternating variation proof the anchor for a one-sided positive maximum is always an entrance selected by the other upper field, giving independence for the required norm estimate.

At $N=m+n$ let $M_N=\max_{1\le r\le N}v(r)/r$. In the exact martingale sum (AW3), reveal each row from left to right. The total unsigned contribution is $O(M_N N^{1-\sigma})$ outside the rows from the first width $w_s\ge N^{1-\lambda}$ to the first separation probability $p_s\le N^{-1-\lambda}$, for each fixed small $\lambda>0$ and some $\sigma>0$. This is (AW12) using (AW4) and (AW5). At the selected direction the endpoints obey (AW11) by 18 and 20, without assuming linear variance. It suffices and is necessary to prove [the remaining signed estimate (AW10)](window.md) for $\min(m,n)\ge N^{1-\lambda}$. Even the multiplier $M_N$ can be allowed in the estimate, since the deterministic variance recursion then bounds it. I have not obtained the signed estimate at those rows. All new assertions are at author level pending check.


## Spatial annuli and the characteristic current at one slope

These are conditional author proofs. [The check](shell-check.md) gives the dependencies. At the selected slope take as sole additional hypothesis (AC1), matching first absolute moment bounds at order $\sqrt n$ at that slope. This is not known at the chosen direction. Use $X_i=B(i e_1,(i+1)e_1)-a$, $J_i=B(i e_1,i e_1+e_2)-\mathfrak b(a)$ and $Y_i=J_i+\rho X_i$, where $\rho=t_*/(1-t_*)$. The one-label proofs use total absolute values on an interval of the ordinary width in place of pointwise predictor estimates requiring a neighborhood of labels.

* [Spatial annuli](shell.md) gives (ASp2)–(ASp4) at the more general single-slope first norm exponent $\alpha$ of 21. At $\alpha=1/2$ the sum of absolute $X$ covariances over $[D,2D)$ is bounded uniformly, with an $\ell^1$ translation modulus of every order below $1/2$ there. In this case (AD1) is equivalent to an absolute covariance tail bound with some power by (ASp5), and to a power modulus of the spectral density at zero by (ASp6). The spectrum lies between two positive constants on the punctured circle. [The single-label moment proof](linear.md) gives norm comparison with $\ell^2$ for every fixed finite moment of all linear combinations of $X$. These extend the [spectral](../direction/spectral.md) and [moment](../direction/linear.md) results of the direction helper.
* [The characteristic current](current.md) gives a Brownian limit for $Y$, independent of any joint subsequential limit of $X$, under (AC1) at the selected slope. The proof adapts the [direction helper's conditional current theorem](../direction/current.md) to one slope. [The second cancellation](double.md) improves its block predictor. At width $W=w_T$, the $q$th norm of $\sum_{i<W}|\mathbb E[Y_i\mid\mathcal F_T]|$ is $O_{q,\epsilon}(W^\epsilon)$ for every fixed $\epsilon>0$ and $1\le q<\infty$. Here $\mathcal F_T$ consists of all weights in rows at and above $T$. Consequently the absolute mixed and current-current covariance tails save exponents arbitrarily close to $1/2$ and $1$ respectively. The first remaining mixed estimate is (DCu8), equivalent under (AC1) to (AD1).
* [Weighted tests](weighted.md) gives endpoint identities (WY2) against smooth tests of $S_n/\sqrt n$ and an independent-noise integral with an explicit additional term in (WY3). The nonzero coefficient $\kappa=-\tfrac12(\mathbb E J_0^2+\rho\mathbb E X_0^2)$ is forced by the one-row stationarity identity. These formulas concern $Y$. The horizontal normalized processes themselves still have an unidentified subsequential limit $Z$.


By [the qualitative annulus criterion (ASp15)–(ASp16)](shell.md), the conclusion in [22, Case 3](../../results/22-gaussian/consequences.md) implies $\sum_{D\le j<2D}|c(j)|\to0$ and $s(1/n)-v(n)/n\to0$, where $c$ and $s$ are the horizontal covariance sequence and spectral density. This does not require uniqueness of the Brownian variance along subsequences. The absolute annular limit is equivalent under (AC1) to the first part of (GT12).


## All shorter characteristic times under the single-mean hypothesis

These are conditional author claims with [my check](mesoscopic-check.md), pending the lead's own review. At one horizontal mean use $c\sqrt n\le\mathbb E|S_n|\le C\sqrt n$ for all $n$, the hypothesis (GT1) of [22](../../results/22-gaussian/STATUS.md). This hypothesis and the Brownian claim for $S_n$ remain open.

* [Profile tails](tails.md) proves (DPr1)–(DPr3), also for first norm exponent $\alpha\in(0,1)$ in 21. The normalized increments have uniformly positive probability of exceeding each fixed threshold in either direction. The mean free score has a strictly negative bound on its own cost scale. This supplies the local decrement in [the direction helper's convexity proof](../direction/energy.md) of the strict sublinear power for relative widths.
* [Characteristic increments](mesoscopic.md) gives (DMe2)–(DMe6). For the centered $h$-row displacement at speed $\rho$, averaged over the two nearest columns, the summed absolute spatial covariance is $O(w_h^2)$. Its signed sum $\Gamma(h)$ is at least $c w_h^2$. The absolute mixed sum against horizontal increments is $O(w_h)$ and the signed sum vanishes. Both absolute estimates have power tails in units of width. Whenever $w_h/n\to0$, the spatial sum process normalized by $\sqrt{n\Gamma(h)}$ tends to standard Brownian motion independent of every joint subsequential limit of $P_n(X)$, with a power bound on characteristic-function factorization at fixed tests. The proof uses the ratio estimate (DMe8), a lower-row approximation in summed covariance, and independent blocks.
* [The temporal limit](tangent.md) shows this jointly on spatial and temporal compact sets. For $h/M\to t$, $w_M/n\to0$, the height field normalized by $\sqrt n\,w_M$ has subsequential Gaussian limits with product covariance (DTa2). The initial horizontal process may have an unidentified limit. A smooth linear statistic of the horizontal field, viewed along the characteristic and differenced from its initial value, has the Gaussian tangent (DTa3). This only gives a leading small-time law. At widths comparable to $n$ the block factorization no longer yields a vanishing error. The remaining mixed primitive is exhibited in (DTa6)–(DTa7), including the special exact summability when there is no rounding term, which also removes the coefficient of the unknown $c(j)$.

