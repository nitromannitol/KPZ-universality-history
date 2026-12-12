# Total variation for finite histories after excluding path crossings

Use the i.i.d. uniform $[0,1]$ model, the smallest maximizer $t_*$ of $g(t,1-t)+(t-1/2)^2$, its point-to-point Busemann cocycle, and horizontal increments $I_i$ of [01](../../main/results/01-moments/proof.md). We use the same scopes as [the information estimate](../../results/information/proof.md). Put $\rho=t_* /(1-t_*)$, $\mu=\mathbb E I_0$, $\mathcal R_T=\sigma(\omega_{(x,y)}:y\geq T)$, and let $p_T$ be the probability of distinct first entrances to row $T$ for the recovering paths from $0,e_1$. Take one of $Z_i=I_{i-1}$ and $Z_i=I_{-i}$ throughout and put
$$
 U_n=\sum_{i=1}^n(Z_i-\mu),\qquad v(n)=\mathbb E U_n^2,\qquad
 \mathcal P_m=\sigma(Z_i:1-m\leq i\leq0),\quad \mathcal P=\sigma(Z_i:i\leq0).
$$
Let $b_n(m)=\|\mathbb E[U_n\mid \mathcal P_m]\|_2$ and $b_n=\|\mathbb E[U_n\mid\mathcal P]\|_2$. Write $\mathsf I$ for mutual information in nats and $h$ for differential entropy.

**Theorem 1.** Assume $0<c<2/3$, $p_T\leq C T^{-c}$ and the following path estimate. For each $1<d<3/2$ there are $C_d,\zeta_d>0$ such that for every integer $r\geq1$, with $T=\lfloor r^d\rfloor$,
$$
 \mathbb P\{\exists (x,y)\text{ on the recovering path from }0:
 0\leq y<T,\ |x-\rho y|\geq r/2\}\leq C_d r^{-\zeta_d}. \tag{EV1}
$$
Let $\Delta_{n,m}$ denote the total variation distance between the conditional laws of $(Z_1,\ldots,Z_n)$ given $\mathcal P$ and given $\mathcal P_m$, using the supremum over events. For each $1<d<3/2$, putting $\alpha=cd<1$, some $C,\eta>0$ give
$$
 \mathbb E\Delta_{n,m}^2\leq C\big(nm^{-\alpha}\log(2m)+m^{-\eta}\big),
 \qquad 1\leq n\leq m. \tag{EV2}
$$

This proof does not require any prescribed lower bound on $\zeta_d$ besides positivity. The term $m^{-\eta}$ is paid once for the whole set of crossings. Inside the proof the process conditioned to avoid them need not be stationary.

**Corollary 2.** Use (EV1) under $v(l)\leq C_0 l$ as in [the maximal displacement estimate](../influence/maximal.md). Suppose $p_T\leq C T^{-c}$ for some $0<c<2/3$. At dyadic $n$ assume
$$
 b_n(\lceil n^p\rceil)\leq K n^a,\qquad
 p\geq1,\quad 0\leq a<1/2,\quad p>4a/(3c). \tag{EV3}
