# Linear response under invariant selections of jump labels

Use the independent uniform model and [(DO1)](predictors.md) with $\beta=1/2$. Fix nontrivial compact intervals $J_0\subset\operatorname{int}J_1$ with $J_1$ inside the interior of $J$. Use the right and left versions of the cocycles [as in the marked law](palm.md). For a fixed finite set $H\subset\mathbb Z$ consider
$$
 F_{x,t}(p)=f(p,(I_{i+x,t}^p)_{i\in H}),\qquad
 I_{i,t}^p=B^p((i,t),(i+1,t)).
$$
Assume $f$ measurable, uniformly Lipschitz in the vector coordinates, $f(p,0)$ bounded, and assume a modulus $\omega_f(d)\to0$ as $d\downarrow0$ with
$$
 |f(p,u)-f(p,v)-f(p',u)+f(p',v)|
 \leq \omega_f(|p-p'|)\sum_{i\in H}|u_i-v_i|
 \qquad(p,p'\in J_1).
 \tag{DY1}
$$
This includes a fixed Lipschitz observable minus a continuous coefficient times one increment. Write $\Delta F_{x,t}(s)$ for the right-minus-left change at $s$ with the coefficient evaluated at $s$ on both sides.

Let $\mathcal J(\omega)$ be the set of all jumps $s\in J_1$ of uncentered horizontal increments at all sites. Define the measure
$$
 \int L\,d\mathcal N=\mathbb E\sum_{s\in\mathcal J(\omega)}L(\omega,s)
$$
on the graph of those jumps. It is invariant under translations of the environment leaving $s$ fixed, and sigma finite since the expected jump count at each individual site is finite by [(DV1)](jumps.md). A bounded measurable $A(\omega,s)$ on this graph is called invariant if it is unchanged under every such lattice translation, $\mathcal N$-almost everywhere. In particular $A$ can be any bounded function of $s$.

**Theorem 37. Conditional on (DO1) with $\beta=1/2$, author proof pending check.** Suppose
$$
 \int A(\omega,s)\,\Delta F_{0,0}(s)\,d\mathcal N(\omega,s)=0
 \quad\text{for every bounded invariant }A .
 \tag{DY2}
$$
Let $Q_n(p)$ be the least dyadic height $T\geq1$ with $w_T(p)\geq n$, and $\mathcal F_T$ the rows at or above $T$. Then for every fixed $1\leq q<\infty$,
$$
 \int_{J_0} n^{q/2}\left\|
 \mathbb E[F_{0,0}(p)\mid\mathcal F_{Q_n(p)}]-\mathbb E F_{0,0}(p)
 \right\|_q^q\,dp\longrightarrow0 .
 \tag{DY3}
$$
Moreover
$$
 \lim_{n\to\infty}
 \int_{J_0}\left|
 \operatorname{Cov}\left(F_{0,0}(p),\sum_{j=-n}^n X_j(p)\right)
 \right|\,dp=0.
 \tag{DY4}
$$
If
$$
 \sup_{n\geq1}\int_{J_0}\frac1n
  \operatorname{Var}\left(\sum_{i=0}^{n-1}F_{i,0}(p)\right)\,dp<\infty,
 \tag{DY5}
$$
the corresponding normalized partial sums can be approximated in second norm integrated over $J_0$ by finitely many of the row ranges from [the current proof](current.md). More precisely, with $\bar F_i(p)=F_{i,0}(p)-\mathbb E F_{i,0}(p)$ and $U_M$ denoting conditional expectation given $\mathcal F_M$,
$$
 \lim_{\substack{M\to\infty\\M\ \mathrm{dyadic}}}
 \limsup_{n\to\infty}\int_{J_0}
  \left\|U_M\left(\frac1{\sqrt n}\sum_{i=0}^{n-1}\bar F_i(p)\right)\right\|_2^2
 \,dp=0 .
 \tag{DY6}
$$

The proof of (DY3) couples two profiles with common lower rows. With probability tending to one, all plateau **values** on any fixed spatial window coincide in order for the two fields, even though their directional jump locations can differ. To control the exceptional event at order $o(n^{-1/2})$ after integration, one also needs a bracket by close means in the original field and conditional convergence of the probability of a mismatch given that original field.

## Proof

**Step 1. Space-time averages, conditional on (DO1) with $\beta=1/2$.** Set
$$
 F^{[m]}(p)=m^{-2}\sum_{0\leq x,t<m} F_{x,t}(p).
$$
We have the equivalence
$$
 \text{(DY2)}\qquad\Longleftrightarrow\qquad
 \lim_{m\to\infty}\mathbb E
       \sum_{s\in\mathcal J}|\Delta F^{[m]}(s)|=0 .
 \tag{DY7}
$$
Indeed $L=\Delta F_{0,0}$ belongs to $L^1(\mathcal N)$ since its absolute value is at most a fixed sum of horizontal jump sizes times the Lipschitz constant. The averaged jumps are the corresponding averages of translates of $L$. The pairing with an invariant bounded $A$ is unchanged by averaging. Conversely, under (DY2) the function $L$ lies in the $L^1$ closure of the linear span of differences $G-G\circ\tau_z$ of $L^1(\mathcal N)$ functions and their translates. Otherwise Hahn–Banach yields a bounded function annihilating the span but not $L$, and annihilation of the span is precisely invariance. The stated averages of each difference tend to zero in $L^1$, since only boundary terms remain on the translated squares. Approximation proves (DY7).

For fixed $m$, as $n\to\infty$ one has
$$
 \sup_{p\in J_0}\sqrt n\,
 \|U_{Q_n(p)}(F_{0,0}(p)-F^{[m]}(p))\|_1\to0 .
 \tag{DY8}
$$
In fact, for any fixed translation use the common lower slab and the translated upper profile in [Step 2 for (DU8)](current.md). The first norm comparison (DU10) on any tested coordinate is at most $C_{m,r} w_{Q_n}^{-1+1/r}$ for arbitrarily large fixed $r$. The additional bounded horizontal offsets use the same proof with (DU9) at these offsets. Use the Lipschitz bound for $f$ and [(DL5)](balanced.md), which gives $w_{Q_n}\asymp n$. This proves (DY8).

**Step 2. Agreement of finite lists, conditional on (DO1) with $\beta=1/2$.** Fix $m$. Write $\mathcal S$ for the finite set of all horizontal edges used in $F^{[m]}$. On $J_1$ the vector of their uncentered increments has finitely many jumps almost surely by Theorem 33. For each of its successive open constant intervals, choose the first mean from a fixed countable dense enumeration in that interval. At each selected mean and for each edge, the two rays from its endpoints meet at a finite row almost surely. Indeed [(DN10)](counts.md) bounds the probability of different first entrances at height $T$ by $C/w_T$, which tends to zero. These choices are on a single full event for the whole enumeration. At any meeting vertex, the edge increment equals the difference of the ordinary finite maximal path scores to that vertex from its two endpoints, using the same convention on both paths.

Record the ordered list of the first meeting sites for all these edges at the successive selected means, without recording the means themselves. Denote the resulting discrete random variable by $\mathcal C$. It takes values in a countable set of finite lists and is measurable, using the countable dense set and the recovering rays there. The list determines the sequence of constant vectors given the finite ordinary path scores in the corresponding boxes.

For each positive integer $T$, couple the original field with one in which rows at or above $T$ are independently replaced. If $\mathcal C$ is the same in the two fields and all its sites lie strictly below $T$, then the lists of the actual constant vectors agree, with every entry exactly equal in its order. Indeed each finite comparison of the two ordinary path scores then uses only the common weights. Conditional on the entire original field, the probability of failure of these sufficient conditions tends to zero almost surely as $T\to\infty$. To see this, for each possible list $c$ the conditional probability of the copy's list being $c$ is the conditional probability of $\{\mathcal C=c\}$ given the original rows below $T$. This converges almost surely to its indicator by martingale convergence. Use the countability of the lists and their almost sure finiteness. In particular there is a measurable $0\leq e_n(\omega)\leq1$ tending to zero almost surely that bounds this conditional failure probability simultaneously for every $T\geq\inf_{p\in J_0}Q_n(p)$. This infimum tends to infinity by (DL5).

**Step 3. Bracketing the copy, conditional on (DO1) with $\beta=1/2$.** Fix a large constant $R\geq1$ and put $d=R/\sqrt n$. For large $n$ every $p\pm d$ with $p\in J_0$ belongs to $J_1$. For each tested $p$ use $T=Q_n(p)$ in the preceding coupling. On an event $G=G(p,n,R,m)$ the uncentered increments of both fields at $p$ at every edge in $\mathcal S$ lie between the corresponding original increments at $p-d$ and $p+d$. Moreover for every $s>0$,
$$
 \mathbb E\big[
 |F^{[m]}(p)-(F^{[m]})'(p)|\,\mathbf1_{G^c}\big]
 \leq C_s n^{-1/2} R^{-s}
 \tag{DY9}
$$
uniformly in $p$, with the constant independent of $m$ when $n$ is sufficiently large depending on $m$. A prime denotes the copy.

For a given edge use the two entrance tests (DO7) [in the prediction proof](predictors.md) with bracket means $p\pm d$ in the original field, the tested copy at $p$, and the height measured from that edge's row. The original increments at $p$ are already bracketed by order. Since $w_{T-t}(p)\asymp n$ for $0\leq t<m$, (DO5) at the larger width gives
$$
 (T-t)|\rho(p\pm d)-\rho(p)|
 \geq c R^\gamma \max(w_{T-t}(p\pm d),w_{T-t}(p))
$$
for large $R$. This uses only the marginal path estimates. The failure probability of the tests over all horizontal translates by $0,\ldots,n-1$ of $\mathcal S$ is at most $C_N R^{-N}$ for every $N$, independently of $m$ for large $n$ depending on $m$. Indeed at each of the three tested means and fields it suffices to test the two bounding rays, from the northwest and southeast corners of the rectangle of all those starts. The entrance of any start between these corners lies between their entrances by planarity and continuation of a ray after meeting. The deterministic shift in characteristic centers between the two corners is at most $n+C(m+1)$ with the constant also depending on $H$, and the widths at heights $T$ and $T-m$ are comparable uniformly by (DL5) once $T\geq2m$. Apply (DO4) to those six rays as in (DO8). Take $G$ to be success at the original locations. The order of entrances ensures the bracket by the path comparison of (DO7).

To charge failure, the joint law for the fixed $p,T$ is horizontally stationary. Average the expectation of the left side of (DY9) over the $n$ indicated translates. Bound all translated failure indicators by the indicator of at least one failure over that set. For each edge the second norm of the sum of absolute changes between original and copy over these translates is at most $C\sqrt n$ by [(DP12)](decay.md), using a bounded number of intervals of comparable widths. The fields agree on the required lower slab. Cauchy–Schwarz, the Lipschitz bound and the normalized average in $F^{[m]}$ give (DY9).


**Step 4. Charging a change to the jumps of a spatial average, conditional on (DO1) with $\beta=1/2$.** For each $p$, $(F^{[m]})'(p)$ is independent of the original $\mathcal F_T$ and has the original marginal law. Consequently
$$
 \|U_T F^{[m]}(p)-\mathbb E F^{[m]}(p)\|_1
 \leq \mathbb E |F^{[m]}(p)-(F^{[m]})'(p)|.
$$
On the good event of Step 3 and with agreement of lists in Step 2, the vector in the copy equals a vector from the original field between $p-d$ and $p+d$. Indeed all the successive distinct constant vectors are ordered coordinatewise, and both tested vectors are bracketed between the vectors at those endpoints. Thus the absolute difference in the last display is at most
$$
 \sum_{\substack{s\in\mathcal J\\|s-p|\leq d}}
        |\Delta F^{[m]}(s)|
 +\omega_f(d)\,R_m(p,d)
$$
where
$$
 R_m(p,d)=\frac1{m^2}\sum_{x,t=0}^{m-1}\sum_{i\in H}
 \big(I_{i+x,t}^{p+d}-I_{i+x,t}^{p-d}\big).
$$
The second term accounts for replacing the coefficient at $p$ by that at each jump $s$ via (DY1). At fixed deterministic endpoints one-sided values agree almost surely, which is enough for integration. On $G$ without agreement of lists, the Lipschitz bound gives $C R_m(p,d)$.

For fixed $m,R$ the two errors just described become negligible after integrating over $p$ and multiplying by $\sqrt n$. Indeed
$$
 \sqrt n\int_{J_0}R_m(p,d)\,dp
 \leq \frac{2R}{m^2}\sum_{x,t=0}^{m-1}\sum_{i\in H}
 \big(I_{i+x,t}^{\max J_1}-I_{i+x,t}^{\min J_1}\big)
$$
by monotonicity and integration. The bound is integrable and uses only the original field. The factors in front of its expectation are $\omega_f(d)$ for the first error and at most $C e_n(\omega)$ inside the expectation for the second. Use dominated convergence. The exceptional contribution outside $G$ is bounded by (DY9). We conclude from (DY8) and Fubini that
$$
 \begin{split}
 &\limsup_{n\to\infty}\sqrt n\int_{J_0}
 \|U_{Q_n(p)} F_{0,0}(p)-\mathbb E F_{0,0}(p)\|_1\,dp\\
 &\qquad\leq C_s R^{-s}+
 2R\,\mathbb E\sum_{s'\in\mathcal J}|\Delta F^{[m]}(s')| .
 \end{split}
$$
First let $m$ tend to infinity using (DY7), then let $R$ tend to infinity. This proves (DY3) at $q=1$. For all higher fixed norms interpolate in the product of Lebesgue measure and field probability using [(DO3)](predictors.md) at a sufficiently high moment and $w_{Q_n(p)}(p)\asymp n$.

**Step 5. Covariance with a broad density sum, conditional on (DO1) with $\beta=1/2$.** For fixed $0<\lambda<1/4$ let $Q=Q_{\lceil\lambda n\rceil}(p)$. Use the dyadic decomposition $V_T$ as in [the covariance estimate](decay.md). For $T<Q$ with $W=w_T(p)$ and also $T=0,W=1$,
$$
 |\mathbb E[V_T F_{0,0}(p)\, V_T X_j(p)]|
 \leq C_s W^{-1}(1+|j|/W)^{-s}
 \qquad(s>0)
$$
by (DP17), with constants depending on the fixed $H$ and Lipschitz bound. At each such height, the sum over all $j$ is zero by the endpoint argument of [Step 5 for (DU1)](current.md), since $V_T X_j$ is the first difference of stationary heights. Thus the sum restricted to $|j|\leq n$ is bounded by $C(W/n)^2$ in absolute value, by estimating the omitted tails. Summing over the heights by (DL5) costs $C\lambda^2$ for all large $n$ at fixed $\lambda$. The remaining covariance is bounded by
$$
 C\sqrt n\,\|U_Q F_{0,0}(p)-\mathbb E F_{0,0}(p)\|_2
$$
using (DR1). Its integral tends to zero at fixed $\lambda$ by (DY3). Let $\lambda$ tend to zero, proving (DY4).

**Step 6. Integrated approximation under (DY5), conditional on (DO1) with $\beta=1/2$.** Put
$$
 c_T(j,p)=\mathbb E[V_T \bar F_0(p)\,V_T \bar F_j(p)],\qquad
 v_T(p)=\sum_j c_T(j,p).
$$
By (DP17) the covariance satisfies the same rapid bound on scale $W$ as in Step 5. Consequently
$$
 \left|
 \left\|V_T\left(n^{-1/2}\sum_{i=0}^{n-1}\bar F_i(p)\right)\right\|_2^2
 -v_T(p)\right|\leq C W/n
$$
by summing the absolute first moments of this covariance with respect to $j$. In particular $v_T(p)\geq0$ as the limit of variances. By orthogonality, (DY5) and Fatou,
$$
 \sum_T \int_{J_0}v_T(p)\,dp<\infty.
$$
Fix $M$ dyadic and use $Q$ from Step 5, which is larger than $M$ for all large $n$. In the predictor $U_M$ use the sum of $V_T$ over $M\leq T<Q$, followed by $U_Q$. By orthogonality and the preceding variance bound the first part contributes at most
$$
 \sum_{T\geq M}\int_{J_0}v_T(p)\,dp+C\lambda
$$
to the integral in (DY6). The $U_Q$ part is at most $n\int_{J_0}\|U_Q\bar F_0(p)\|_2^2\,dp$ by the triangle inequality and stationarity, which tends to zero at fixed $\lambda$ by (DY3). Send $\lambda$ to zero and then $M$ to infinity. This proves (DY6). $\square$

## Interpreting (DY2) and its limitation

If $f$ is continuously differentiable in the vector variables with bounded partial derivatives, the pairing in (DY2) has a marked form. With $\mathcal Q$ of [(DX1)](palm.md) on $J_1$, it is
$$
 \int A(\omega,p)
 \sum_{j\in H}\partial_j f\big(p,(Z_{i-j})_{i\in H}\big)\,
 d\mathcal Q(\omega,p,c).
 \tag{DY10}
$$
This follows by the same ordered replacement of the coordinates as in (DX3), using invariance of $A$ when shifting a changed site to zero. Thus under the extra hypothesis that every bounded invariant function on the jump graph depends only on the mean, (DY2) would amount to zero mean derivative in (DY10) at almost every mean, with the first argument of $f$ held fixed.

Invariance of a graph function is a stronger restriction than spatial stationarity of an ordinary observable. Ergodicity of the original independent environment does not establish the extra hypothesis, since $\mathcal N$ samples a random jump label. No implication here supplies (DY2) for a martingale with nonzero response to the uncorrected horizontal density. The observed block and its translates are finite throughout this argument.