$$
Then $b_n\leq C n^{a'}$ at dyadic lengths for some $a'<1/2$. This implies the full projective summability. For $a<1/3$ it implies the positive Brownian functional limit by (P2), and at $a=1/3$ by (CP1). In particular, if the coalescence bound holds for every $c<4/9$, then an adjacent finite predictor bound $b_n(n)\leq K n^a$ at a strict power $a<1/3$ suffices.

The known input [07, (O9)](../../main/results/07-variation/proof.md) is only used at its recorded R31 scope and supplies $c<1/4$. The value $4/9$ in the last implication is an additional hypothesis here.

## Proof of Theorem 1

**Step 1. Information in upper rows.** For an interval $G$ of $r$ consecutive increments and either adjacent infinite ray $H$, the following inequalities hold:
$$
 \mathsf I(G;\mathcal R_T\mid H)\leq C r T^{-c}\log(2T),\qquad
 \mathsf I(G;\mathcal R_T)\leq C(1+r T^{-c})\log(2r+2T). \tag{EV4}
$$
The first follows from the initial bound (EN1) of [the information estimate](../../results/information/proof.md) with $\delta=T^{-c}$ by monotonicity in the coalescence probability, and the proof of its Corollary 3, Step 2 for left conditioning. The estimate for left conditioning also follows by equating the entropy rates in both orders with and without $\mathcal R_T$. In the second inequality use (EN2)–(EN3) at finite length with the same $\delta$. The initial coding cost there is at most $C\log(2+r+\mathbb E K_0+r/\delta)$ with $K_0$ the first entrance column from zero. Its mean is at most $C(1+T)^2$, since beyond $u\geq C T^2$ a displacement of $u$ requires a horizontal run of length $\lfloor u/T\rfloor$ before advancing $u$ columns, and [01, (M1)](../../main/results/01-moments/proof.md) summed over at most $(u+1)T$ starts gives a uniformly summable bound in that range. The expected number of runs of entrance labels is $1+r p_T$. Substitution in (EN2)–(EN3) proves (EV4).

We will condition on a single event $E$ with $\mathbb P(E)\geq 1/2$ and write $P_*=\mathbb P(\cdot\mid E)$, $\mathsf I_*$ for its information. For arbitrary lists $X,Y,Z$,
$$
 \mathsf I_*(X;Y\mid Z)\leq 2\{\mathsf I(X;Y\mid Z)+\log 2\}. \tag{EV5}
$$
Indeed $\mathbb P(E)\mathsf I_*(X;Y\mid Z)$ is at most $\mathsf I(X;Y\mid Z,\mathbf 1_E)$, which is bounded by $\mathsf I(X;Y,\mathbf 1_E\mid Z)$ by the chain rule. This justifies using (EV4) under $P_*$, with a constant cost.

**Step 2. Entropy for a short block next to an infinite ray.** Let $G$ consist of $l\geq1$ consecutive increments next to an infinite ray $H$, and let $A$ be the next finite block beyond $G$ away from $H$. Suppose $l+|A|\leq m$. We claim
$$
 \mathsf I(G;A\mid H)\leq C l\log(2m),\qquad \mathsf I(G;H)\leq C l. \tag{EV6}
$$
The second bound follows directly from the entropy rate calculation of (EV4), since the common conditional entropy per site given an adjacent ray is nonnegative and $h(I_0)<\infty$.

For the first bound let $[u,b)$ be the indices of $G,A$ in physical horizontal coordinates. Write $J_i=B((i,0),(i,1))$, $A_i^1=B((i,1),(i+1,1))$ and $W_i=\omega_{(i,0)}$. If $H$ is the right ray, expose all weights except the $W_i$ on $[u,b)$, calling this exterior $\mathcal D$. It determines $H$. The map from the remaining weights to the increments over $[u,b)$ has determinant of absolute value one by successive translations starting at the right end, since
$$
 I_i=W_i+(A_i^1-J_{i+1})^+,\quad
 J_i=J_b+\sum_{j=i}^{b-1}(I_j-A_j^1),\quad W_i=\min(I_i,J_i).
$$
Here $J_b$ is also determined by $\mathcal D$. Conditional on $\mathcal D$ the output has density one on its feasible set.

If $H$ is the left ray, keep one more independent weight $W_b$ hidden. Now the same argument on $[u,b]$ permits replacing $I_b$ by
$$
 J_u=J_{b+1}+\sum_{j=u}^{b}(I_j-A_j^1)
$$
with determinant one. The joint vector $(G,A,J_u)$ has density one on its feasible set given this exterior. The pair $(\mathcal D,J_u)$ determines $H$ by the recursion to the left, with all upper increments and the weights to the left known.

In either case let $\theta$ be the minimum distance to $\{0,1\}$ of the at most $m+1$ hidden weights. Holding the data other than $G$ fixed in these output coordinates, perturb each entry of $G$ by at most $\theta/(2l)$. In the left-ray case compensate the sum of changes by the opposite change of $I_b$. In both cases each $J_i$ changes by at most $\theta/2$ and the recovered weights stay in $[0,1]$. Thus the conditional density of $G$, given $A$ and the enlarged data determining $H$, is constant on a fiber of volume at least $(\theta/l)^l$. Its averaged entropy is at least $-l\mathbb E\log(l/\theta)\geq-C l\log(2m)$, by integrating $\mathbb P(\theta<s)\leq2(m+1)s$. Dropping the extra data increases entropy, and $h(G\mid H)\leq l h(I_0)$. This proves (EV6).

**Step 3. Separated lists on a good event.** Consider two rays with a gap of $r$ unobserved increments. Translate so that the left ray has indices $i<-r$ and the right ray has indices $i\geq0$. Let $T=\lfloor r^d\rfloor$. Split the slab of heights $0\leq y<T$ into the parts $x<\rho y-r/2$ and $x\geq\rho y-r/2$. At cost at most $2C_d r^{-\zeta_d}$ by (EV1), exclude violations of the displacement bound by the paths starting at $(-r,0)$ and $(0,0)$. By planarity and uniqueness, paths from ordered starts stay ordered until they meet and then coincide. Therefore every path needed by the left ray stays in the left part below the terminal row, and similarly on the right.

On the event thus obtained, each ray equals a function of $\mathcal R_T$ and its own slab part. Indeed for each start take the maximum of the weight up to first entrance plus the terminal cocycle height relative to a common terminal reference, restricting to paths entirely on its own side below the terminal row. The true path attains the restricted maximum by domination and recovery. Take consecutive differences and use arbitrary default outputs for undefined values off the event.

Consequently if $E$ implies this event, for any lists $L,R$ belonging to the two respective rays,
$$
 \mathsf I_*(L;R\mid\mathcal R_T)\leq\log(1/\mathbb P(E))\leq\log 2. \tag{EV7}
$$
In fact the two slab parts and the upper rows are independent under $\mathbb P$. By the relative entropy chain rule their conditional mutual information under $P_*$ is bounded by $D(P_*\Vert\mathbb P)=\log(1/\mathbb P(E))$. Apply data processing to the two functions just constructed. This argument allows $E$ to impose many additional restrictions.

**Step 4. Simultaneous events for a finite block and a ray.** Let $m$ be dyadic. Take the ray $H=\mathcal P$ and the following block of $m$ increments $Z_1,\ldots,Z_m$ in the chosen order. Put $\delta=(1-\alpha)/2>0$, $r_0=2^{\lceil\delta\log_2 m\rceil}$. Split the block into its nearest half $D$ of length $k=m/2$ and its farthest half $A$ of the same length. For $k\geq r_0$ use
$$
 \mathsf I_*(A,D;H)\leq
 \mathsf I_*(D;H)+\mathsf I_*(A;H)+\mathsf I_*(D;A\mid H). \tag{EV8}
$$
This follows from the chain rule by adjoining $D$ to the second argument of $\mathsf I_*(A;H)$ and dropping $\mathsf I_*(A;D)$. Continue recursively only on $D$ with unchanged $H$. For each split use the two types of separation below.

* For $A$ and $H$, the gap is $k$.
* For the last term in (EV8), reveal $D$ from nearest to farthest in groups of lengths $r=k/2,k/4,\ldots,r_0$, leaving $r_0$ entries for the final group if $k>r_0$, and just the final group if $k=r_0$. Each nonfinal group $G$ is a distance $r$ from $A$ in the sense that $r$ entries of $D$ are still unobserved between them. At its step the already revealed entries and $H$ constitute a new adjacent infinite ray $H'$. Use the separation of $A$ and $(G,H')$ with gap $r$.

Let $E$ be the intersection of the good events of Step 3 for all these separations at all recursive splits. There are at most $C\log^2(2m)$ of them, with gaps at least $m^\delta$. Thus
$$
 \mathbb P(E^c)\leq C m^{-\delta\zeta_d}\log^2(2m)\leq C' m^{-\eta}
$$
for some $\eta>0$. In particular $\mathbb P(E)\geq1/2$ at large $m$.

For the second term in (EV8), adjoin $\mathcal R_T$ at $T=\lfloor k^d\rfloor$ to $H$. By (EV4), (EV5) and (EV7) its cost is at most $C k^{1-\alpha}\log(2k)$. For each nonfinal group take $T=\lfloor r^d\rfloor$ and use
$$
 \mathsf I_*(G;A\mid H')\leq
 \mathsf I_*(G;\mathcal R_T\mid H')+\mathsf I_*(G,H';A\mid\mathcal R_T)
 \leq C r^{1-\alpha}\log(2r)
$$
by the same three estimates. The final group at each split costs $C r_0\log(2m)$ by (EV5)–(EV6). The last unsplit block costs $C r_0$ by the same estimates. Summing the two nested geometric series and using $r_0\log^2(2m)\leq C m^{1-\alpha}\log(2m)$ gives
$$
 \mathsf I_*((Z_1,\ldots,Z_m);\mathcal P)\leq C m^{1-\alpha}\log(2m). \tag{EV9}
$$

**Step 5. Averaging without stationarity of the conditioned law.** For $j=0,\ldots,\lfloor m/n\rfloor-1$ take the next $n$-block $X_j=(Z_{jn+1},\ldots,Z_{jn+n})$. Write $B_j$ for its nearest preceding $m$ entries and $C_j$ for its entire earlier past before those entries. Since $B_j$ consists of all entries $Z_1,\ldots,Z_{jn}$ and a sublist of $\mathcal P$, the chain rule gives
$$
 \sum_j \mathsf I_*(X_j;C_j\mid B_j)
 \leq\sum_j \mathsf I_*(X_j;\mathcal P\mid Z_1,\ldots,Z_{jn})
 \leq\mathsf I_*((Z_1,\ldots,Z_m);\mathcal P). \tag{EV10}
$$

For any triple $X,B,C$ let $L(P)$ be the $P$-expectation of the squared total variation between its conditional laws of $X$ given $(B,C)$ and given $B$. Put $\epsilon=\mathbb P(E^c)$. Then
$$
 L(\mathbb P)\leq 3L(P_*)+13\epsilon.
$$
Indeed the integrand for $\mathbb P$ lies in $[0,1]$, so changing its integrating law to $P_*$ costs at most $\epsilon$. For either conditioning list $D$, the $P_*$-mean of the total variation between the two conditional laws given $D$ is at most $2\epsilon$. To see it, compare first the joint laws of $(D,X)$, of distance at most $\epsilon$, then replace the marginal of $D$ by the $P_*$ marginal keeping the $\mathbb P$ kernel, at cost at most $\epsilon$. With a common marginal the joint distance is the integral of the conditional distances, for instance by taking densities relative to the sum of the two kernels. Bound squared distances by distances and apply the squared triangle inequality with three terms. This proves the claim. Under $P_*$ the Bernoulli relative entropy inequality gives $L(P_*)\leq\mathsf I_*(X;C\mid B)/2$.

Apply the claim to each $(X_j,B_j,C_j)$. The original law is stationary, so $L(\mathbb P)=\mathbb E\Delta_{n,m}^2$ for every $j$. Divide (EV10) by $\lfloor m/n\rfloor\geq m/(2n)$ and use (EV9). This proves (EV2) at dyadic $m$. For general $m$ use the same argument with the block length in Steps 4 and 5 equal to the largest dyadic $m'\leq m$, retaining $m$ as the conditioning length in $B_j$. If $n>m'$ the claimed bound follows from $\Delta_{n,m}\leq1$ after increasing the constant. Bounded $m$ is immediate as well. $\square$

## Proof of Corollary 2

**Step 1. A longer finite window.** By the first paragraph of [the dyadic shifts lemma](windows.md), (EV3) gives $v(n)\leq C n$ at dyadic lengths, and decomposing $n$ in binary and summing norms gives the bound at every length. Hence [the maximal displacement estimate (FM1)](../influence/maximal.md) gives (EV1), since $T^{2/3}\log^4(2T)/r=O_d(r^{-\zeta_d})$ for $T=\lfloor r^d\rfloor$ and any $0<\zeta_d<1-2d/3$. The hypothesis on $p$ permits choices
$$
 1<d<3/2,\qquad q\geq p,\qquad 1/(cd)<q<p/(2a)
$$
with $p/(2a)$ interpreted as infinity for $a=0$. By [the dyadic shifts lemma](windows.md), $b_n(\lceil n^q\rceil)\leq C n^{a_q}$ at dyadic lengths for some $a_q<1/2$. Since $cd<1$, we have $q>1$.

**Step 2. Moments.** We give the finite-history argument of [the finite observation note, (FW2)](../../results/information/finite.md) for general $q>1$. Choose $2<t<4(1-a_q)$. For any dyadic block of length $r$, its prediction $B$ from at most $\lceil r^q\rceil$ immediately preceding observations satisfies $\|B\|_2\leq C r^{a_q}$ by the tower property and $\|B\|_s\leq C_s r$ for every fixed $s>t$ by the triangle inequality and 01. Interpolating with $\theta=(1/t-1/s)/(1/2-1/s)$ gives
$$
 \|B\|_t\leq C r^{1-(1-a_q)\theta}\leq C r^{1/2-\epsilon}
$$
for some $\epsilon>0$ and sufficiently large $s$, since $\theta\to2/t$.

For $n=2^j$ let $r_*=2^{\lceil j/q\rceil}$. At every dyadic length $r_*\leq r\leq n$ let $B_{i,r}$ be the prediction of the centered sum $X_{i,r}$ from $ir+1$ to $(i+1)r$ given $Z_1,\ldots,Z_{ir}$, starting at $i=0$. All these predictions obey the bound just proved, since $r_*^q\geq n$. The consecutive differences $X_{i,r_*}-B_{i,r_*}$ are martingale differences over the blocks of length $r_*$. At each dyadic $r_*\leq r<n$, the list
$$
 B_{2i,r}+B_{2i+1,r}-B_{i,2r}
$$
is a martingale difference list over double blocks by conditioning on the start of each pair. Summing all lists telescopes to $U_n$ since $B_{0,n}=0$. The inequality $\|\sum_i D_i\|_t^2\leq(t-1)\sum_i\|D_i\|_t^2$ for martingale differences, proved as (FW3) in the finite observation note, applies within each list. The triangle inequality between lists and $\sum_{r\geq r_*,\text{ dyadic}}r^{-\epsilon}\leq C$ give
$$
 D_j:=2^{-j/2}\|U_{2^j}\|_t\leq \sqrt{t-1}\,D_{\lceil j/q\rceil}+C.
$$
After $l$ iterations the index is at most $j/q^l+q/(q-1)$. Thus iterating $\lceil\log_q(j+1)\rceil$ times gives $\|U_n\|_t\leq C\sqrt n\log^\lambda(2n)$ at dyadic lengths, where $\lambda=\log(\sqrt{t-1})/\log q$.

**Step 3. Full prediction.** Take $m=\lceil n^q\rceil$. By (EV2), $L=\mathbb E\Delta_{n,m}^2\leq C n^{-\epsilon'}$ for some $\epsilon'>0$ since $qcd>1$. When $L>0$ and $\|U_n\|_t>0$, clip the centered sum to absolute value at most $u=\|U_n\|_t L^{-1/t}$. Its clipped conditional means differ in second norm by at most $2u\sqrt L$. The two excesses cost at most $2u^{1-t/2}\|U_n\|_t^{t/2}$ by conditional contraction. Thus in all cases,
$$
 b_n\leq C n^{a_q}+4\|U_n\|_t L^{1/2-1/t}\leq C' n^{a'}
$$
at dyadic lengths for some $a'<1/2$. The zero cases are immediate. This gives full summability and the limit with a nonnegative coefficient by [the implication note](../../results/implication.md). As in [Corollary 2 of the dyadic shifts lemma](windows.md), the variance comparison uses the original predictor exponent in (EV3), so the zero coefficient is excluded by [04, (P2)](../../main/results/04-spread/proof.md) for $a<1/3$ and by [the endpoint result (CP1)](../../results/endpoint/proof.md) at $a=1/3$. $\square$

The finite predictor assumption in (EV3) remains open.
